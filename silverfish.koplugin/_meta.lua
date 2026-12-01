-- Nome na lista de plugins: segue o idioma escolhido para a Traça (ou o do KOReader). Mesma regra de
-- traca_lingua.lua, repetida aqui porque este arquivo é lido antes do plugin carregar.
local g = rawget(_G, "G_reader_settings")
local escolha = g and g:readSetting("traca_lingua")
local lingua = tostring(g and g:readSetting("language") or "en")
local NOMES = {
    pt = { "Traça", [[Um bichinho virtual que se alimenta das letras que você lê.]] },
    en = { "Silverfish", [[A virtual pet silverfish that eats the pages you read.]] },
    es = { "Polilla", [[Un bichito virtual que se alimenta de las letras que lees.]] },
    fr = { "La Mite", [[Une petite bête virtuelle qui se nourrit des lettres que tu lis.]] },
}
local c = NOMES[escolha] and escolha or lingua:match("^pt") and "pt" or lingua:match("^es") and "es"
    or lingua:match("^fr") and "fr" or "en"

return {
    version = "2.0.2",
    fullname = NOMES[c][1],
    description = NOMES[c][2],
}
