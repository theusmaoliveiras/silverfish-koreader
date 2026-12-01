--[[--
Vocabulaire de chaque thème (français) : les mots qu'elle tire du sujet qu'elle a digéré. Mêmes six types
que dominios_pt.lua, avec la convention française :
  gosto       après "un goût" (inclut "de"/"d'") :  "de sel"
  cheiro      après "une odeur" (inclut "de"/"d'") : "d'algue"
  comparacao  après "comme" :                       "une vague qui se brise"
  exclamacao  phrase entière :                      "Terre en vue !"
  lugar       avec sa préposition :                 "sur le pont"
  coisa       avec son article :                    "une ancre"
_causa : la mauvaise humeur avec un vrai motif tiré du livre ({evento} vient avec "ce"/"cet"/"cette").
Ne jamais parler du lecteur avec un adjectif genré.
]]

local D = {}

D.morte = {
    gosto = { "de bougie éteinte", "de terre mouillée", "de fleur fanée", "de cendre", "de thé froid d'enterrement" },
    cheiro = { "de chrysanthème", "de bougie consumée", "de terre retournée", "de naphtaline", "de fleurs d'enterrement" },
    comparacao = { "un glas d'enterrement", "une bougie en fin de vie", "un portrait au ruban noir", "une lettre que personne ne lira", "une horloge arrêtée" },
    exclamacao = { "Que Dieu ait son âme !", "Repose en paix !", "Ah, le deuil !", "Jésus, Marie, Joseph !" },
    lugar = { "dans un cimetière", "derrière un cercueil", "dans une chapelle vide", "à une veillée funèbre", "sous une pierre tombale" },
    coisa = { "une couronne de fleurs", "un voile noir", "un cercueil en papier", "une pierre tombale sans nom", "une horloge arrêtée" },
}
D.amor = {
    gosto = { "de bonbon", "de lettre parfumée", "de fraise", "de baiser volé", "de miel" },
    cheiro = { "de rose", "de lettre parfumée", "de lavande", "de fleur d'oranger", "de poudre de riz" },
    comparacao = { "un billet plié en quatre", "un soupir de balcon", "un cœur dessiné dans la marge", "une valse", "une paire de gants oubliée" },
    exclamacao = { "Ah, l'amour !", "Quelle romance !", "Soupir !", "Tiens bon, mon cœur !" },
    lugar = { "sur un balcon au clair de lune", "dans un bal", "sous une fenêtre", "dans une roseraie", "sur un banc public" },
    coisa = { "une lettre d'amour", "une bague", "une rose séchée", "un mouchoir brodé", "un portrait dans un médaillon" },
}
D.guerra = {
    gosto = { "de poudre", "de rouille", "de ration de soldat", "de fumée", "de boue de tranchée" },
    cheiro = { "de poudre", "de fumée", "de cuir de botte", "de boue", "de métal chaud" },
    comparacao = { "un tambour de marche", "une balle perdue", "une carte déchirée", "un canon", "une tranchée détrempée" },
    exclamacao = { "Aux armes !", "Feu !", "Repli !", "Garde-à-vous !" },
    lugar = { "dans une tranchée", "sur le champ de bataille", "derrière une barricade", "dans une caserne", "en première ligne" },
    coisa = { "une médaille", "un casque cabossé", "une baïonnette", "un drapeau déchiré", "une carte de bataille" },
}
D.mar = {
    gosto = { "de sel", "d'embruns", "d'eau de coco", "de poisson séché", "d'algue" },
    cheiro = { "d'embruns", "de sel", "de corde mouillée", "d'algue", "de bois de navire" },
    comparacao = { "une vague qui se brise", "un navire dans la tempête", "une ancre", "une marée basse", "un phare allumé" },
    exclamacao = { "Terre en vue !", "Un homme à la mer !", "Marée haute !", "Par la barbe de Neptune !" },
    lugar = { "sur le pont", "sur une île déserte", "dans la cale d'un navire", "dans un phare", "au fond de la mer" },
    coisa = { "une ancre", "une bouteille à la mer", "une boussole", "un coquillage", "une carte au trésor" },
}
D.fe = {
    gosto = { "d'hostie", "d'eau bénite", "de pain de monastère", "d'encens", "de vin de messe" },
    cheiro = { "d'encens", "de cierge d'église", "de bois de confessionnal", "de cire", "de myrrhe" },
    comparacao = { "une cloche d'église", "une prière murmurée", "un vitrail", "une procession", "un chapelet usé" },
    exclamacao = { "Seigneur, aie pitié !", "Alléluia !", "Amen !", "Mon Dieu !" },
    lugar = { "dans une église vide", "dans un monastère", "dans un confessionnal", "devant un autel", "dans une chapelle au bord de la route" },
    coisa = { "un chapelet", "un cierge votif", "une image pieuse", "une bible usée", "un crucifix" },
}
D.dinheiro = {
    gosto = { "de pièce", "de vieux billet", "d'or", "de coffre-fort", "d'intérêts" },
    cheiro = { "de billet neuf", "de coffre fermé", "de cuir de portefeuille", "d'encre de banque", "de métal" },
    comparacao = { "un coffre verrouillé", "une dette", "une fausse pièce", "un relevé bancaire", "un héritage disputé" },
    exclamacao = { "Quelle fortune !", "De l'or !", "Faillite !", "Plus un sou !" },
    lugar = { "dans une banque", "derrière un comptoir", "dans un coffre", "chez un prêteur sur gages", "chez le notaire" },
    coisa = { "une pièce d'or", "un testament", "un billet à ordre", "un coffre-fort", "un livre de comptes" },
}
D.loucura = {
    gosto = { "de remède amer", "de tisane de camomille", "de craie", "de miroir", "de papier peint" },
    cheiro = { "d'éther", "de grenier fermé", "de vieux papier peint", "de médicament", "de bougie de minuit" },
    comparacao = { "un rire dans le couloir", "un miroir fêlé", "une horloge qui tourne à l'envers", "un escalier sans fin", "une voix dans le grenier" },
    exclamacao = { "Je perds la tête !", "Quel délire !", "Ha !", "Au secours, les murs parlent !" },
    lugar = { "dans un grenier verrouillé", "dans un couloir sans fin", "dans un asile", "derrière le papier peint", "à l'intérieur d'un miroir" },
    coisa = { "un miroir fêlé", "une camisole de force", "un journal griffonné", "une clé sans porte", "un papier peint jaune" },
}
D.tempo = {
    gosto = { "de poussière", "de rouille", "de pain rassis", "de thé froid", "de gâteau d'hier" },
    cheiro = { "de poussière", "de vieille horloge", "d'album photo", "de grenier", "de papier jauni" },
    comparacao = { "un sablier", "du sable qui s'écoule", "un calendrier arraché", "une aiguille en retard", "un portrait délavé" },
    exclamacao = { "Tic-tac !", "Il est déjà tard !", "Ah, les années !", "Quelle heure est-il ?" },
    lugar = { "dans une tour d'horloge", "dans un grenier poussiéreux", "dans un album photo", "dans une vieille gare", "au siècle dernier" },
    coisa = { "une montre à gousset", "un sablier", "un vieux calendrier", "un portrait délavé", "une bougie usée" },
}
D.cidade = {
    gosto = { "de suie", "de café du coin", "d'asphalte", "de beignet de foire", "de fumée de tramway" },
    cheiro = { "de suie", "de pluie sur l'asphalte", "de café de boulangerie", "de journal mouillé", "de fumée d'usine" },
    comparacao = { "un tramway bondé", "un coin de rue animé", "un réverbère allumé", "une place noire de monde", "un immeuble bruyant" },
    exclamacao = { "Quel vacarme !", "Attention au tramway !", "Édition spéciale ! Édition spéciale !", "Quelle foule !" },
    lugar = { "au coin d'une rue", "dans un immeuble populaire", "sur une place bondée", "dans un tramway", "dans une rue pavée" },
    coisa = { "un journal froissé", "un ticket de tramway", "un parapluie", "un réverbère", "un chapeau oublié" },
}
D.natureza = {
    gosto = { "de feuille", "de rosée", "d'herbe", "de fruit cueilli sur l'arbre", "de terre" },
    cheiro = { "de sous-bois", "de pluie sur la terre", "de fleur des champs", "d'eucalyptus", "de foin" },
    comparacao = { "une branche dans le vent", "une rivière qui court", "un vieil arbre", "un champ en fleurs", "une clôture en bois" },
    exclamacao = { "Quel vert !", "Regarde la rivière !", "Ah, la campagne !", "Ça sent la pluie !" },
    lugar = { "au milieu des bois", "au bord d'une rivière", "sous un arbre", "dans un champ de blé", "dans une clairière" },
    coisa = { "une feuille sèche", "une branche", "un galet de rivière", "un nid", "une fleur pressée" },
}
D.comida = {
    gosto = { "de gâteau de maïs", "de pain chaud", "de confiture", "de beurre", "de café au lait" },
    cheiro = { "de pain sorti du four", "de café", "de cannelle", "de soupe", "de gâteau" },
    comparacao = { "un banquet", "un flan qui tremble", "une casserole sur le feu", "un gâteau qui gonfle", "une table de dimanche" },
    exclamacao = { "Quelle faim !", "Un délice !", "À table !", "Quel festin !" },
    lugar = { "dans une cuisine", "à une table de dîner", "dans une pâtisserie", "dans un garde-manger", "à un pique-nique" },
    coisa = { "une cuillère en bois", "un flan", "une corbeille à pain", "une tasse ébréchée", "un livre de recettes" },
}
D.familia = {
    gosto = { "de déjeuner du dimanche", "de gâteau de mamie", "de goûter", "de pain maison", "de compote" },
    cheiro = { "de maison de mamie", "de linge sur la corde", "de déjeuner du dimanche", "de vieille armoire", "de vieux savon" },
    comparacao = { "une grande table de famille", "un portrait de famille", "une dispute au réveillon", "une maison pleine de chambres", "un héritage partagé" },
    exclamacao = { "Ah, la famille !", "Quels parents !", "Maman !", "Tout le monde à table !" },
    lugar = { "dans la salle à manger", "chez la grand-mère", "dans une chambre d'enfant", "à un réveillon de Noël", "dans une grande demeure" },
    coisa = { "un album de famille", "un testament", "une nappe brodée", "un portrait ovale", "un patchwork" },
}
D.infancia = {
    gosto = { "de bonbon gélifié", "de barbe à papa", "de lait chocolaté", "de sucette", "de bouillie" },
    cheiro = { "de crayon de cire", "de pâte à modeler", "de talc", "de crayon de couleur", "de bonbon" },
    comparacao = { "une toupie qui tourne", "un cerf-volant dans le ciel", "une balançoire", "une ronde enfantine", "une dent de lait" },
    exclamacao = { "Youpi !", "Chat perché !", "Il était une fois !", "C'est toi qui t'y colles !" },
    lugar = { "sur une balançoire", "dans une cabane dans l'arbre", "dans un jardin", "dans une salle de classe", "sous le lit" },
    coisa = { "une toupie", "une poupée", "un cahier d'écriture", "une bille", "un ours en peluche" },
}
D.politica = {
    gosto = { "de vieux discours", "d'encre de journal", "de promesse en l'air", "de café de cabinet", "de papier tamponné" },
    cheiro = { "de cigare", "d'encre de journal", "de cabinet fermé", "de papier tamponné", "de cire de palais" },
    comparacao = { "un discours sans fin", "une élection serrée", "un décret", "un complot dans le couloir", "un tampon" },
    exclamacao = { "À l'ordre !", "Vive la république !", "À bas le roi !", "Coup d'État !" },
    lugar = { "dans un parlement", "dans un palais", "dans un meeting", "dans un cabinet fermé", "dans une assemblée" },
    coisa = { "un décret", "un bulletin de vote", "un tampon", "un discours froissé", "une écharpe présidentielle" },
}
D.ciencia = {
    gosto = { "de craie de tableau", "d'éther", "de métal de laboratoire", "d'encre de formule", "de poussière de lentille" },
    cheiro = { "de laboratoire", "d'éther", "d'alcool", "d'ozone", "de fil brûlé" },
    comparacao = { "une expérience qui a mal tourné", "un tube à essai", "un microscope", "une longue formule", "une étincelle électrique" },
    exclamacao = { "Eurêka !", "Hypothèse !", "Quelle découverte !", "Pour la science !" },
    lugar = { "dans un laboratoire", "dans un observatoire", "derrière un microscope", "dans un cours de physique", "à l'intérieur d'une drôle de machine" },
    coisa = { "un tube à essai", "une lentille", "un cahier de formules", "un engrenage", "un télescope" },
}
D.solidao = {
    gosto = { "de thé froid", "de pain en solitaire", "de silence", "de café pour une seule tasse", "de soupe claire" },
    cheiro = { "de chambre fermée", "de pluie sur la vitre", "de maison vide", "de draps rangés", "de poussière" },
    comparacao = { "une chaise vide", "un phare sans navire", "une lettre sans réponse", "une île", "un écho" },
    exclamacao = { "Il y a quelqu'un ?", "Personne !", "Ah, le silence.", "Allô ?" },
    lugar = { "dans une chambre vide", "sur une île", "dans un phare", "dans une maison sans personne", "dans une gare déserte" },
    coisa = { "une chaise vide", "une tasse esseulée", "une lettre sans réponse", "un parapluie solitaire", "une bougie allumée" },
}
D.arte = {
    gosto = { "de peinture à l'huile", "de vernis", "de fusain", "d'aquarelle", "de plâtre" },
    cheiro = { "de peinture à l'huile", "de térébenthine", "de vernis", "d'atelier", "de vieille partition" },
    comparacao = { "un tableau de travers", "une symphonie", "une sculpture inachevée", "un sonnet", "une scène vide" },
    exclamacao = { "Bravo !", "Bis !", "Quel chef-d'œuvre !", "Muse, aide-moi !" },
    lugar = { "dans un atelier", "dans un théâtre", "dans un musée", "sur une scène", "dans une galerie" },
    coisa = { "un pinceau", "une partition", "un buste en plâtre", "un cadre vide", "un violon" },
}
D.animais = {
    gosto = { "d'herbe", "d'os", "de croquettes", "de plume", "de poil" },
    cheiro = { "d'étable", "de chien mouillé", "de foin", "de nid", "de terrier" },
    comparacao = { "un cheval au galop", "une chouette", "un chat sur le toit", "une baleine", "un chien fidèle" },
    exclamacao = { "Ouaf !", "Miaou !", "Quelle bête !", "Hue, cheval !" },
    lugar = { "dans une étable", "dans un terrier", "dans un nid", "sur le dos d'un cheval", "dans une grange" },
    coisa = { "un fer à cheval", "une plume", "un collier", "un nid", "un os" },
}
D.noite = {
    gosto = { "de rosée", "de lait tiède", "de lune", "de bougie", "de tisane de minuit" },
    cheiro = { "de nuit fraîche", "de bougie allumée", "de belle-de-nuit", "de draps", "de rosée" },
    comparacao = { "une pleine lune", "une chouette éveillée", "une bougie en fin de vie", "un ciel sans étoiles", "un couloir sombre" },
    exclamacao = { "Bonne nuit !", "Chut, il est minuit passé !", "Quelle lune !", "Chut !" },
    lugar = { "sous la lune", "dans une rue sombre", "sur un toit à minuit", "dans une chambre sans lumière", "dans une tour" },
    coisa = { "une lampe à huile", "une bougie", "un chandelier", "un bonnet de nuit", "une lanterne" },
}
D.viagem = {
    gosto = { "de poussière de route", "de café de gare", "de pain de voyage", "de sel de port", "de fumée de train" },
    cheiro = { "de vieille valise", "de fumée de train", "de chemin de terre", "de cuir de selle", "de charbon de locomotive" },
    comparacao = { "une diligence qui cahote", "un train qui siffle", "une carte pliée", "une valise pleine", "une route sans fin" },
    exclamacao = { "En route !", "Tout le monde à bord !", "Prochain arrêt !", "Sur les routes !" },
    lugar = { "dans une diligence", "dans un train de nuit", "dans une auberge", "dans une gare", "sur un chemin de terre" },
    coisa = { "une valise", "un billet de train", "une carte", "une boussole", "un passeport" },
}
D.vinganca = {
    gosto = { "de poison", "de fer", "de plat froid", "de sang", "de cendre" },
    cheiro = { "de poudre", "de fer", "de poison", "de sang", "de fumée" },
    comparacao = { "une promesse de sang", "une lame cachée", "un plat qui se mange froid", "une vieille dette", "un duel à l'aube" },
    exclamacao = { "Vengeance !", "Il va payer !", "Œil pour œil !", "Je n'oublierai jamais !" },
    lugar = { "dans un duel à l'aube", "dans un cachot", "derrière un rideau", "à un carrefour", "dans un château en ruine" },
    coisa = { "un poignard", "un flacon de poison", "un gant jeté à terre", "une lettre anonyme", "une liste de noms" },
}
D.liberdade = {
    gosto = { "de vent", "d'air pur", "de pain partagé", "de fruit volé", "de pluie" },
    cheiro = { "de vent", "de plaine", "de large", "de pluie", "de grand chemin" },
    comparacao = { "un oiseau hors de sa cage", "une porte ouverte", "un cri", "une chaîne brisée", "un cheval en liberté" },
    exclamacao = { "Liberté !", "Ouvrez les portes !", "À bas les chaînes !", "Envole-toi !" },
    lugar = { "en rase campagne", "hors de la cage", "au sommet d'une colline", "sur une route sans panneau", "en pleine mer" },
    coisa = { "une clé", "une chaîne brisée", "une cage ouverte", "un drapeau", "un cerf-volant" },
}
D.saber = {
    gosto = { "de parchemin", "d'encre de plume", "de poussière de bibliothèque", "de craie", "de tisane d'étude" },
    cheiro = { "de bibliothèque", "de parchemin", "de dos de cuir", "d'encre de plume", "de bougie d'étude" },
    comparacao = { "une encyclopédie", "un long cours", "une note de bas de page", "un dictionnaire ouvert", "une bibliothèque entière" },
    exclamacao = { "Sapere aude !", "Élémentaire !", "Quelle érudition !", "Quod erat demonstrandum !" },
    lugar = { "dans une bibliothèque", "dans une université", "dans un cabinet d'étude", "dans un monastère de copistes", "dans une académie" },
    coisa = { "un parchemin", "une loupe", "un encrier", "un dictionnaire", "un globe terrestre" },
}
D.medo = {
    gosto = { "de sueur froide", "de bougie éteinte", "de rouille", "de poussière de crypte", "de toile d'araignée" },
    cheiro = { "de cave", "de moisi", "de bougie éteinte", "de crypte", "de terre humide" },
    comparacao = { "un grincement de porte", "une ombre dans le couloir", "un hurlement", "un pas dans le noir", "un murmure derrière le rideau" },
    exclamacao = { "Au secours !", "Qui est là ?", "Seigneur !", "Ah, un fantôme !" },
    lugar = { "dans une cave obscure", "dans une crypte", "dans un château hanté", "dans un couloir sans lumière", "sous l'escalier" },
    coisa = { "une toile d'araignée", "une clé rouillée", "un chandelier éteint", "un portrait dont les yeux vous suivent", "un cercueil entrouvert" },
}

-- Cause inventée ensuite : la mauvaise humeur gagne un vrai motif (l'événement d'un chapitre récent).
D._causa = {
    eventos = {
        morte = "cette mort", casamento = "ce mariage", viagem = "ce voyage", carta = "cette lettre",
        tempestade = "cette tempête", doenca = "cette fièvre", festa = "cette fête", briga = "cette dispute",
        fuga = "cette fuite", crime = "ce crime",
    },
    jovem = {
        "Je me suis réveillée toute triste. Ça doit être {evento} dans « {livro} ».",
        "Je suis toute flétrie aujourd'hui. Je crois que c'est {evento} dans « {livro} ».",
        "Je ne sais pas pourquoi je suis comme ça. Ou plutôt si : {evento} dans « {livro} ».",
        "Impossible de me l'ôter de la tête : {evento} dans « {livro} ».",
    },
    velha = {
        "Mauvaise humeur. Ça doit être {evento} dans « {livro} ». Je ne m'en suis jamais remise.",
        "Réveil aigre. C'est encore {evento} dans « {livro} », j'en suis sûre.",
        "Si je suis insupportable, c'est à cause de {evento} dans « {livro} ».",
        "Ne me demande rien aujourd'hui. C'est encore {evento} dans « {livro} ».",
    },
}

-- obsessions de niche, lot 1 (BRAIN-EXPANSION.md §28-§30, approuvées le 27/11/2026)
D.navios = {
    gosto = { "de goudron", "de biscuit de mer", "d'eau de tonneau", "de gros sel", "de corde mouillée" },
    cheiro = { "de goudron", "de toile mouillée", "de bois de pont", "de cale humide", "d'embruns" },
    comparacao = { "un mât qui grince", "une voile gonflée", "un navire qui gîte", "une cloche de bord", "une ancre qu'on jette" },
    exclamacao = { "Hissez les voiles !", "Tout le monde sur le pont !", "Au vent !", "Mouillez l'ancre !" },
    lugar = { "sur la dunette", "dans le nid-de-pie", "dans la cale", "sur le gaillard d'avant", "dans la cabine du capitaine" },
    coisa = { "un nœud marin", "un journal de bord", "une longue-vue", "une cloche de navire", "une rose des vents" },
}
D.piratas = {
    gosto = { "de rhum", "de poudre", "de viande séchée", "de citron de bord", "de pièce mordue" },
    cheiro = { "de poudre", "de rhum renversé", "de vieux coffre", "de carte moisie", "de fumée de canon" },
    comparacao = { "un coffre enterré", "un perroquet qui jure", "une jambe de bois sur le pont", "un pavillon à tête de mort", "une croix sur une carte" },
    exclamacao = { "À l'abordage !", "Yo-ho-ho !", "De l'or en vue !", "Mille sabords !" },
    lugar = { "sur une île au trésor", "sous un cocotier", "à bord d'un navire pirate", "dans une grotte de contrebandiers", "au fond d'un coffre" },
    coisa = { "une carte au trésor", "un bandeau sur l'œil", "un doublon", "une boussole cassée", "une bouteille de rhum" },
}
D.fronteira = {
    gosto = { "de haricots à la marmite", "de café de feu de camp", "de poussière de piste", "de bœuf séché", "d'eau de gourde" },
    cheiro = { "de cuir de selle", "de feu de camp", "de poussière", "de cheval en sueur", "de poudre" },
    comparacao = { "un troupeau qui passe", "une diligence en retard", "une porte de saloon qui bat", "un lasso dans les airs", "un coyote qui hurle" },
    exclamacao = { "Yi-ha !", "Haut les mains !", "Rassemblez le troupeau !", "Passe ton chemin, étranger !" },
    lugar = { "dans un saloon", "dans la prairie", "dans le corral", "dans une diligence", "près d'un feu de camp" },
    coisa = { "une étoile de shérif", "une selle usée", "un chapeau à larges bords", "un éperon", "un avis de recherche" },
}
D.trens = {
    gosto = { "de charbon", "de café de wagon-restaurant", "de suie", "de sandwich de gare", "de rouille" },
    cheiro = { "de fumée de locomotive", "de charbon", "de graisse de rail", "de banquette en cuir", "de suie" },
    comparacao = { "un sifflet dans le virage", "un train en retard", "un wagon qui cahote", "un quai désert", "une locomotive qui souffle" },
    exclamacao = { "En voiture !", "Prochain arrêt !", "Tchou-tchou !", "Billets, s'il vous plaît !" },
    lugar = { "dans un wagon-lit", "sur un quai", "dans un tunnel", "dans la cabine du mécanicien", "dans une petite gare de campagne" },
    coisa = { "un billet poinçonné", "une horloge de gare", "une valise en cuir", "un sifflet", "un horaire froissé" },
}
D.detetives = {
    gosto = { "d'encre de tampon", "de thé froid de permanence", "de poudre à empreintes", "de café de commissariat", "de papier de dossier" },
    cheiro = { "de brouillard de rue", "de craie", "de pardessus mouillé", "de papier d'archives", "de cire de commissariat" },
    comparacao = { "une empreinte dans la boue", "une loupe sur le bureau", "un alibi troué", "une porte fermée de l'intérieur", "un suspect qui transpire" },
    exclamacao = { "Affaire classée !", "Un indice !", "Personne ne sort de cette pièce !", "Le coupable est parmi nous !" },
    lugar = { "dans un commissariat", "sur la scène du crime", "derrière un rideau", "dans une ruelle noyée de brouillard", "dans une salle d'interrogatoire" },
    coisa = { "une loupe", "un carnet de notes", "une empreinte digitale", "une clé sans propriétaire", "un portrait-robot" },
}
D.coroas = {
    gosto = { "de vin en coupe d'argent", "de pain de banquet", "de cire à cacheter", "de sanglier rôti", "de fer d'armure" },
    cheiro = { "de pierre froide", "de torche allumée", "de vieille tapisserie", "d'écurie royale", "d'encens de chapelle" },
    comparacao = { "un pont-levis qui s'abaisse", "une trompette sur le donjon", "un étendard au vent", "un tournoi à midi", "une armure vide dans le couloir" },
    exclamacao = { "Ouvrez les portes !", "Vive la couronne !", "Aux armes !", "Que le tournoi commence !" },
    lugar = { "dans une tour", "dans la salle du trône", "dans un cachot", "sur les remparts", "derrière une tapisserie" },
    coisa = { "un blason", "un sceau de cire", "une couronne", "un calice", "une clé de château" },
}
D.caes = {
    gosto = { "de biscuit pour chien", "d'os", "de léchouille", "de poil", "de balle pleine de bave" },
    cheiro = { "de chien mouillé", "de collier en cuir", "d'os enterré", "de poils sur le canapé", "de terre de jardin" },
    comparacao = { "une queue qui remue", "un aboiement au portail", "une truffe à la fenêtre", "un chien qui attend à la porte", "une oreille dressée" },
    exclamacao = { "Assis !", "Va chercher !", "C'est qui le bon chien ?", "Ouaf !" },
    lugar = { "dans une niche", "dans le jardin", "sous la table", "sur le paillasson", "dans un chenil" },
    coisa = { "un collier", "un os en caoutchouc", "une gamelle d'eau", "une laisse", "une balle mâchouillée" },
}
D.medicos = {
    gosto = { "de sirop", "de cachet amer", "d'éther", "d'alcool à 90°", "de tisane de convalescence" },
    cheiro = { "d'éther", "d'iode", "de draps bouillis", "de savon d'hôpital", "d'alcool" },
    comparacao = { "un stéthoscope glacé", "une ordonnance illisible", "une salle commune d'hôpital", "un thermomètre qui grimpe", "une garde de nuit" },
    exclamacao = { "Respirez à fond !", "Dites trente-trois !", "Repos absolu !", "Appelez le médecin !" },
    lugar = { "à l'infirmerie", "dans un cabinet médical", "au bloc opératoire", "sur un brancard", "dans une salle d'attente" },
    coisa = { "un stéthoscope", "une trousse de médecin", "une seringue", "un thermomètre", "une ordonnance" },
}
D.fantasmas = {
    gosto = { "de cire de bougie", "de poussière de grenier", "d'air froid", "de toile d'araignée", "de thé oublié" },
    cheiro = { "de bougie soufflée", "de grenier fermé", "de fleur de cimetière", "de naphtaline", "de moisi de vieille demeure" },
    comparacao = { "une chaîne qu'on traîne", "un drap qui flotte", "une porte qui grince toute seule", "un murmure dans le couloir", "un portrait dont les yeux vous suivent" },
    exclamacao = { "Hou-hou !", "Qui est là ?", "Trois coups !", "Brrr, quel frisson !" },
    lugar = { "dans un manoir abandonné", "au grenier", "dans un couloir obscur", "derrière un miroir", "dans un escalier qui grince" },
    coisa = { "un chandelier", "un vieux drap", "une chaîne rouillée", "un portrait ancien", "une boîte à musique" },
}
D.espaco = {
    gosto = { "de repas en tube", "de poussière de météore", "d'air recyclé", "de poussière de lune", "de métal froid" },
    cheiro = { "d'ozone", "de fil grillé", "d'air de capsule", "de carburant de fusée", "de poussière d'étoile" },
    comparacao = { "une étoile filante", "une fusée qui décolle", "un vaisseau en orbite", "une planète sans nom", "un signal venu de loin" },
    exclamacao = { "Mise à feu !", "Gravité zéro !", "Bip-bip !", "Ici la Terre !" },
    lugar = { "dans une station spatiale", "sur Mars", "dans la ceinture d'astéroïdes", "dans une capsule", "sur la face cachée de la lune" },
    coisa = { "un casque d'astronaute", "une soucoupe volante", "un drapeau sur la lune", "une radio à ondes courtes", "une carte du ciel" },
}

-- obsessions de niche, lot 1 (BRAIN-EXPANSION.md §28-§30, approuvées le 27/11/2026)
D.clero = {
    gosto = { "de pain de couvent", "de tisane de bonne sœur", "de papier de missel", "de gâteau de couvent", "de soupe de monastère" },
    cheiro = { "de cire de sacristie", "de soutane rangée", "de banc d'église", "de recueil de sermons", "de pierre de cloître" },
    comparacao = { "un sermon du dimanche", "une cloche qui appelle à la messe", "une chaire vide", "une file devant le confessionnal", "un chœur de religieuses" },
    exclamacao = { "Amen !", "Quel sermon !", "Silence dans l'église !", "Sonnez les cloches !" },
    lugar = { "en chaire", "dans un cloître", "dans une sacristie", "dans le chœur de l'église", "dans une cellule de couvent" },
    coisa = { "un missel", "un rosaire", "une soutane", "une cloche de chapelle", "un recueil de sermons" },
}
D.revolucoes = {
    gosto = { "de poudre de barricade", "de pain rationné", "d'encre de tract", "de fumée de rue", "de vin de taverne" },
    cheiro = { "de poudre", "de papier de tract", "de pavé de barricade", "de fumée", "de taverne bondée" },
    comparacao = { "une barricade au coin de la rue", "un tract qui passe de main en main", "une foule qui chante", "un tocsin qui sonne", "un drapeau déchiré" },
    exclamacao = { "Aux barricades !", "À bas le tyran !", "Liberté !", "Le peuple est dans la rue !" },
    lugar = { "sur une barricade", "dans une taverne de conspirateurs", "sur une place noire de monde", "dans une imprimerie clandestine", "dans une cave de réunion secrète" },
    coisa = { "un tract", "un drapeau déchiré", "une barricade de chaises", "une affiche placardée", "un manifeste" },
}
D.escolas = {
    gosto = { "de craie", "de cantine", "de crayon mâchonné", "de gomme", "d'encre de stylo-plume" },
    cheiro = { "de craie", "de cahier neuf", "de boîte à goûter", "de cire de parquet de classe", "de copie double" },
    comparacao = { "une sonnerie de récré", "une interro surprise", "une dictée au tableau", "un appel", "un mot qui passe de pupitre en pupitre" },
    exclamacao = { "Présent !", "Silence dans la classe !", "Interro surprise !", "Récré !" },
    lugar = { "dans une salle de classe", "dans la cour de récré", "au fond de la classe", "dans une bibliothèque d'école", "dans un dortoir de pensionnat" },
    coisa = { "un cahier", "un abécédaire", "une trousse", "une règle", "un bulletin" },
}
D.jardins = {
    gosto = { "de pétale", "de miel", "de rosée", "de menthe", "de fruit cueilli sur l'arbre" },
    cheiro = { "de terre arrosée", "de rose", "de jasmin", "d'herbe coupée", "de compost" },
    comparacao = { "un rosier taillé", "un escargot dans le massif", "un arrosoir oublié", "une abeille qui bourdonne", "une haie tirée au cordeau" },
    exclamacao = { "Quelle floraison !", "Attention au massif !", "Il a plu sur les roses !", "Regarde, un escargot !" },
    lugar = { "dans un massif", "dans une serre", "sous un rosier", "sur un banc de jardin", "dans un verger" },
    coisa = { "un arrosoir", "un sécateur", "un pot en terre cuite", "une graine", "un chapeau de jardinier" },
}
D.cavalos = {
    gosto = { "d'avoine", "de sucre en morceaux", "de foin", "de pomme", "d'herbe" },
    cheiro = { "d'écurie", "de foin", "de cuir de harnais", "de cheval en sueur", "de paille" },
    comparacao = { "un galop sur la route", "un hennissement dans le noir", "un fer qui claque sur la pierre", "une crinière au vent", "un poulain maladroit" },
    exclamacao = { "Hue !", "Hop !", "Ho !", "Au galop !" },
    lugar = { "dans une écurie", "en croupe", "dans un haras", "dans un box", "sur un champ de courses" },
    coisa = { "un fer à cheval", "une rêne", "un étrier", "une brosse à crinière", "un morceau de sucre" },
}
D.gatos = {
    gosto = { "de lait renversé", "de poisson volé", "de poil", "de croquettes", "de crème" },
    cheiro = { "de poil de chat", "de litière", "de pelote de laine", "de coussin tiède", "de poisson" },
    comparacao = { "une queue qui ondule lentement", "une moustache qui frémit", "un ronron un peu trop près", "une patte derrière le livre", "un œil qui brille dans le noir" },
    exclamacao = { "Chut, le chat !", "Miaou !", "Pas un geste, moustaches !", "Au secours, des griffes !" },
    lugar = { "sur les genoux de quelqu'un", "en haut de la bibliothèque", "sur un coussin", "à la fenêtre, au soleil", "derrière le canapé" },
    coisa = { "une pelote de laine", "une soucoupe de lait", "un grelot de collier", "un griffoir", "une souris en tissu" },
}
D.ilhas = {
    gosto = { "d'eau de coco", "de poisson grillé sur la braise", "de crabe", "de fruit à pain", "d'eau de pluie" },
    cheiro = { "de sable chaud", "de feu de plage", "de cocotier", "d'algue", "de bois de radeau" },
    comparacao = { "une bouteille qui s'échoue sur la plage", "un feu de naufragé", "une tortue qui remonte la plage", "un cocotier tordu", "un navire à l'horizon" },
    exclamacao = { "Terre en vue !", "Au secours !", "Une voile à l'horizon !", "Il n'y a que nous !" },
    lugar = { "sur une île déserte", "dans une cabane de naufragé", "sur un récif", "dans un lagon bleu", "en haut d'un cocotier" },
    coisa = { "un radeau", "une bouteille avec un message", "un journal de naufragé", "un filet de pêche", "une longue-vue cassée" },
}
D.expedicoes = {
    gosto = { "de neige fondue", "de biscuit dur", "de thé de gourde", "de corned-beef", "de sable" },
    cheiro = { "de toile de tente", "de glace", "de pétrole de lampe", "de chameau", "de vent sec" },
    comparacao = { "un traîneau sur la neige", "une caravane à l'horizon", "un drapeau planté au sommet", "une tempête de sable", "une carte pleine de blancs" },
    exclamacao = { "En avant !", "Le sommet !", "De l'eau, là-bas !", "Personne n'est jamais venu jusqu'ici !" },
    lugar = { "sous une tente sur la banquise", "dans une oasis", "au sommet d'un glacier", "dans une caravane", "au camp de base" },
    coisa = { "une boussole", "un traîneau", "un journal d'expédition", "un drapeau", "une carte inachevée" },
}
D.robos = {
    gosto = { "d'huile de machine", "de rouille", "de pile", "de métal", "d'étincelle" },
    cheiro = { "d'huile", "de circuit grillé", "d'ozone", "d'engrenage chaud", "de fil électrique" },
    comparacao = { "un robot qui serre un boulon", "un engrenage qui grince", "une lumière qui clignote dans une poitrine de métal", "une voix de fer-blanc", "un automate à remontoir" },
    exclamacao = { "Bip-boup !", "Erreur ! Erreur !", "Mise en marche !", "J'obéis !" },
    lugar = { "dans une usine de robots", "dans un atelier", "dans un laboratoire", "sur une chaîne de montage", "dans une caisse de pièces détachées" },
    coisa = { "un engrenage", "une vis desserrée", "une clé de remontage", "un tableau de boutons", "un circuit imprimé" },
}
D.prisoes = {
    gosto = { "de pain sec", "de soupe claire", "d'eau de gamelle en fer-blanc", "de rouille de barreaux", "de moisi" },
    cheiro = { "de pierre humide", "de vieille paille", "de rouille", "de chandelle de cellule", "de moisi" },
    comparacao = { "une clé qui tourne dans la serrure", "des traits au mur pour compter les jours", "un geôlier qui fait sa ronde", "une grille qui grince", "un tunnel creusé à la cuillère" },
    exclamacao = { "Silence dans la cellule !", "Évasion !", "Libérez le prisonnier !", "C'est l'heure de la ronde !" },
    lugar = { "dans une cellule", "dans un cachot", "derrière les barreaux", "dans une cour de prison", "dans un tunnel d'évasion" },
    coisa = { "un trousseau de clés", "une paire de menottes", "une chaîne", "un quart en fer-blanc", "une cuillère tordue" },
}
D.monstros = {
    gosto = { "de fumée de dragon", "de soufre", "d'os rongé", "de vase", "d'écaille" },
    cheiro = { "de soufre", "de tanière", "de vase de marécage", "de fumée", "d'haleine de bête" },
    comparacao = { "une ombre beaucoup trop grande", "un rugissement dans la caverne", "une griffe qui gratte à la porte", "un œil énorme dans le noir", "un pas qui fait trembler le sol" },
    exclamacao = { "Cours !", "C'est quoi, cette bête ?!", "Ça s'est réveillé !", "Grrr !" },
    lugar = { "dans une tanière", "sous le lit", "dans une caverne", "au fond du lac", "derrière l'armoire" },
    coisa = { "une écaille", "une dent énorme", "un œuf de dragon", "une griffe", "une empreinte géante" },
}

-- obsessions de niche, lot 1 (BRAIN-EXPANSION.md §28-§30, approuvées le 27/11/2026)
D.livros = {
    gosto = { "de papier brouillon", "d'encre d'encrier", "de colle de reliure", "de papier d'épreuve", "de reliure neuve" },
    cheiro = { "d'encre fraîche", "de papier rangé", "d'imprimerie", "de vieille librairie", "de colle de reliure" },
    comparacao = { "un manuscrit de la main de l'auteur", "une épreuve couverte de corrections", "un chapitre entier rayé", "une dédicace effacée", "une préface plus longue que le livre" },
    exclamacao = { "Quel manuscrit !", "Encore un chapitre !", "Fin !", "Errata !" },
    lugar = { "dans une imprimerie", "chez un bouquiniste", "sur le bureau d'un écrivain", "dans un tiroir à brouillons", "chez un éditeur" },
    coisa = { "un manuscrit", "une plume d'oie", "un encrier", "une liasse d'épreuves", "une édition originale" },
}
D.musica = {
    gosto = { "de colophane", "de pastille pour la gorge", "de papier à musique", "de thé au miel", "de bois de piano" },
    cheiro = { "de colophane", "de touches de piano", "de velours de théâtre", "de vieille partition", "de cire de parquet de salle de bal" },
    comparacao = { "une fausse note", "un piano désaccordé", "une valse dans le salon", "une corde qui casse", "des applaudissements à la fin" },
    exclamacao = { "Bravo !", "Bis !", "La majeur !", "Silence, ça commence !" },
    lugar = { "dans une loge", "derrière le rideau", "dans la fosse d'orchestre", "sur le tabouret du piano", "dans un kiosque à musique" },
    coisa = { "une partition", "un diapason", "une baguette de chef", "une boîte à musique", "un violon sans corde" },
}
D.sonhos = {
    gosto = { "de nuage", "de barbe à papa", "de lait tiède", "d'oreiller", "de brume" },
    cheiro = { "de drap propre", "de lavande de tiroir", "de pluie au petit matin", "d'oreiller de plumes", "de nuit fraîche" },
    comparacao = { "un escalier qui ne finit pas", "une porte qui devient une autre porte", "un rêve qui revient chaque nuit", "une chute sans fond", "une horloge qui fond" },
    exclamacao = { "Réveille-toi !", "Ce n'était qu'un rêve !", "Quel cauchemar !", "Encore cinq minutes !" },
    lugar = { "sous la couette", "sur un nuage", "dans un couloir sans fin", "entre le sommeil et l'éveil", "au fond de l'oreiller" },
    coisa = { "un oreiller", "une veilleuse", "un carnet de rêves", "un attrape-rêves", "une plume égarée" },
}
D.velhice = {
    gosto = { "de tisane de fenouil", "de biscuit en boîte de fer", "de bouillon de poule", "de sablé", "de bonbon à la menthe" },
    cheiro = { "de naphtaline", "d'eau de lavande", "de châle rangé", "de tiroir de commode", "de pommade contre les rhumatismes" },
    comparacao = { "un rocking-chair qui grince", "un album de photos", "une histoire racontée pour la cinquième fois", "des lunettes au bout du nez", "une horloge comtoise" },
    exclamacao = { "De mon temps…", "Aïe, mon dos !", "Parle plus fort !", "C'était le bon temps !" },
    lugar = { "dans un rocking-chair", "sur la véranda", "en maison de retraite", "au coin du feu", "dans un salon qu'on n'ouvre plus" },
    coisa = { "une canne", "une paire de lunettes", "un album de photos", "un châle tricoté", "un dentier dans un verre" },
}
D.duplos = {
    gosto = { "de poudre de riz", "de colle à fausse moustache", "d'eau de miroir", "de cire de masque", "de papier de lettre contrefaite" },
    cheiro = { "de poudre de riz", "de perruque rangée", "de fard de déguisement", "de loge d'acteur", "de parfum emprunté" },
    comparacao = { "un miroir qui cligne des yeux le premier", "deux portraits identiques", "une signature contrefaite", "un jumeau dont personne ne savait rien", "un déguisement trop parfait" },
    exclamacao = { "Lequel est le vrai ?", "C'est moi ! Ou pas.", "Bas les masques !", "Quelle ressemblance !" },
    lugar = { "derrière un miroir", "dans une loge", "à un bal masqué", "dans une pièce aux deux portraits", "de l'autre côté de la vitre" },
    coisa = { "un masque", "une fausse moustache", "une perruque", "un miroir fêlé", "un double portrait" },
}
D.viagem_tempo = {
    gosto = { "de poussière de demain", "de rouille d'engrenage", "d'air de l'an prochain", "de métal de montre", "d'électricité" },
    cheiro = { "d'huile d'horlogerie", "d'ozone", "de papier de calendrier", "de poussière de siècle", "de métal chaud" },
    comparacao = { "une pendule qui recule", "un calendrier sans année", "une lettre arrivée avant d'être écrite", "une aiguille qui tremble", "un anachronisme dans la page" },
    exclamacao = { "On est en quelle année ?", "J'arrive trop tôt !", "Demi-tour !", "L'avenir, ce n'est pas ça !" },
    lugar = { "dans une machine à remonter le temps", "dans le mauvais siècle", "en l'an trois mille", "dans une tour d'horloge", "entre hier et demain" },
    coisa = { "une montre de gousset", "un calendrier arraché", "un levier", "un chronomètre", "un journal de demain" },
}
D.sobrenatural = {
    gosto = { "d'encens de séance", "de bougie noire", "de feuilles de thé", "de cire fondue", "d'air immobile" },
    cheiro = { "d'encens", "de bougie brûlée", "de vieux jeu de cartes", "de velours de rideau", "de gros sel sur le seuil" },
    comparacao = { "une table qui bouge toute seule", "une boule de cristal embuée", "un pendule qui tourne", "une carte tirée à l'envers", "un frisson qui prévient avant" },
    exclamacao = { "Il y a quelqu'un ici !", "Les esprits ont répondu !", "Ne te retourne pas !", "Je l'ai senti !" },
    lugar = { "à une séance dans la pénombre", "sous la tente d'une voyante", "autour d'un guéridon", "dans le cabinet d'un occultiste", "au milieu d'un cercle de sel" },
    coisa = { "une boule de cristal", "un jeu de cartes", "un pendule", "une bougie noire", "une amulette" },
}
D.classes = {
    gosto = { "de pain de la veille", "de caviar", "de soupe populaire", "de champagne", "d'épluchure de pomme de terre" },
    cheiro = { "de soupe de taudis", "de parfum de luxe", "de fumée de cheminée", "de cuir de calèche", "de vêtements de seconde main" },
    comparacao = { "un mendiant à la porte du banquet", "un lustre en cristal", "une poche trouée", "une pièce partagée en trois", "un hôtel particulier vu du caniveau" },
    exclamacao = { "La charité, s'il vous plaît !", "Quel luxe !", "Il ne reste rien !", "Majordome !" },
    lugar = { "dans un taudis", "dans un hôtel particulier", "dans la file de la soupe populaire", "dans une calèche", "dans l'escalier de service" },
    coisa = { "un chapeau tendu", "un lustre", "une pièce trouée", "une carte de visite dorée", "une chaussure rapiécée" },
}
D.heranca = {
    gosto = { "de bouillie d'orphelinat", "de cachet de testament", "de pain partagé", "de papier de notaire", "de bonbon mis de côté" },
    cheiro = { "de papier de notaire", "de dortoir d'orphelinat", "de vieille valise", "d'encre de signature", "de portrait gardé" },
    comparacao = { "un testament lu à voix haute", "un panier laissé sur le seuil", "un portrait de parents que personne n'a connus", "une lettre scellée jusqu'à la majorité", "un nom écrit au crayon sur une valise" },
    exclamacao = { "Qui hérite ?", "Ouvrez le testament !", "Je n'ai personne !", "Un oncle d'Amérique !" },
    lugar = { "dans un orphelinat", "chez le notaire", "sur le parvis d'une église", "dans le grenier d'un parent", "dans la pièce où l'on lit le testament" },
    coisa = { "un testament", "un médaillon avec un portrait", "une valise marquée d'un nom", "une lettre cachetée", "une clé héritée" },
}
D.matrimonio = {
    gosto = { "de gâteau de mariage de la veille", "de thé froid du petit-déjeuner", "de chocolat d'anniversaire oublié", "de vin de noces", "de pain grillé brûlé" },
    cheiro = { "de fleur d'oranger fanée", "de parfum qui n'est pas celui de la maison", "de draps changés", "de voile rangé", "de dîner qui refroidit" },
    comparacao = { "une alliance qu'on retire", "un lit en deux moitiés", "un silence au dîner", "une lettre cachée dans la poche d'un manteau", "une photo de mariage de travers" },
    exclamacao = { "Oui !", "C'est à qui, cette lettre ?", "Jusqu'à ce que la mort…", "Noces d'argent !" },
    lugar = { "devant l'autel", "dans une salle à manger silencieuse", "dans la chambre d'amis", "à la mairie", "en lune de miel" },
    coisa = { "une alliance", "un voile", "un album de mariage", "une lettre cachée", "une pièce montée" },
}
D.ruinas = {
    gosto = { "de poussière de tombeau", "de sable du désert", "de pierre ancienne", "de papyrus", "de résine de momie" },
    cheiro = { "de tombeau scellé", "de papyrus", "de pierre chaude", "d'air de pyramide", "de musée sans fenêtres" },
    comparacao = { "une inscription que personne ne sait lire", "une momie debout au musée", "une colonne effondrée", "une cité sous le sable", "une porte scellée depuis trois mille ans" },
    exclamacao = { "Une inscription !", "Ne touchez pas au sarcophage !", "On l'a trouvé !", "Quelle malédiction !" },
    lugar = { "dans une pyramide", "dans un tombeau", "dans un temple en ruine", "sur un chantier de fouilles", "dans un musée fermé pour la nuit" },
    coisa = { "un papyrus", "un scarabée", "un sarcophage", "une truelle d'archéologue", "une statuette brisée" },
}
D.exilio = {
    gosto = { "de pain d'un autre pays", "de café de paquebot", "de plat de chez soi dont on se souvient", "d'eau de port", "de sel de larmes" },
    cheiro = { "de valise en carton", "de cale de bateau d'émigrants", "de tampon de passeport", "de vêtements d'un autre climat", "de terre lointaine" },
    comparacao = { "une valise ficelée", "une lettre qui met deux mois", "un nom mal écrit à la douane", "une fenêtre sur la mauvaise mer", "une chanson du pays que personne ici ne connaît" },
    exclamacao = { "Plus jamais !", "Le pays me manque !", "Vos papiers, s'il vous plaît !", "Un jour, je rentrerai !" },
    lugar = { "dans un port", "en troisième classe", "dans une pension pour immigrés", "à la douane", "de l'autre côté de l'océan" },
    coisa = { "un passeport", "une valise en carton", "une lettre du pays", "une photo froissée", "une poignée de terre dans un mouchoir" },
}

return D
