-- Como é um livro médio (gerado por ferramentas/validacao/calcular_base_livros.lua).
-- Corpus: os 30 livros de domínio público da simulação; cada livro é uma amostra.
-- clima: sentimento médio por página, por língua. dialogo: marcas de diálogo por página; eventos: eventos
-- por página; frase: palavras por frase (as três sem as peças de teatro).
return {
    clima = { en = { media = 0.063, desvio = 0.614, n = 24 }, pt = { media = -0.064, desvio = 0.317, n = 6 },
              es = { media = -0.138, desvio = 0.841, n = 31 } },
    dialogo = { media = 4.443, desvio = 2.123, n = 27 },
    eventos = { media = 0.382, desvio = 0.195, n = 27 },
    frase = { media = 14.166, desvio = 2.548, n = 27 },
    -- marks (traca_banco/marcas.lua): per-1000-word rate of a book; pt and en from the 120-book corpus, es from
    -- its 31 books (experiment, 26/11/2026, scratch copy only), fr from 60 books (01/12/2026)
    marcas = {
        magia = { en = { media = 0.1972, desvio = 0.5633, n = 60 }, es = { media = 0.1905, desvio = 0.2585, n = 31 }, pt = { media = 0.2290, desvio = 0.3742, n = 58 }, fr = { media = 0.5516, desvio = 1.1315, n = 60 } },
        mente = { en = { media = 4.6760, desvio = 2.2881, n = 60 }, es = { media = 2.1726, desvio = 0.9939, n = 31 }, pt = { media = 2.9565, desvio = 1.3335, n = 58 }, fr = { media = 1.9738, desvio = 0.9433, n = 60 } },
        heroico = { en = { media = 1.1904, desvio = 2.2999, n = 60 }, es = { media = 1.2905, desvio = 1.0550, n = 31 }, pt = { media = 1.1640, desvio = 2.4021, n = 58 }, fr = { media = 0.7212, desvio = 1.0060, n = 60 } },
        salao = { en = { media = 1.4704, desvio = 1.0471, n = 60 }, es = { media = 0.9806, desvio = 0.6954, n = 31 }, pt = { media = 1.0740, desvio = 0.8586, n = 58 }, fr = { media = 0.4050, desvio = 0.2703, n = 60 } },
        coloquial = { en = { media = 0.3598, desvio = 0.2967, n = 60 }, es = { media = 0.7492, desvio = 0.4935, n = 31 }, pt = { media = 0.5566, desvio = 0.5445, n = 58 }, fr = { media = 0.5420, desvio = 0.6029, n = 60 } },
        interj = { en = { media = 0.9741, desvio = 1.4593, n = 60 }, es = { media = 0.8135, desvio = 0.7096, n = 31 }, pt = { media = 0.8092, desvio = 0.9854, n = 58 }, fr = { media = 0.5021, desvio = 0.4096, n = 60 } },
    },
    -- experiment §12: word variety per page (distinct / words) and exclamation marks per sentence
    estilo = {
        ttr = { en = { media = 0.5901, desvio = 0.0257, n = 60 }, es = { media = 0.6069, desvio = 0.0252, n = 31 }, pt = { media = 0.6402, desvio = 0.0288, n = 58 }, fr = { media = 0.5854, desvio = 0.0271, n = 60 } },
        exclam = { en = { media = 0.0699, desvio = 0.0522, n = 60 }, es = { media = 0.1001, desvio = 0.0636, n = 31 }, pt = { media = 0.1243, desvio = 0.1090, n = 58 }, fr = { media = 0.0482, desvio = 0.0394, n = 60 } },
    },
    -- língua com livro médio próprio: o espanhol (31 livros de domínio público, mais antigos e mais narrados que os
    -- 30 em português e inglês; brood/tools/calibrate_language.lua, 26/11/2026)
    por_lingua = {
        es = { dialogo = { media = 3.365, desvio = 2.597, n = 31 }, eventos = { media = 0.306, desvio = 0.162, n = 31 },
               frase = { media = 14.520, desvio = 5.183, n = 31 } },
        -- francês: 60 livros (corpus local, 1 peça de teatro fora), ferramentas/fr/livre_moyen.lua, 01/12/2026
        fr = { dialogo = { media = 4.646, desvio = 2.602, n = 59 }, eventos = { media = 0.381, desvio = 0.311, n = 59 },
               frase = { media = 13.222, desvio = 2.705, n = 59 } },
    },
}
