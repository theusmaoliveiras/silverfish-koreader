--[[--
Vocabulaire de chaque thème du Chat des Cendres (français). Même format et même ordre que
gato_banco/dominios_pt.lua, avec la convention française de traca_banco/dominios_fr.lua :
  gosto       après "un goût" (inclut "de"/"d'") :  "de cendre froide"
  cheiro      après "une odeur" (inclut "de"/"d'") : "d'encens"
  comparacao  après "comme" :                       "une vague qui se brise"
  exclamacao  phrase entière :                      "Terre en vue !"
  lugar       avec sa préposition :                 "sur le pont"
  coisa       avec son article :                    "une ancre"
Dans le thème politique, aucun mot de politique (VOICE-CAT.md, section 4).
_causa : la mauvaise humeur avec un vrai motif tiré du livre, par stade (filhote, adulto, velho) ;
{evento} vient avec "ce"/"cette", donc jamais après une préposition. Le chat est au masculin.
]]

local D = {}

D.morte = {
    gosto = { "de cendre froide", "de bougie éteinte", "de terre mouillée", "de thé de veillée funèbre", "de papier brûlé" },
    cheiro = { "de bougie consumée", "de chrysanthème", "de terre retournée", "de vieille fumée", "de fleurs d'enterrement" },
    comparacao = { "une cloche au loin", "une bougie en fin de vie", "une lettre que personne n'ouvrira", "une horloge arrêtée", "un nom rayé" },
    exclamacao = { "Qu'il repose en paix !", "Allume une bougie !", "Silence, par respect !", "Garde le nom !" },
    lugar = { "dans un cimetière", "derrière une pierre tombale", "dans une chapelle vide", "à une veillée funèbre", "dans une crypte" },
    coisa = { "une couronne de fleurs", "un voile noir", "une pierre tombale sans nom", "un portrait au ruban noir", "une bougie éteinte" },
}
D.amor = {
    gosto = { "de lettre parfumée", "de miel", "de chocolat", "de fraise", "de thé sucré" },
    cheiro = { "de rose", "de lettre parfumée", "de lavande", "de fleur d'oranger", "de papier de soie" },
    comparacao = { "un billet plié", "une promesse tenue", "un cœur dessiné dans la marge", "une valse", "une lettre cachée dans le foulard" },
    exclamacao = { "Ah, l'amour !", "Que c'est romantique !", "Garde cette lettre !", "Chose promise, chose due !" },
    lugar = { "à un bal", "sous une fenêtre", "dans une roseraie", "sur un balcon", "sur un banc public" },
    coisa = { "une lettre d'amour", "une bague", "une rose séchée", "un mouchoir brodé", "un portrait dans un médaillon" },
}
D.guerra = {
    gosto = { "de poudre", "de rouille", "de fumée", "de boue", "de pain dur" },
    cheiro = { "de poudre", "de fumée", "de cuir de botte", "de boue", "de métal chaud" },
    comparacao = { "un tambour de marche", "une carte déchirée", "un canon au loin", "une tranchée détrempée", "un drapeau tombé" },
    exclamacao = { "À terre !", "Tout le monde à la cave !", "Silence dans la tranchée !", "Feu !" },
    lugar = { "dans une tranchée", "sur le champ de bataille", "derrière une barricade", "dans une caserne", "en première ligne" },
    coisa = { "une médaille", "un casque cabossé", "un drapeau déchiré", "une carte de bataille", "une lettre du front" },
}
D.mar = {
    gosto = { "de sel", "d'embruns", "de poisson séché", "d'algue", "d'eau de coco" },
    cheiro = { "d'air marin", "de corde mouillée", "de goudron", "de poisson", "de bois de navire" },
    comparacao = { "une vague qui se brise", "un phare qui clignote", "un navire à la dérive", "une bouteille à la mer", "une ancre au fond de l'eau" },
    exclamacao = { "Terre en vue !", "Tiens le mât !", "Amenez la voile !", "Bon vent !" },
    lugar = { "sur le pont", "dans la cale du navire", "dans un phare", "sur un quai", "au fond de la mer" },
    coisa = { "une ancre", "une carte au trésor", "une bouteille à la mer", "une boussole", "un filet de pêche" },
}
D.fe = {
    gosto = { "d'hostie", "de vin de messe", "de pain bénit", "d'eau bénite", "de cire de cierge" },
    cheiro = { "d'encens", "de cire de cierge", "de pierre froide d'église", "de parchemin", "de fleurs d'autel" },
    comparacao = { "une cloche d'église", "une prière murmurée", "un vitrail illuminé", "un chapelet entre les doigts", "un cierge sur un autel" },
    exclamacao = { "Dieu me garde !", "Amen !", "Que les livres nous gardent !", "Grâce au ciel !" },
    lugar = { "dans une chapelle", "dans un monastère", "derrière l'autel", "dans une bibliothèque de couvent", "dans un cloître" },
    coisa = { "un chapelet", "un livre de psaumes", "un vitrail", "un cierge votif", "un vieux parchemin" },
}
D.dinheiro = {
    gosto = { "de vieille pièce", "de billet de banque", "d'or", "de cuivre", "d'encre de reçu" },
    cheiro = { "de vieille pièce", "de coffre fermé", "de cuir de portefeuille", "d'encre de banque", "de papier neuf" },
    comparacao = { "un coffre verrouillé", "une pièce qui roule", "un reçu froissé", "un héritage disputé", "un livre de comptes" },
    exclamacao = { "Quelle fortune !", "Suis l'argent !", "Tout ça pour quelques pièces !", "Qui paie l'addition ?" },
    lugar = { "dans une banque", "derrière un coffre", "dans un bureau de comptable", "chez un prêteur sur gages", "à une vente aux enchères" },
    coisa = { "une pièce d'or", "un coffre-fort", "un testament", "un livre de comptes", "un reçu" },
}
D.loucura = {
    gosto = { "de remède amer", "de tisane de camomille", "de craie", "de peinture fraîche", "de rien" },
    cheiro = { "d'éther", "de chambre fermée", "de vieux papier peint", "de médicament", "de bougie à l'aube" },
    comparacao = { "une horloge qui tourne à l'envers", "une porte qui s'ouvre toute seule", "un miroir fêlé", "un écho dans le couloir", "un escalier sans fin" },
    exclamacao = { "Quel délire !", "Revérifie la porte !", "Du calme, du calme !", "Personne n'entend ça ?" },
    lugar = { "dans un grenier verrouillé", "dans un couloir sans fin", "dans une chambre au papier peint jaune", "dans un labyrinthe", "derrière le miroir" },
    coisa = { "un miroir fêlé", "une lettre qui n'a aucun sens", "une clé qui n'ouvre rien", "une horloge sans aiguilles", "un cahier griffonné" },
}
D.tempo = {
    gosto = { "de poussière", "de thé froid", "de papier jauni", "de pain d'hier", "d'encre délavée" },
    cheiro = { "de papier jauni", "de poussière", "d'horloge à remontoir", "de vieille malle", "de grenier" },
    comparacao = { "une horloge à balancier", "un sablier qu'on retourne", "une photo délavée", "une feuille qui tombe", "un calendrier déchiré" },
    exclamacao = { "Comme le temps passe !", "Il est déjà tard !", "Encore un an !", "Tu te souviens ?" },
    lugar = { "dans un grenier", "à l'intérieur d'une horloge", "dans une vieille malle", "dans une gare vide", "dans une maison abandonnée" },
    coisa = { "un sablier", "une montre à gousset", "un vieux calendrier", "une photo ancienne", "une lettre datée" },
}
D.cidade = {
    gosto = { "de suie", "de café du coin", "de pain de boulangerie", "de pluie sur le trottoir", "de fumée de tramway" },
    cheiro = { "de suie", "de café", "de pluie sur l'asphalte", "de bouquiniste", "de pain chaud" },
    comparacao = { "un tramway qui passe", "une fenêtre allumée", "un coin de rue sans nom", "une ruelle sombre", "une foule pressée" },
    exclamacao = { "Attention au tramway !", "Quel vacarme !", "Prudence au coin de la rue !", "Prends le raccourci !" },
    lugar = { "dans une ruelle", "au coin d'une rue", "chez un bouquiniste", "sous un pont", "sur un toit" },
    coisa = { "un ticket de tramway", "un réverbère", "une clé de pension", "un plan de la ville", "un journal d'hier" },
}
D.natureza = {
    gosto = { "de feuille", "de rosée", "de terre", "de mousse", "de pluie" },
    cheiro = { "de terre mouillée", "de pin", "de mousse", "de pluie", "d'herbe coupée" },
    comparacao = { "une rivière qui court", "un vieil arbre", "du vent dans les broussailles", "une feuille qui tombe", "un orage qui arrive" },
    exclamacao = { "Quel ciel !", "Voilà la pluie !", "Écoute le vent !", "Attention aux racines !" },
    lugar = { "au milieu des bois", "sous un arbre", "au bord d'une rivière", "dans une clairière", "dans un terrier" },
    coisa = { "une feuille sèche", "un galet lisse", "une brindille", "un nid vide", "une plume" },
}
D.comida = {
    gosto = { "de pain chaud", "de soupe", "de fromage", "de gâteau de grand-mère", "de thé au miel" },
    cheiro = { "de pain chaud", "de soupe qui mijote", "de cannelle", "de café frais", "de gâteau tout juste sorti du four" },
    comparacao = { "une marmite sur le feu", "une table mise", "une part de gâteau", "un banquet", "une tasse fumante" },
    exclamacao = { "Quel festin !", "Sers-toi !", "Passe le pain !", "Ça sent le repas !" },
    lugar = { "dans une cuisine", "dans un garde-manger", "dans une boulangerie", "sous la table", "dans une auberge" },
    coisa = { "une cuillère en bois", "un pain", "une marmite", "un pot de miel", "une nappe à carreaux" },
}
D.familia = {
    gosto = { "de déjeuner du dimanche", "de gâteau d'anniversaire", "de soupe de grand-mère", "de goûter", "de confiserie maison" },
    cheiro = { "de maison de grand-mère", "de malle de famille", "de vieil album", "de draps propres", "de déjeuner du dimanche" },
    comparacao = { "un album photo", "un arbre généalogique", "un testament lu à voix haute", "une table pleine", "un secret de famille" },
    exclamacao = { "Ah, la famille !", "Tout le monde à table !", "Ça reste entre nous !", "Quel héritage !" },
    lugar = { "dans une maison de famille", "dans la salle à manger", "dans une grande demeure", "dans la chambre du fond", "dans un portrait au mur" },
    coisa = { "un album photo", "une bague de famille", "un testament", "un vieux portrait", "un arbre généalogique" },
}
D.infancia = {
    gosto = { "de bonbon", "de lait tiède", "de biscuit", "de sucette", "de pomme" },
    cheiro = { "de crayon de cire", "de crayon taillé", "de bonbon", "de talc", "de cahier neuf" },
    comparacao = { "une toupie qui tourne", "un ballon qui s'envole", "un cerf-volant dans le ciel", "une partie de cache-cache", "un dessin à la craie" },
    exclamacao = { "Trouvé !", "Touché !", "Encore !", "C'est pas du jeu !" },
    lugar = { "dans une cour", "dans une cabane dans l'arbre", "sous le lit", "dans une cachette d'enfant", "dans une salle de classe" },
    coisa = { "une toupie", "une bille", "un cahier de dessin", "un ours en peluche", "un cerf-volant" },
}
D.politica = {
    gosto = { "de cire à cacheter", "d'encre de parchemin", "de vin de banquet", "de poussière de trône", "de papier à en-tête" },
    cheiro = { "de cire à cacheter", "de salle fermée", "de vieux tapis", "de parchemin", "de bougie de palais" },
    comparacao = { "une couronne de travers", "un trône vide", "un sceau brisé", "un long discours", "un escalier de palais" },
    exclamacao = { "Vive la couronne !", "Silence dans la salle !", "Quel discours !", "Place, place !" },
    lugar = { "dans un palais", "dans une salle du trône", "dans une tour", "sur une place bondée", "dans un couloir de palais" },
    coisa = { "une couronne", "un sceau de cire", "un sceptre", "un parchemin scellé", "un étendard" },
}
D.ciencia = {
    gosto = { "d'alcool", "de craie", "de fer", "de poussière de laboratoire", "d'encre de stylo" },
    cheiro = { "d'alcool", "de fumée d'expérience", "d'ozone", "de papier brûlé", "de métal" },
    comparacao = { "un tube à essai qui bout", "un engrenage qui tourne", "une étoile dans un télescope", "une formule au tableau", "une étincelle" },
    exclamacao = { "Eurêka !", "Ça a marché !", "Attention à l'étincelle !", "Note ça !" },
    lugar = { "dans un laboratoire", "dans un observatoire", "dans un atelier", "derrière une machine", "dans une salle de classe" },
    coisa = { "un tube à essai", "une loupe", "un engrenage", "un télescope", "un cahier de formules" },
}
D.solidao = {
    gosto = { "de thé froid", "de pain pour un seul", "de silence", "de café réchauffé", "de rien" },
    cheiro = { "de chambre vide", "de thé froid", "de poussière", "de fenêtre fermée", "de maison sans personne" },
    comparacao = { "un phare sans navire", "une chaise vide", "une lettre sans réponse", "un écho", "une bougie seule" },
    exclamacao = { "Il y a quelqu'un ?", "Quel silence !", "Reste un peu !", "Personne ?" },
    lugar = { "dans une chambre vide", "dans une maison sans personne", "sur une île", "dans un phare", "sur un banc de gare" },
    coisa = { "une chaise vide", "une lettre sans réponse", "une tasse toute seule", "une clé sans porte", "un portrait retourné" },
}
D.arte = {
    gosto = { "de peinture à l'huile", "de fusain", "de vernis", "d'aquarelle", "de papier à dessin" },
    cheiro = { "de peinture fraîche", "de térébenthine", "de fusain", "de papier à dessin", "de vernis" },
    comparacao = { "un tableau inachevé", "un vers appris par cœur", "une partition", "une statue", "un poème dans la marge" },
    exclamacao = { "Quelle œuvre !", "Bravo !", "Garde ce vers !", "Quelle beauté !" },
    lugar = { "dans un atelier", "dans un musée", "dans un théâtre", "dans une salle de concert", "derrière une toile" },
    coisa = { "un pinceau", "une partition", "un poème", "une toile vierge", "un carnet de croquis" },
}
D.animais = {
    gosto = { "de lait", "de poisson", "d'herbe", "de croquettes", "de fromage" },
    cheiro = { "de poil mouillé", "d'écurie", "de terrier", "de foin", "de poisson" },
    comparacao = { "un loup dans la neige", "un cheval au galop", "un corbeau à la fenêtre", "un chat sur le toit", "une chouette qui monte la garde" },
    exclamacao = { "Miaou !", "Regarde, une bête !", "Psst, la bestiole !", "Maligne, la bête !" },
    lugar = { "dans un terrier", "dans une écurie", "dans un nid", "sur un toit", "dans une grange" },
    coisa = { "une plume", "un collier", "une empreinte de patte", "un nid", "un grelot de chat" },
}
D.noite = {
    gosto = { "de rosée", "de thé de minuit", "d'obscurité", "de lait tiède", "de café froid" },
    cheiro = { "de bougie", "de rosée", "de jasmin de nuit", "de lampe à huile", "de nuit profonde" },
    comparacao = { "une pleine lune", "une lampe allumée", "une chouette qui monte la garde", "une fenêtre allumée dans le noir", "une cloche à minuit" },
    exclamacao = { "Psst !", "Éteins la lumière !", "Minuit !", "Qui est là ?" },
    lugar = { "sous la lune", "sur un toit la nuit", "dans une rue sombre", "dans une cave", "près d'un réverbère" },
    coisa = { "une lampe à huile", "une bougie", "une lanterne", "une chouette de pierre", "une horloge qui sonne minuit" },
}
D.viagem = {
    gosto = { "de poussière de route", "de pain de voyage", "de café de gare", "de fruit cueilli au bord de la route", "d'eau de gourde" },
    cheiro = { "de poussière de route", "de fumée de train", "de valise en cuir", "de gare", "de vieille carte" },
    comparacao = { "un train qui part", "une route sans fin", "une carte pliée", "une valise fermée", "un sifflet au loin" },
    exclamacao = { "On part !", "En voiture !", "Suis la carte !", "Voilà la gare !" },
    lugar = { "dans un train", "dans une gare", "dans une auberge", "au bord de la route", "dans une calèche" },
    coisa = { "une valise", "une carte", "un billet de train", "une boussole", "une gourde" },
}
D.vinganca = {
    gosto = { "de poison", "de fer", "de fiel", "de vin amer", "de cendre" },
    cheiro = { "de poison", "de poudre", "de fumée", "de lame", "de lettre brûlée" },
    comparacao = { "une braise cachée", "une lame qu'on garde", "une vieille dette", "une lettre brûlée", "une mauvaise promesse" },
    exclamacao = { "Ça ne va pas se passer comme ça !", "Je n'oublie pas !", "Attention !", "Cette fois, ça y est !" },
    lugar = { "en plein duel", "derrière un rideau", "dans un couloir sombre", "à un bal masqué", "dans une cellule" },
    coisa = { "un gant jeté", "une dague", "un flacon de poison", "un masque", "une lettre anonyme" },
}
D.liberdade = {
    gosto = { "de grand air", "de vent", "de pain partagé", "d'eau de source", "de pluie" },
    cheiro = { "de vent", "de prairie", "de grand large", "de porte ouverte", "de matin" },
    comparacao = { "une cage ouverte", "un oiseau qui s'envole", "une porte déverrouillée", "une chaîne brisée", "une fenêtre grande ouverte" },
    exclamacao = { "Cours !", "Ouvre la porte !", "Maintenant !", "Libre !" },
    lugar = { "à ciel ouvert", "en rase campagne", "hors de la cage", "en haut d'une colline", "dehors" },
    coisa = { "une clé", "une chaîne brisée", "une cage vide", "une porte ouverte", "une aile" },
}
D.saber = {
    gosto = { "de vieux papier", "d'encre", "de colle de reliure", "de poussière de bibliothèque", "de parchemin" },
    cheiro = { "de vieux papier", "de bibliothèque", "d'encre", "de reliure en cuir", "de poussière d'étagère" },
    comparacao = { "une encyclopédie ouverte", "un index bien fait", "une longue note de bas de page", "une bibliothèque entière", "un dictionnaire usé" },
    exclamacao = { "Vérifie l'index !", "Quelle note de bas de page !", "Noté !", "Ça, je sais !" },
    lugar = { "dans une bibliothèque", "dans des archives", "sur une haute étagère", "chez un bouquiniste", "dans une salle de lecture" },
    coisa = { "un dictionnaire", "un index", "un erratum", "une édition originale", "une encyclopédie" },
}
D.medo = {
    gosto = { "de fumée", "de poussière de cave", "de rouille", "de bougie éteinte", "de frayeur" },
    cheiro = { "de fumée", "de cave fermée", "de moisi", "de cire fondue", "de brûlé" },
    comparacao = { "un pas dans le noir", "une porte qui grince", "une ombre sur le mur", "un murmure dans le couloir", "une bougie qui s'éteint" },
    exclamacao = { "Psst ! Reste près de moi !", "Qui est là ?", "Vérifie la porte !", "Cours !" },
    lugar = { "dans une cave obscure", "derrière le mur", "dans un couloir sans lumière", "sous l'escalier", "dans un grenier" },
    coisa = { "une bougie éteinte", "une clé rouillée", "un portrait qui vous regarde", "une porte verrouillée", "une toile d'araignée" },
}

-- Cause inventée : la mauvaise humeur gagne un vrai motif (l'événement marquant d'un chapitre récent).
D._causa = {
    eventos = {
        morte = "cette mort", casamento = "ce mariage", viagem = "ce voyage", carta = "cette lettre",
        tempestade = "cette tempête", doenca = "cette fièvre", festa = "cette fête", briga = "cette dispute",
        fuga = "cette fuite", crime = "ce crime",
    },
    filhote = {
        "Je me suis réveillé les oreilles basses. Ça doit être {evento} dans « {livro} ».",
        "Envie de rien aujourd'hui. Je crois que c'est {evento} dans « {livro} ».",
        "Je ne sais pas pourquoi je suis comme ça. Ou plutôt si : {evento} dans « {livro} ».",
        "Impossible de me l'ôter de la tête : {evento} dans « {livro} ».",
    },
    adulto = {
        "Mauvaise humeur. Ça doit être {evento} dans « {livro} ». Je suis encore en train de l'archiver.",
        "Réveillé le poil hérissé. C'est {evento} dans « {livro} », j'en suis sûr.",
        "Si je te réponds sèchement aujourd'hui, la faute à {evento} dans « {livro} ».",
        "Ne me demande rien aujourd'hui. C'est encore {evento} dans « {livro} ».",
    },
    velho = {
        "Journée à remonter le foulard jusqu'au nez. C'est {evento} dans « {livro} ».",
        "À mon âge, {evento} dans « {livro} » pèse plus lourd.",
        "Je n'oublie pas {evento} dans « {livro} ». Grand-mère saurait quoi dire.",
        "La cave est froide aujourd'hui. C'est encore {evento} dans « {livro} ».",
    },
}

-- obsessions de niche, lot 1 (BRAIN-EXPANSION.md §28-§30, approuvé le 27/11/2026)
D.navios = {
    gosto = { "de goudron", "de biscuit de cale", "d'eau de tonneau", "de sel", "de vieux cordage" },
    cheiro = { "de goudron", "de cale de navire", "de toile mouillée", "d'embruns", "de caisse de fret" },
    comparacao = { "un mât qui grince la nuit", "un navire tous feux éteints", "une cale pleine de caisses", "une cloche de bord étouffée", "une ancre dans le noir" },
    exclamacao = { "Éteins la lanterne !", "Tout le monde à la cale !", "Vent arrière !", "Tiens bon la corde !" },
    lugar = { "dans la cale", "derrière les caisses", "dans le nid-de-pie", "sous le pont", "dans une cabine fermée à clé" },
    coisa = { "un journal de bord", "une longue-vue", "une caisse sans nom", "un nœud marin", "une rose des vents" },
}
D.piratas = {
    gosto = { "de rhum", "de poudre", "de vieille pièce", "de viande séchée", "de papier de carte" },
    cheiro = { "de poudre", "de coffre enterré", "de rhum", "de fumée de canon", "de vieille carte" },
    comparacao = { "un coffre enterré", "une carte marquée d'une croix", "un pavillon à tête de mort", "un contrebandier dans le noir", "un trésor caché dans le mur" },
    exclamacao = { "Cache la carte !", "Pas d'or. Des livres !", "Yo-ho-ho !", "Personne n'a rien vu !" },
    lugar = { "dans une grotte de contrebandiers", "sous un cocotier", "sur un navire sans pavillon", "au fond d'un coffre", "sur une île sans nom" },
    coisa = { "une carte au trésor", "un bandeau sur l'œil", "un doublon", "une boussole cassée", "un coffre à double fond" },
}
D.fronteira = {
    gosto = { "de café de feu de camp", "de poussière", "de bœuf séché", "d'eau de gourde", "de haricots" },
    cheiro = { "de cuir de selle", "de feu de camp éteint", "de poussière", "de poudre", "de cheval en sueur" },
    comparacao = { "une diligence en retard", "un étranger sur le seuil", "un avis de recherche", "un feu de camp que personne n'a éteint", "un coyote qui rôde" },
    exclamacao = { "Repère les sorties, étranger !", "Haut les mains !", "Hue, cocotte !", "On ne tire pas sur un livre !" },
    lugar = { "dans un saloon", "derrière le comptoir", "dans une diligence", "dans le corral", "dans une cabane de la prairie" },
    coisa = { "une étoile de shérif", "un avis de recherche", "une selle usée", "un éperon", "un chapeau à larges bords" },
}
D.trens = {
    gosto = { "de charbon", "de suie", "de café de gare", "de rouille", "de casse-croûte de voyage" },
    cheiro = { "de fumée de locomotive", "de charbon", "de wagon de marchandises", "de graisse", "de banquette en cuir" },
    comparacao = { "un train de nuit sans horaire", "un wagon de marchandises plombé", "un sifflet dans le tunnel", "un quai désert", "une valise échangée" },
    exclamacao = { "En voiture !", "Descends au prochain arrêt !", "Vérifie le wagon !", "Tchou-tchou !" },
    lugar = { "dans un wagon de marchandises", "sur le toit du train", "dans un tunnel", "dans une gare déserte", "sous une banquette" },
    coisa = { "un billet sans nom", "une valise à double fond", "une horloge de gare", "un sifflet", "un horaire déchiré" },
}
D.detetives = {
    gosto = { "d'encre de tampon", "de café froid", "de poudre de craie", "de papier d'archives", "de thé de planque" },
    cheiro = { "de brouillard", "de papier d'archives", "de manteau mouillé", "de poudre de craie", "de commissariat fermé" },
    comparacao = { "une empreinte dans la boue", "une porte fermée de l'intérieur", "un alibi qui prend l'eau", "une loupe dans la marge", "un nom rayé du registre" },
    exclamacao = { "Personne ne sort de cette pièce !", "Un indice !", "C'est un coup monté !", "Lis la note de bas de page !" },
    lugar = { "dans une salle d'archives", "dans une ruelle noyée de brouillard", "derrière un rideau", "sur une scène de crime", "dans une cave de commissariat" },
    coisa = { "une loupe", "un carnet de notes", "une empreinte digitale", "une clé sans propriétaire", "une fiche d'archives" },
}
D.coroas = {
    gosto = { "de pain de banquet", "de cire à cacheter", "de pierre froide", "de vin de calice", "de sanglier rôti" },
    cheiro = { "de torche", "de pierre froide", "de vieille tapisserie", "de cachot", "de bibliothèque de tour" },
    comparacao = { "un pont-levis qui se lève", "une tour à une seule fenêtre", "un cachot oublié", "une tapisserie qui cache une porte", "une armure vide qui monte la garde" },
    exclamacao = { "Levez le pont-levis !", "Aux créneaux !", "Il y a une porte derrière la tapisserie !", "Que le tournoi commence !" },
    lugar = { "dans une tour", "dans un cachot", "derrière une tapisserie", "sur les créneaux", "dans une bibliothèque de château" },
    coisa = { "un blason", "un sceau de cire", "une clé de château", "un calice", "une armure" },
}
D.caes = {
    gosto = { "de biscuit pour chien", "d'os rongé", "d'eau d'écuelle", "de poil", "de balle pleine de bave" },
    cheiro = { "de chien mouillé", "de collier", "d'os enterré", "d'arrière-cour", "de poils sur le tapis" },
    comparacao = { "un aboiement de l'autre côté du mur", "une queue qui ne sait pas garder un secret", "une truffe qui renifle la cave", "un chien de garde endormi", "une oreille dressée" },
    exclamacao = { "Ouaf. Quel manque de discrétion.", "Loin des livres !", "Assis ! Pas moi. Le chien.", "Ouste, le chien !" },
    lugar = { "dans la cour", "dans une niche", "de l'autre côté du mur", "sous la table", "dans un chenil" },
    coisa = { "un collier", "un os en caoutchouc", "une gamelle", "une laisse", "une balle mâchouillée" },
}
D.medicos = {
    gosto = { "de sirop", "de cachet amer", "d'éther", "d'iode", "de tisane de convalescence" },
    cheiro = { "d'éther", "d'iode", "d'alcool", "de drap bouilli", "de savon d'hôpital" },
    comparacao = { "une ordonnance illisible", "un thermomètre qui grimpe", "une garde de nuit", "un dossier médical archivé", "un stéthoscope glacé" },
    exclamacao = { "Respire à fond !", "Repos absolu !", "Lis toute la notice !", "Appelez le médecin !" },
    lugar = { "dans une infirmerie", "dans un cabinet médical", "sur un brancard", "dans une salle d'attente", "dans les archives d'un hôpital" },
    coisa = { "un stéthoscope", "une trousse de médecin", "une notice", "un thermomètre", "un dossier médical" },
}
D.fantasmas = {
    gosto = { "de cendre froide", "de poussière de grenier", "d'air froid", "de toile d'araignée", "de bougie éteinte" },
    cheiro = { "de bougie éteinte", "de grenier fermé", "de vieille fumée", "de naphtaline", "de moisi de vieux manoir" },
    comparacao = { "un murmure dans la cave", "une page qui se tourne toute seule", "une porte qui grince toute seule", "un portrait qui vous suit des yeux", "un chat que personne n'a vu entrer" },
    exclamacao = { "Qui est là ?", "Trois coups dans le mur !", "Ce n'est pas un fantôme. C'est un souvenir.", "J'en ai des frissons !" },
    lugar = { "dans un manoir abandonné", "au grenier", "dans un couloir sombre", "derrière un miroir", "dans un escalier qui grince" },
    coisa = { "un chandelier", "une chaîne rouillée", "un portrait ancien", "une boîte à musique", "un vieux drap" },
}
D.espaco = {
    gosto = { "de nourriture en tube", "d'air recyclé", "de métal froid", "de poussière de lune", "de poussière de météore" },
    cheiro = { "d'ozone", "de fil grillé", "de carburant de fusée", "d'air de capsule", "de poussière d'étoile" },
    comparacao = { "un signal venu de loin", "un vaisseau tous feux éteints", "une station oubliée en orbite", "une planète sans nom", "une étoile déjà éteinte" },
    exclamacao = { "Compte à rebours !", "Gravité zéro !", "Ici la Terre !", "Range la carte du ciel !" },
    lugar = { "dans une station spatiale", "sur la face cachée de la lune", "dans une capsule", "sur Mars", "dans la soute d'un vaisseau" },
    coisa = { "une carte du ciel", "un casque d'astronaute", "une radio à ondes courtes", "une soucoupe volante", "une boîte noire" },
}

-- obsessions de niche, lot 1 (BRAIN-EXPANSION.md §28-§30, approuvé le 27/11/2026)
D.clero = {
    gosto = { "de pain de couvent", "de papier de missel", "de cire de cierge", "de soupe de monastère", "d'encre de copiste" },
    cheiro = { "de cire de sacristie", "de parchemin", "de pierre de cloître", "de recueil de sermons", "de bibliothèque de monastère" },
    comparacao = { "un moine qui recopie à la bougie", "un sermon que personne n'a écouté", "une chaire vide", "une cloche au loin", "un missel annoté dans la marge" },
    exclamacao = { "Amen !", "Silence dans le cloître !", "Range le parchemin !", "Sonne la cloche !" },
    lugar = { "dans une bibliothèque de monastère", "dans un cloître", "dans une sacristie", "dans une cellule de moine", "derrière l'autel" },
    coisa = { "un missel", "un parchemin", "un chapelet", "une plume de copiste", "un recueil de sermons" },
}
D.revolucoes = {
    gosto = { "d'encre d'imprimerie", "de pain partagé", "de fumée de rue", "de papier de tract", "de café de l'aube" },
    cheiro = { "d'encre fraîche", "de papier de tract", "de fumée", "de cave bondée", "de bougie de réunion" },
    comparacao = { "une presse cachée dans la cave", "un tract plié dans le foulard", "une réunion à la bougie", "un mot de passe chuchoté", "une porte où l'on frappe trois coups" },
    exclamacao = { "Souffle la bougie !", "Le mot de passe ?", "Fais passer !", "Personne n'a rien vu !" },
    lugar = { "dans une imprimerie clandestine", "dans une cave de réunion", "derrière une étagère", "sur une barricade", "dans l'arrière-salle d'une taverne" },
    coisa = { "un tract", "une presse", "un caractère de plomb", "un mot de passe écrit au crayon", "une liasse de feuilles" },
}
D.escolas = {
    gosto = { "de craie", "de crayon mordillé", "de cantine", "de copie double", "d'encre de stylo" },
    cheiro = { "de craie", "de vieux cahier", "de bibliothèque d'école", "d'encaustique", "d'abécédaire usé" },
    comparacao = { "une leçon apprise par cœur", "un index recopié à la main", "une antisèche cachée dans le pupitre", "une note de bas de page que personne n'a lue", "un tableau noir mal effacé" },
    exclamacao = { "Présent !", "Apprends ça par cœur !", "Silence dans la classe !", "Lis d'abord l'index !" },
    lugar = { "dans une salle de classe", "dans une bibliothèque d'école", "au dernier rang", "dans un dortoir de pensionnat", "derrière le tableau noir" },
    coisa = { "un abécédaire", "un cahier", "une règle", "une brosse à tableau", "un dictionnaire scolaire" },
}
D.jardins = {
    gosto = { "de menthe", "de terre mouillée", "de rosée", "de pétale", "de fruit cueilli sur l'arbre" },
    cheiro = { "de terre arrosée", "de rose", "de jasmin", "de feuille de thé", "d'herbe coupée" },
    comparacao = { "un massif où dort une boîte enterrée", "un mur de jardin à la brique descellée", "un rosier qui garde la porte", "un arrosoir oublié", "une haie trop haute pour voir par-dessus" },
    exclamacao = { "Attention au massif !", "Personne ne creuse ici !", "Quelle floraison !", "Gare à l'abeille !" },
    lugar = { "derrière la haie", "dans une serre", "sous un rosier", "sur un banc de jardin", "dans un verger aux hauts murs" },
    coisa = { "un arrosoir", "un pot en terre cuite", "une pelle de jardinier", "une boîte enterrée", "une graine mise de côté" },
}
D.cavalos = {
    gosto = { "de foin", "d'avoine", "de morceau de sucre", "de pomme", "de poussière de route" },
    cheiro = { "d'écurie", "de cuir de harnais", "de foin", "de paille", "de cheval en sueur" },
    comparacao = { "un galop de nuit sans lanterne", "une charrette à double fond", "un hennissement dans le noir", "un fer qui sonne sur la pierre", "une sacoche pleine de papiers" },
    exclamacao = { "Hue !", "Ho !", "Au galop !", "Personne ne nous suit !" },
    lugar = { "dans une écurie", "sur la croupe d'un cheval", "dans une grange", "dans un box", "sur un chemin de terre" },
    coisa = { "un fer à cheval", "une sacoche de selle", "une rêne", "une selle", "une lanterne de charrette" },
}
D.gatos = {
    gosto = { "de poisson volé", "de lait tiède", "de poil", "de cendre froide", "de papier mâchonné" },
    cheiro = { "de poil", "de suie", "de coussin de cave", "de vieille pelote", "de poisson" },
    comparacao = { "un chat qui sort de la cave une page dans la gueule", "un ronronnement dans le noir", "une rangée de chats qui récitent", "une moustache qui connaît le chemin", "un seul œil qui brille" },
    exclamacao = { "Miaou !", "Psst, les chats !", "Chacun sa page !", "On ne fouille pas un chat !" },
    lugar = { "dans une cave bien chaude", "en haut de l'étagère", "derrière les briques", "à une fenêtre au soleil", "sur les genoux de quelqu'un" },
    coisa = { "une pelote", "un grelot sans battant", "une page cornée", "une soucoupe de lait", "un vieux foulard" },
}
D.ilhas = {
    gosto = { "d'eau de coco", "de poisson grillé", "d'eau de pluie", "de crabe", "de sel" },
    cheiro = { "de sable chaud", "de feu de plage", "d'algue", "de bois de radeau", "de cocotier" },
    comparacao = { "une bouteille à la mer", "une cachette que seule la marée connaît", "une tortue qui remonte la plage", "un feu allumé pour personne", "un navire qui ne s'arrête pas" },
    exclamacao = { "Une voile à l'horizon !", "Éteins le feu !", "Terre en vue !", "Cache le radeau !" },
    lugar = { "sur une île déserte", "dans une grotte de la plage", "sur un récif", "dans une cabane de naufragé", "en haut d'un cocotier" },
    coisa = { "une bouteille à la mer", "un radeau", "un journal de naufragé", "une longue-vue cassée", "une boîte à biscuits enterrée" },
}
D.expedicoes = {
    gosto = { "de neige fondue", "de biscuit dur", "de thé de gourde", "de conserve", "de sable" },
    cheiro = { "de toile de tente", "de glace", "de pétrole", "de chameau", "de vent sec" },
    comparacao = { "une carte pleine de blancs", "une caravane à l'horizon", "un journal d'expédition sans ses dernières pages", "un traîneau dans la neige", "un drapeau au sommet" },
    exclamacao = { "En avant !", "Note-le dans le journal !", "De l'eau en vue !", "Personne n'est allé plus loin !" },
    lugar = { "sous une tente sur la glace", "dans une oasis", "dans une caravane", "au camp de base", "au sommet d'un glacier" },
    coisa = { "un journal d'expédition", "une boussole", "une carte inachevée", "un traîneau", "une lampe à pétrole" },
}
D.robos = {
    gosto = { "d'huile de machine", "de rouille", "de métal froid", "de pile", "d'étincelle" },
    cheiro = { "d'huile", "de circuit grillé", "d'ozone", "d'engrenage chaud", "de poussière d'atelier" },
    comparacao = { "un automate qui a appris un livre entier par cœur", "un engrenage qui grince", "une lumière qui clignote dans la poitrine", "une voix de fer-blanc", "une mémoire qui ne s'efface pas" },
    exclamacao = { "Bip-boup !", "Erreur ! Erreur !", "Débranche-le !", "Retiens ça !" },
    lugar = { "dans un atelier", "dans un laboratoire", "sur une chaîne de montage", "dans une caisse de pièces détachées", "dans une cave d'usine" },
    coisa = { "un engrenage", "une clé de remontoir", "une carte perforée", "un circuit imprimé", "une vis desserrée" },
}
D.prisoes = {
    gosto = { "de pain sec", "de soupe claire", "d'eau de cruche", "de rouille de barreaux", "de moisi" },
    cheiro = { "de pierre humide", "de vieille paille", "de rouille", "de chandelle de cellule", "de papier caché dans le matelas" },
    comparacao = { "un livre caché dans le matelas", "des traits au mur qui comptent les jours", "une clé qui tourne dans la serrure", "un billet passé entre les barreaux", "un tunnel creusé à la cuillère" },
    exclamacao = { "Silence dans la cellule !", "Cache le livre !", "C'est l'heure de la ronde !", "Passe-le entre les barreaux !" },
    lugar = { "dans une cellule", "dans un cachot", "derrière les barreaux", "dans une cour de prison", "dans un tunnel d'évasion" },
    coisa = { "un trousseau de clés", "une timbale en fer-blanc", "un billet plié", "une chaîne", "une cuillère tordue" },
}
D.monstros = {
    gosto = { "de soufre", "de fumée", "d'os rongé", "de vase", "d'écaille" },
    cheiro = { "de soufre", "de tanière", "de vase de marais", "de fumée", "d'haleine de fauve" },
    comparacao = { "une ombre trop grande dans la cave", "un rugissement derrière le mur", "une griffe qui gratte à la porte", "un œil énorme dans le noir", "un monstre qui garde quelque chose, lui aussi" },
    exclamacao = { "Cours !", "Ne réveille pas la bête !", "C'est quoi, cette bête ?!", "Reste derrière moi !" },
    lugar = { "dans une tanière", "dans une caverne", "au fond de la cave", "derrière un faux mur", "sous le pont" },
    coisa = { "une écaille", "une dent énorme", "un œuf de dragon", "une griffe", "une empreinte géante" },
}

-- obsessions de niche, lot 1 (BRAIN-EXPANSION.md §28-§30, approuvé le 27/11/2026)
D.livros = {
    gosto = { "d'encre d'imprimerie", "de colle de dos", "de papier d'erratum", "de poussière d'index", "de page de titre" },
    cheiro = { "d'encre fraîche", "de papier rangé", "de bouquiniste", "de colle de reliure", "de tiroir à manuscrits" },
    comparacao = { "une note de bas de page qui sauve le livre", "un index appris par cœur", "l'achevé d'imprimer", "un erratum collé à la fin", "un manuscrit aux marges gribouillées" },
    exclamacao = { "Lis l'erratum !", "Garde l'index !", "Édition originale !", "Celui-là, je le sauve !" },
    lugar = { "dans une imprimerie", "chez un bouquiniste", "derrière une étagère", "dans un tiroir à brouillons", "dans la cave d'un éditeur" },
    coisa = { "un index", "un erratum", "une édition originale", "un caractère de plomb", "un manuscrit" },
}
D.musica = {
    gosto = { "de colophane", "de bonbon au miel", "de papier à musique", "de thé tiède", "de bois de piano" },
    cheiro = { "de colophane", "de vieille partition", "de feutre de piano", "de velours de théâtre", "de bougie de concert" },
    comparacao = { "une chanson qui garde un livre entier", "un piano qui joue à l'étage", "une partition cachée dans une autre", "un sifflement en guise de mot de passe", "une note qui revient" },
    exclamacao = { "Bis !", "Piano !", "Retiens l'air !", "Silence, ça commence !" },
    lugar = { "dans une loge", "derrière le piano", "dans la fosse d'orchestre", "dans une cave avec un violon", "dans un kiosque à musique" },
    coisa = { "une partition", "un diapason", "une boîte à musique", "un violon à qui il manque une corde", "un métronome" },
}
D.sonhos = {
    gosto = { "de lait tiède", "de nuage", "de cendre froide", "d'oreiller", "de brume" },
    cheiro = { "de drap propre", "de fumée de rêve", "de pluie à l'aube", "de laine chaude", "de nuit fraîche" },
    comparacao = { "un rêve de la cave d'autrefois", "une page qui change quand on la relit", "un escalier qui n'en finit pas", "un vieux chat qu'on ne voit qu'en rêve", "une porte qui en devient une autre" },
    exclamacao = { "Réveille-toi !", "Ce n'était qu'un rêve !", "Quel cauchemar !", "Encore cinq minutes !" },
    lugar = { "sous la couverture", "dans une cave qui n'existe plus", "dans un couloir sans fin", "entre le sommeil et la veille", "au fond du coussin" },
    coisa = { "un coussin", "une bougie éteinte", "un carnet de rêves", "une plume égarée", "une pelote" },
}
D.velhice = {
    gosto = { "de tisane d'anis", "de biscuit en boîte", "de lait tiède", "de bouillon de poule", "de pastille de menthe" },
    cheiro = { "de naphtaline", "de châle rangé", "de vieille fumée", "de tiroir de commode", "de pommade" },
    comparacao = { "une histoire racontée pour la dixième fois", "un fauteuil à bascule qui grince", "une moustache blanche", "une règle dont seuls les vieux se souviennent", "une horloge à balancier" },
    exclamacao = { "De mon temps…", "Aïe, mon dos !", "Parle plus fort !", "Je te l'ai déjà racontée ?" },
    lugar = { "dans un fauteuil à bascule", "au coin du feu", "dans un hospice", "sur une véranda", "dans le coin le plus chaud de la cave" },
    coisa = { "une canne", "une paire de lunettes", "un châle tricoté", "un album de photos", "un coussin usé" },
}
D.duplos = {
    gosto = { "de poudre de riz", "de colle à fausse moustache", "de cire de masque", "de papier de lettre falsifiée", "d'encre de faux tampon" },
    cheiro = { "de perruque rangée", "de coulisses", "de fard", "de parfum emprunté", "de miroir embué" },
    comparacao = { "un chat qui entre et un autre qui ressort", "deux portraits identiques", "une signature imitée", "un miroir qui cligne le premier", "un chat déguisé en chat quelconque" },
    exclamacao = { "C'est pas moi !", "Lequel est le vrai ?", "Bas les masques !", "Qui m'a vu entrer ?" },
    lugar = { "derrière un miroir", "dans une loge d'artiste", "à un bal masqué", "de l'autre côté de la vitre", "dans une pièce aux deux portraits" },
    coisa = { "un masque", "une fausse moustache", "un miroir fêlé", "un faux papier", "un foulard échangé" },
}
D.viagem_tempo = {
    gosto = { "de rouille d'engrenage", "de poussière de siècles", "de métal d'horloge", "de cendre d'une autre époque", "d'électricité" },
    cheiro = { "d'huile d'horloger", "d'ozone", "de papier de calendrier", "de poussière de siècles", "de métal chaud" },
    comparacao = { "une horloge qui recule", "un livre pas encore écrit", "un calendrier sans année", "une page d'un siècle qui n'est pas encore venu", "une aiguille qui tremble" },
    exclamacao = { "On est en quelle année ?", "Reviens avant l'incendie !", "J'arrive trop tard !", "Le futur, ce n'est pas ça !" },
    lugar = { "dans une tour d'horloge", "dans une machine à remonter le temps", "dans le mauvais siècle", "entre hier et demain", "dans une cave d'avant l'incendie" },
    coisa = { "une montre à gousset", "une page de calendrier arrachée", "un levier", "un chronomètre", "le journal de demain" },
}
D.sobrenatural = {
    gosto = { "de cire de bougie noire", "de tisane de feuilles", "d'encens", "d'air immobile", "de gros sel" },
    cheiro = { "d'encens", "de bougie consumée", "de vieux jeu de cartes", "de velours", "de gros sel sur le seuil" },
    comparacao = { "une table qui bouge parce que quelqu'un l'a poussée", "une boule de cristal embuée", "un pendule qui tourne", "une carte tirée à l'envers", "un frisson qui prévient avant" },
    exclamacao = { "C'est juste un courant d'air !", "Qui a frappé sur la table ?", "Je l'ai senti !", "Ne te retourne pas !" },
    lugar = { "à une séance dans la pénombre", "sous la tente d'une voyante", "autour d'un guéridon", "dans le cabinet d'un occultiste", "dans un cercle de sel" },
    coisa = { "une boule de cristal", "un jeu de cartes", "un pendule", "une bougie noire", "une amulette" },
}
D.classes = {
    gosto = { "de pain rassis", "de soupe populaire", "de champagne", "d'épluchure de pomme de terre", "de lait coupé d'eau" },
    cheiro = { "de soupe de taudis", "de parfum de luxe", "de fumée de cheminée", "de vêtement de seconde main", "de bibliothèque de manoir" },
    comparacao = { "une bibliothèque de manoir que personne ne lit", "un livre partagé entre trois voisins", "une poche trouée", "une aumône d'une page", "un manoir vu du caniveau" },
    exclamacao = { "La charité !", "Quel luxe inutile !", "Un livre n'a pas de maître !", "Il ne reste rien !" },
    lugar = { "dans un taudis", "dans un manoir", "dans l'escalier de service", "au mont-de-piété", "dans la mansarde d'une pension" },
    coisa = { "un chapeau tendu", "une pièce trouée", "un lustre", "une reconnaissance du mont-de-piété", "une chaussure rapiécée" },
}
D.heranca = {
    gosto = { "de bouillie d'orphelinat", "de cire de testament", "de pain partagé", "de papier de notaire", "de bonbon gardé pour plus tard" },
    cheiro = { "de papier de notaire", "de vieille valise", "de portrait rangé", "de dortoir d'orphelinat", "d'encre de signature" },
    comparacao = { "une page héritée d'un vieux chat", "un testament lu à voix haute", "un panier déposé sur le seuil", "un nom écrit au crayon sur la valise", "une lettre cachetée à n'ouvrir qu'à l'âge adulte" },
    exclamacao = { "Qui hérite ?", "Ouvrez le testament !", "Maintenant, c'est à toi !", "Je n'ai personne !" },
    lugar = { "dans un orphelinat", "chez le notaire", "dans le grenier de vagues cousins", "à la porte d'une église", "dans une cave où se retrouvent les chats" },
    coisa = { "un testament", "un médaillon", "une clé héritée", "une lettre cachetée", "un foulard de famille" },
}
D.matrimonio = {
    gosto = { "de gâteau de mariage de la veille", "de thé froid", "de vin de noces", "de tartine brûlée", "de chocolat oublié" },
    cheiro = { "de fleur d'oranger fanée", "de voile rangé", "de parfum qui n'est pas de la maison", "de dîner qui refroidit", "de lettre cachée" },
    comparacao = { "une lettre cachée dans la poche du manteau", "un silence au dîner", "une bague ôtée du doigt", "une photo de mariage de travers", "un tiroir fermé à clé dans la chambre" },
    exclamacao = { "Oui !", "À qui est cette lettre ?", "Noces d'argent !", "J'ai tout vu. Je ne dirai rien." },
    lugar = { "devant l'autel", "dans une salle à manger silencieuse", "dans une chambre d'amis", "à la mairie", "sous le lit conjugal" },
    coisa = { "une alliance", "un voile", "une lettre cachée", "un album de mariage", "un tiroir fermé à clé" },
}
D.ruinas = {
    gosto = { "de poussière de tombeau", "de sable", "de pierre antique", "de papyrus", "de résine" },
    cheiro = { "de tombeau scellé", "de papyrus", "de pierre chaude", "de musée sans fenêtres", "de bibliothèque ensevelie" },
    comparacao = { "une inscription que plus personne ne sait lire", "une bibliothèque sous le sable", "une colonne tombée", "une porte scellée depuis trois mille ans", "un chat de pierre qui garde l'entrée" },
    exclamacao = { "Une inscription !", "Ne touche pas au sarcophage !", "Quelqu'un s'en est souvenu !", "Quelle malédiction !" },
    lugar = { "dans une pyramide", "dans un tombeau", "dans un temple en ruine", "sur un chantier de fouilles", "dans une bibliothèque ensevelie" },
    coisa = { "un papyrus", "un scarabée", "un chat de pierre", "un sarcophage", "une tablette brisée" },
}
D.exilio = {
    gosto = { "de pain d'un autre pays", "de café de paquebot", "d'eau de port", "de cuisine du pays qu'on n'a pas oubliée", "de sel" },
    cheiro = { "de valise en carton", "de cale de navire", "de tampon de passeport", "de terre lointaine", "d'embruns" },
    comparacao = { "une valise avec un livre au fond", "une lettre qui met deux mois à arriver", "un nom mal écrit à la douane", "une chanson du pays que personne ne connaît ici", "une cale de navire pleine de gens et de livres" },
    exclamacao = { "Plus jamais !", "Cache le livre dans la valise !", "Vos papiers, s'il vous plaît !", "Un jour, je reviendrai !" },
    lugar = { "dans un port", "en troisième classe", "à la douane", "dans une pension d'immigrés", "de l'autre côté de l'océan" },
    coisa = { "un passeport", "une valise en carton", "une lettre du pays", "une photo froissée", "une poignée de terre dans un mouchoir" },
}

return D
