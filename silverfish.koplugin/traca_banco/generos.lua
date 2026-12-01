-- Etiquetas de gênero do livro → influências (traca_banco/influencias.lua).
-- As etiquetas são o assunto do EPUB (dc:subject), que o KOReader guarda como "keywords" na informação do
-- livro: no Gutenberg, os assuntos da Biblioteca do Congresso ("Detective and mystery stories"); nas lojas,
-- os da BISAC ("FICTION / Mystery & Detective"); nos livros franceses, os da Electre, da Dilicom/CLIL e do Calibre
-- ("Roman policier", "Science-fiction", "Fantastique"). Livro sem etiqueta (MOBI, PDF, quase tudo baixado por aí)
-- segue só pelo texto.
-- Servem só de mapa: dizem de que gênero o livro é (traca_influencias.lua, Infl.perfil). A influência continua
-- andando página a página, pelo que foi lido de verdade.
-- Cada linha: um trecho (minúsculas, sem acento) e as influências que ele indica. Em português, "romance" é
-- o gênero do livro, não o amor: fica de fora.
return {
    -- mistério e investigação
    { "detective", "misterio" }, { "mystery", "misterio" }, { "private investigator", "misterio" },
    -- (sem "murder" nem "theft": "Murder victims' families" é Hamlet, "Pet theft" é The Call of the Wild)
    { "police", "misterio" }, { "suspense", "misterio" },
    { "thriller", "misterio" }, { "policial", "misterio" }, { "investigac", "misterio" }, { "misterio", "misterio" },
    -- (français; sem "polar": pegaria "Polar regions -- Fiction" e "Bipolar disorder" dos livros em inglês)
    { "policier", "misterio" }, { "roman noir", "misterio" },  -- ("Enquêtes policières" cai em "policier")
    { "enigme", "misterio" }, { "mystere", "misterio" },
    -- horror e gótico
    { "horror", "horror" }, { "ghost", "horror" }, { "vampire", "horror" }, { "gothic", "horror" },
    { "supernatural", "horror" }, { "paranormal", "horror" }, { "haunted", "horror" }, { "terror", "horror" },
    { "fantasma", "horror" }, { "vampir", "horror" }, { "gotic", "horror" }, { "sobrenatural", "horror" },
    { "horreur", "horror" }, { "epouvante", "horror" }, { "fantome", "horror" },  -- (français; sem "terreur": a Revolução)
    { "gothique", "horror" }, { "surnaturel", "horror" },
    -- aventura e exploração
    { "adventure", "aventura" }, { "sea stories", "aventura" }, { "voyages", "aventura" }, { "travelers", "aventura" },
    { "shipwreck", "aventura" }, { "pirates", "aventura" }, { "explor", "aventura" }, { "aventura", "aventura" },
    { "viagens", "aventura" }, { "pirata", "aventura" }, { "naufragio", "aventura" },
    { "d'aventure", "aventura" }, { "d\226\128\153aventure", "aventura" }, { "aventures", "aventura" },  -- (français; não "aventure", que pega "Aventureiros")
    { "naufrage", "aventura" },
    -- fantasia épica
    { "fantasy", "epica" }, { "epic", "epica" }, { "imaginary wars", "epica" }, { "knights", "epica" },
    { "fantasia", "epica" }, { "epopeia", "epica" }, { "cavalaria", "epica" },
    { "epique", "epica" }, { "epopee", "epica" }, { "chevalerie", "epica" },  -- (français)
    -- mito e folclore
    -- "legends", não "legend": "(Legendary character)" é Hamlet, Lear. Até 28/11/2026 este comentário ficava no meio
    -- da linha e engolia "folklore" e "fairy tales"; agora o conto de fadas tem influência própria (fadas, §10).
    { "mytholog", "mito" }, { "legends", "mito" }, { "folklore", "mito" }, { "fairy tales", "fadas" },
    { "mitolog", "mito" }, { "lenda", "mito" }, { "folclore", "mito" }, { "contos de fada", "fadas" },
    { "cuentos de hadas", "fadas" },
    -- (français; não "conte", que pega "contemporain" e "contemporary")
    { "legendes", "mito" }, { "conte de fee", "fadas" }, { "contes de fee", "fadas" },
    -- realismo mágico e fantástico
    { "magic realism", "magico" }, { "magical realism", "magico" }, { "fantastic fiction", "magico" },
    { "realismo magico", "magico" }, { "fantastico", "magico" },
    { "realisme magique", "magico" }, { "fantastique", "magico" },  -- (français)
    -- ficção científica e distopia
    { "science fiction", "ficcao" }, { "dystopia", "ficcao" }, { "utopia", "ficcao" }, { "time travel", "ficcao" },
    { "interplanetary", "ficcao" }, { "ficcao cientifica", "ficcao" }, { "distopia", "ficcao" },
    -- (français; não "sf", que pega "satisfaction", "transfert")
    { "science-fiction", "ficcao" }, { "d'anticipation", "ficcao" }, { "d\226\128\153anticipation", "ficcao" },
    { "dystopie", "ficcao" },
    { "voyage dans le temps", "ficcao" },
    -- romance e drama afetivo
    { "love stories", "romance" }, { "romance fiction", "romance" }, { "courtship", "romance" },
    { "first loves", "romance" }, { "man-woman relationships", "romance" }, { "historia de amor", "romance" },
    { "romantic", "romance" }, { "romantico", "romance" },
    -- (français: "d'amour" com apóstrofo reto e curvo; "romance" e "roman" sozinhos ficam de fora)
    { "d'amour", "romance" }, { "d\226\128\153amour", "romance" }, { "roman sentimental", "romance" },
    { "romans sentimentaux", "romance" },
    { "romantique", "romance" },
    -- sátira e comédia
    { "satire", "satira" }, { "humorous", "satira" }, { "humor", "satira" }, { "comed", "satira" },
    { "satira", "satira" }, { "comedia", "satira" },
    { "humoristique", "satira" },  -- (français; não "humour", que pega o inglês britânico; "satire", "comedie" e "tragedie" já caem em "satire", "comed" e "traged")
    -- tragédia
    { "traged", "tragedia" }, { "tragedia", "tragedia" },
    -- psicologia e introspecção
    { "psychological", "psicologia" }, { "psicologic", "psicologia" },
    { "psychologique", "psicologia" },  -- (français)
    -- realismo social
    { "social classes", "social" }, { "social conditions", "social" }, { "social problems", "social" },
    { "working class", "social" }, { "slums", "social" }, { "poor", "social" }, { "immigrants", "social" },
    { "pobreza", "social" }, { "operari", "social" },
    { "romans sociaux", "social" }, { "classes sociales", "social" }, { "pauvrete", "social" },  -- (français)
    -- poesia e lirismo
    { "poetry", "poesia" }, { "poems", "poesia" }, { "sonnets", "poesia" }, { "poesia", "poesia" },
    { "poema", "poesia" }, { "soneto", "poesia" },
    { "poesie", "poesia" }, { "poeme", "poesia" },  -- (français)
    -- filosofia e metafísica
    { "philosophy", "filosofia" }, { "ethics", "filosofia" }, { "metaphysics", "filosofia" },
    { "filosofia", "filosofia" }, { "metafisica", "filosofia" },
    { "philosophie", "filosofia" }, { "metaphysique", "filosofia" }, { "ethique", "filosofia" },  -- (français)
    -- existencialismo e absurdo
    { "existential", "existencial" }, { "absurd", "existencial" }, { "existencial", "existencial" },
    { "existentiel", "existencial" },  -- (français; "absurde", "nihilisme" e "pessimisme" já caem nos de cima)
    -- niilismo e ceticismo
    { "nihilism", "niilismo" }, { "pessimism", "niilismo" }, { "niilismo", "niilismo" }, { "pessimismo", "niilismo" },
}
