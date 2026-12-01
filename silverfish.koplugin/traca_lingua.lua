--[[--
Idioma da Traça: português, inglês (Silverfish), espanhol (la Polilla) ou francês (la Mite).

Escolha: a opção "traca_lingua" ("auto" ou um código de Lingua.IDIOMAS). Em "auto", segue o idioma do
KOReader (pt* = português, es* = espanhol, fr* = francês, qualquer outro = inglês). Fora do KOReader (testes), português.

O idioma é decidido quando os módulos carregam: trocar pede reiniciar o KOReader.

Textos da interface: a frase em português é a chave (Lingua.t"BARRIGA"); a tradução fica em
traca_<código>.lua (traca_en.lua, traca_es.lua, traca_fr.lua). Falas e comentários: cada módulo troca suas listas pelas de
Lingua.conteudo(nome). O que faltar num idioma que não é o inglês sai em inglês, nunca em português.

Para um idioma novo: uma linha em IDIOMAS e em FORMATOS, traca_<código>.lua e traca_<código>_livros.lua com as
mesmas tabelas de traca_en.lua e traca_en_livros.lua, os bancos <banco>_<código>.lua de cada espécie e, para ela
entender os livros nesse idioma, traca_analise_<código>.lua (ver traca_analise_es.lua).
]]

local Lingua = {}

--- Os idiomas, na ordem do menu. O português é a base: as frases dele estão no próprio código.
Lingua.IDIOMAS = {
    { codigo = "pt", nome = "Português" },
    { codigo = "en", nome = "English" },
    { codigo = "es", nome = "Español" },
    { codigo = "fr", nome = "Français" },
}
local CONHECIDO = {}
for _, i in ipairs(Lingua.IDIOMAS) do CONHECIDO[i.codigo] = true end

-- Números, datas e horas de cada idioma.
local FORMATOS = {
    pt = {
        milhar = ".",
        meses = { "janeiro", "fevereiro", "março", "abril", "maio", "junho", "julho", "agosto", "setembro",
                  "outubro", "novembro", "dezembro" },
        ordinais = { "Primeiro", "Segundo", "Terceiro", "Quarto", "Quinto", "Sexto" },
        hora = function(h, m) return m == 0 and (h .. "h") or string.format("%dh%02d", h, m) end,  -- "2h13", "2h"
    },
    en = {
        milhar = ",",
        meses = { "January", "February", "March", "April", "May", "June", "July", "August", "September",
                  "October", "November", "December" },
        ordinais = { "First", "Second", "Third", "Fourth", "Fifth", "Sixth" },
        hora = function(h, m)  -- "2:13 a.m."
            local h12 = h % 12
            if h12 == 0 then h12 = 12 end
            return string.format("%d:%02d %s", h12, m, h < 12 and "a.m." or "p.m.")
        end,
    },
    es = {
        milhar = ".",
        meses = { "enero", "febrero", "marzo", "abril", "mayo", "junio", "julio", "agosto", "septiembre",
                  "octubre", "noviembre", "diciembre" },
        -- antes de "libro" (masculino): "Tercer libro seguido…"
        ordinais = { "Primer", "Segundo", "Tercer", "Cuarto", "Quinto", "Sexto" },
        hora = function(h, m) return string.format("%d:%02d", h, m) end,  -- "2:13", "23:40"
    },
    fr = {
        milhar = "\194\160",  -- 1 234 (espaço inquebrável: a fonte não tem o U+202F)
        meses = { "janvier", "février", "mars", "avril", "mai", "juin", "juillet", "août", "septembre",
                  "octobre", "novembre", "décembre" },
        -- antes de "livre" (masculino): "Troisième livre d'affilée…"
        ordinais = { "Premier", "Deuxième", "Troisième", "Quatrième", "Cinquième", "Sixième" },
        hora = function(h, m)  -- "2 h 13", "23 h" (com espaços inquebráveis)
            return m == 0 and (h .. "\194\160h") or string.format("%d\194\160h\194\160%02d", h, m)
        end,
    },
}

local codigo
local textos = {}  -- por idioma: o módulo traca_<código>.lua, ou false

local function config()
    return rawget(_G, "G_reader_settings")
end

--- "auto" ou um código de Lingua.IDIOMAS, como está salvo.
function Lingua.escolha()
    local g = config()
    return g and g:readSetting("traca_lingua") or "auto"
end

function Lingua.salvarEscolha(e)
    local g = config()
    if not g then return end
    if e == "auto" then g:delSetting("traca_lingua") else g:saveSetting("traca_lingua", e) end
end

--- O idioma do KOReader (G_reader_settings "language") que vale para "auto".
function Lingua.doKOReader(language)
    local l = tostring(language or "en")
    for _, i in ipairs(Lingua.IDIOMAS) do
        if i.codigo ~= "en" and l:match("^" .. i.codigo) then return i.codigo end
    end
    return "en"
end

--- "pt", "en", "es" ou "fr".
function Lingua.codigo()
    if codigo then return codigo end
    local e, g = Lingua.escolha(), config()
    if CONHECIDO[e] then
        codigo = e
    elseif g then
        codigo = Lingua.doKOReader(g:readSetting("language"))
    else
        codigo = "pt"
    end
    return codigo
end

function Lingua.ingles()
    return Lingua.codigo() == "en"
end

--- O idioma atual é `c`?
function Lingua.eh(c)
    return Lingua.codigo() == c
end

--- Só para testes: força um idioma (os módulos precisam ser recarregados depois).
function Lingua.forcar(c)
    codigo = c
    textos = {}
end

--- Existe o módulo `nome` (sem carregar)? Para cair no inglês quando falta um banco num idioma novo.
function Lingua.existe(nome)
    if package.searchpath then return package.searchpath(nome, package.path) ~= nil end
    return (pcall(require, nome))
end

local function modulo(c)
    if textos[c] == nil then
        local ok, m = pcall(require, "traca_" .. c)
        textos[c] = ok and type(m) == "table" and m or false
    end
    return textos[c] or nil
end

--- Texto da interface traduzido (ou o próprio texto, em português ou sem tradução).
function Lingua.t(s)
    local c = Lingua.codigo()
    if c == "pt" then return s end
    local m = modulo(c)
    local r = m and m.ui and m.ui[s]
    if r == nil and c ~= "en" then
        local en = modulo("en")
        r = en and en.ui and en.ui[s]
    end
    return r or s
end

local NO_LIVROS = { falas = true, memoria = true }  -- ficam em traca_<código>_livros.lua

--- Conteúdo traduzido de um módulo (listas de falas etc.), ou nil em português.
function Lingua.conteudo(nome)
    local c = Lingua.codigo()
    if c == "pt" then return nil end
    local function de(cod)
        local ok, m = pcall(require, "traca_" .. cod .. (NO_LIVROS[nome] and "_livros" or ""))
        return ok and type(m) == "table" and m[nome] or nil
    end
    return de(c) or (c ~= "en" and de("en")) or nil
end

local function formato(c) return FORMATOS[c or Lingua.codigo()] or FORMATOS.en end

--- 1.234 (pt, es) ou 1,234 (en).
function Lingua.milhar(n)
    local sep = formato().milhar
    local s = tostring(math.floor(n))
    local r = s:reverse():gsub("(%d%d%d)", "%1|"):reverse()
    return (r:gsub("^|", ""):gsub("|", sep))
end

--- Nome do mês `m` (1..12).
function Lingua.mes(m, c)
    return formato(c).meses[m]
end

--- "Segundo", "Second", "Segundo"… (n = 1..6; acima disso, o último).
function Lingua.ordinal(n, c)
    local o = formato(c).ordinais
    return o[math.max(1, math.min(n, #o))]
end

--- Hora para as falas: "2h13" (pt), "2:13 a.m." (en), "2:13" (es).
function Lingua.hora(h, m, c)
    return formato(c).hora(h, m)
end

--- Língua de um livro pelas páginas lidas em cada uma (L.paginas_pt, L.paginas_es…; o resto é inglês): a que
-- passa da metade de `total` (L.paginas, se não vier), ou o inglês.
function Lingua.doLivro(L, total)
    total = total or (L and L.paginas) or 0
    for _, i in ipairs(Lingua.IDIOMAS) do
        local n = i.codigo ~= "en" and L and L["paginas_" .. i.codigo]
        if n and n * 2 > total then return i.codigo end
    end
    return "en"
end

--- Soma listas de frases extras às de um módulo: onde `extra` tem uma lista, ela é anexada
-- à lista de mesmo nome em `base` (criando se faltar); onde tem uma tabela, desce nela.
function Lingua.anexar(base, extra)
    if type(base) ~= "table" or type(extra) ~= "table" then return end
    for k, v in pairs(extra) do
        if type(v) == "table" and v[1] ~= nil then
            base[k] = base[k] or {}
            for _, item in ipairs(v) do table.insert(base[k], item) end
        elseif type(v) == "table" then
            base[k] = base[k] or {}
            Lingua.anexar(base[k], v)
        end
    end
end

--- Frases extras (lotes novos) de um módulo, no idioma atual, ou nil.
function Lingua.extra(nome)
    local ok, banco = pcall(require, require("traca_species").bankModule("extra"))  -- the active species' batches
    return ok and banco[nome] or nil
end

return Lingua
