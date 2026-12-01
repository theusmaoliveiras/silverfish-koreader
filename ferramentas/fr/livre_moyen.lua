#!/usr/bin/env luajit
--[[ Base du livre moyen en français (marcas, estilo, por_lingua) sur un corpus de textes bruts.
Usage, depuis silverfish.koplugin/ : luajit ../ferramentas/fr/livre_moyen.lua <dossier_corpus>
Pages de ~1 800 caractères (coupe à la fin de ligne suivante, comme calibrer.lua), livre entier ; seules les pages
où M.linguaDe(M.limpar(page)) == "fr" comptent. L est cumulé comme dans M.digerir, puis Vetor.brutos(L) et le taux
des marques comme Vetor.de. Écart-type de population (÷ n), comme calibrer.lua. ]]
package.path = "./?.lua;" .. package.path
local M = require("traca_memoria")
local Vetor = require("traca_vetor")
local dossier = arg[1]
local function somar(t, k, v) t[k] = (t[k] or 0) + (v or 1) end
local FAM = { "magia", "heroico", "salao", "coloquial", "interj", "mente" }
local vals = { dialogo = {}, eventos = {}, frase = {}, ttr = {}, exclam = {} }
for _, k in ipairs(FAM) do vals[k] = {} end
local teatro_n, mots_total, pages_total = 0, 0, 0
for f in io.popen('ls "' .. dossier .. '"/*.txt'):lines() do
    local texto = io.open(f):read("*a"):gsub("\r", "")
    local L = { eventos = {}, falou = {}, narrador = { eu = 0, palavras = 0, f = 0, m = 0 } }
    local i = 1
    while i < #texto do
        local fin = texto:find("\n", i + 1800) or #texto
        local pag = texto:sub(i, fin)
        i = fin + 1
        if M.linguaDe(M.limpar(pag)) == "fr" then
            local sinal = M.sinais(pag, f)
            L.paginas_fr = (L.paginas_fr or 0) + 1
            L.palavras = (L.palavras or 0) + (sinal.palavras or 0)
            if next(sinal.marcas or {}) then
                L.marcas = L.marcas or {}
                for k, c in pairs(sinal.marcas) do L.marcas[k] = (L.marcas[k] or 0) + c end
            end
            L.frases = (L.frases or 0) + (sinal.frases or 0)
            if sinal.rotulos_teatro then
                L.teatro_rot, L.teatro_pags = L.teatro_rot or {}, L.teatro_pags or {}
                for forma, nomes in pairs(sinal.rotulos_teatro) do
                    local na_pagina = 0
                    for nome, c in pairs(nomes) do
                        local R = L.teatro_rot[forma] or {}
                        L.teatro_rot[forma] = R
                        if R[nome] or c >= 2 then na_pagina = na_pagina + c end
                        R[nome] = (R[nome] or 0) + c
                    end
                    if na_pagina >= 3 then L.teatro_pags[forma] = (L.teatro_pags[forma] or 0) + 1 end
                    local R, lista = L.teatro_rot[forma], {}
                    for nome, c in pairs(R or {}) do lista[#lista + 1] = { nome, c } end
                    if #lista > 60 then
                        table.sort(lista, function(a, b) return a[2] > b[2] end)
                        local novo = {} for q = 1, 30 do novo[lista[q][1]] = lista[q][2] end
                        L.teatro_rot[forma] = novo
                    end
                end
            end
            if sinal.titulo_peca then L.titulo_peca = true end
            if sinal.elenco then L.elenco = true end
            if sinal.ttr then L.ttr_soma, L.ttr_pags = (L.ttr_soma or 0) + sinal.ttr, (L.ttr_pags or 0) + 1 end
            L.exclam = (L.exclam or 0) + (sinal.exclam or 0)
            L.dialogo = (L.dialogo or 0) + (sinal.dialogo or 0)
            L.paginas_texto = (L.paginas_texto or 0) + 1
            for nome, c in pairs(sinal.falou) do somar(L.falou, nome, c) end
            L.narrador.eu, L.narrador.palavras = L.narrador.eu + sinal.eu, L.narrador.palavras + sinal.palavras
            for ev, c in pairs(sinal.eventos) do somar(L.eventos, ev, c) end
        end
    end
    local b = Vetor.brutos(L)
    local nome = f:match("[^/]+$"):sub(1, 40)
    if b then
        pages_total, mots_total = pages_total + b.paginas, mots_total + (L.palavras or 0)
        local taux = {}
        for _, k in ipairs(FAM) do
            taux[k] = ((L.marcas or {})[k] or 0) * 1000 / math.max(1, L.palavras or 0)
            table.insert(vals[k], taux[k])
        end
        table.insert(vals.ttr, b.ttr); table.insert(vals.exclam, b.exclam)
        if b.teatro then teatro_n = teatro_n + 1 else
            table.insert(vals.dialogo, b.dialogo); table.insert(vals.eventos, b.eventos); table.insert(vals.frase, b.frase)
        end
        io.stderr:write(("%-40s p=%4d %s dial=%.2f ev=%.3f fr=%.1f ttr=%.3f ex=%.3f | mag=%.2f her=%.2f sal=%.2f col=%.2f int=%.2f men=%.2f\n")
            :format(nome, b.paginas, b.lingua, b.dialogo, b.eventos, b.frase, b.ttr, b.exclam,
                taux.magia, taux.heroico, taux.salao, taux.coloquial, taux.interj, taux.mente))
    else
        io.stderr:write(nome .. " : aucune page fr\n")
    end
end
local function stats(t)
    local s, s2 = 0, 0
    for _, x in ipairs(t) do s, s2 = s + x, s2 + x * x end
    local m = s / #t
    local med = {} for q, x in ipairs(t) do med[q] = x end
    table.sort(med)
    return m, math.sqrt(math.max(0, s2 / #t - m * m)), #t, med[math.floor((#med + 1) / 2)]
end
print(("-- %d pages fr, %d mots ; pièces de théâtre écartées de dialogo/eventos/frase : %d"):format(pages_total, mots_total, teatro_n))
for _, k in ipairs(FAM) do
    local m, d, n, med = stats(vals[k])
    print(("%s = { ..., fr = { media = %.4f, desvio = %.4f, n = %d } },  -- médiane %.4f"):format(k, m, d, n, med))
end
for _, k in ipairs({ "ttr", "exclam" }) do
    local m, d, n = stats(vals[k])
    print(("estilo.%s: fr = { media = %.4f, desvio = %.4f, n = %d }"):format(k, m, d, n))
end
local P = {}
for _, k in ipairs({ "dialogo", "eventos", "frase" }) do
    local m, d, n = stats(vals[k])
    P[#P + 1] = ("%s = { media = %.3f, desvio = %.3f, n = %d }"):format(k, m, d, n)
end
print("por_lingua.fr = { " .. table.concat(P, ", ") .. " },")
