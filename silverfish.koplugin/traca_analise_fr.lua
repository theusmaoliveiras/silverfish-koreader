--[[--
Analyse des livres en français (la Mite) : les listes de mots que traca_memoria.lua utilise pour une
page détectée en français. Thèmes, événements, sujets et mots génériques ont leur index à part (les
faux amis « son », « grave », « pain » ne déclenchent rien en français) ; les listes de noms, de titres
et de verbes de parole s'ajoutent aux listes communes.
Tout en minuscules sauf les listes de noms propres (NAO_NOMES, TITULOS, REFERENCIAS, LIEUX…).
]]

local FR = {}

-- Mots-outils pour reconnaître la langue de la page : fréquents en français, absents (ou rares) en portugais, en
-- anglais et en espagnol. Pas « les » ni « bien » (espagnol : « les dijo », « muy bien »), ni « mais » (portugais),
-- ni « elle » (portugais ancien, voir COMPARTILHADAS), ni « plus » (anglais), ni « sur » (espagnol : « al sur »).
FR.FUNCIONAL = [[des une est qui pas dans avec il du au aux cette sont nous vous était avait fait
    leur tout même aussi très ces ses sans cela comme lui je ont été]]

-- Mots que le moteur compte pour le portugais et que le français emploie beaucoup : ils ne comptent pas pour le
-- portugais quand on décide si la page est en français (« elle » est dans la liste portugaise pour l'ancien « elle »).
FR.COMPARTILHADAS = [[que elle]]

-- Thèmes : mêmes clés que M.TEMAS.
FR.TEMAS = {
    morte = { "mort", "morte", "morts", "mortes", "mourir", "mourut", "meurt", "mourait", "tombeau",
              "enterrement", "cadavre", "deuil", "funérailles", "cercueil", "défunt", "défunte", "cimetière" },
    amor = { "amour", "amours", "aimer", "aimait", "aime", "aima", "baiser", "baisers", "passion", "cœur", "coeur",
             "amant", "amante", "amoureux", "amoureuse", "chérie", "chéri", "tendresse", "fiancée", "fiancé", "adorait" },
    guerra = { "guerre", "guerres", "bataille", "soldat", "soldats", "armée", "ennemi", "ennemis", "arme", "armes",
               "fusil", "sang", "guerrier", "guerriers", "combat", "régiment", "canon" },
    mar = { "mer", "navire", "vague", "vagues", "plage", "bateau", "marin", "marins", "océan", "port", "naufrage",
            "rivage", "voile", "capitaine", "flots", "équipage" },
    fe = { "dieu", "dieux", "âme", "foi", "église", "prière", "prier", "péché", "ciel", "enfer", "diable", "sacré",
           "sacrée", "seigneur", "prêtre", "chapelle", "ange" },
    dinheiro = { "argent", "riche", "riches", "pauvre", "pauvres", "dette", "dettes", "banque", "prix",
                 "héritage", "fortune", "francs", "dot", "richesse", "créancier", "salaire", "louis" },
    loucura = { "fou", "folle", "folie", "délire", "rêve", "rêves", "cauchemar", "fièvre", "hallucination", "démence",
                "insensé", "insensée" },
    tempo = { "temps", "horloge", "années", "ans", "mémoire", "souvenir", "souvenirs", "passé", "nostalgie",
              "vieux", "vieille", "pendule", "jadis", "autrefois" },
    cidade = { "ville", "rue", "rues", "place", "boulevard", "café", "foule", "coin", "trottoir", "quartier",
               "faubourg", "fiacre", "tramway" },
    natureza = { "arbre", "arbres", "forêt", "rivière", "fleuve", "pluie", "vent", "fleur", "fleurs", "champ",
                 "champs", "oiseau", "feuilles", "colline", "collines", "prairie", "bois" },
    comida = { "nourriture", "manger", "mangea", "mangeait", "pain", "vin", "dîner", "déjeuner", "souper", "banquet",
               "faim", "cuisine", "soupe", "viande", "fruit", "sucre", "repas" },
    familia = { "famille", "mère", "père", "frère", "sœur", "soeur", "fils", "fille", "filles", "grand-mère",
                "grand-père", "héritier", "parents", "mari", "épouse", "cousin", "cousine", "cousins",
                "maman", "papa", "oncle", "tante" },
    infancia = { "enfance", "enfant", "enfants", "garçon", "fillette", "jouer", "jouet", "jouets", "école",
                 "innocence", "bébé", "gamin", "gamine" },
    politica = { "roi", "reine", "empire", "gouvernement", "révolution", "peuple", "loi", "lois", "trône", "prince",
                 "ministre", "parti", "partis", "politique", "député", "république", "empereur" },
    ciencia = { "science", "sciences", "expérience", "laboratoire", "chimie", "machine", "invention", "électricité",
                "savant", "scientifique", "anatomie", "physique" },
    solidao = { "solitude", "seul", "seule", "isolé", "isolée", "silence", "abandon", "exil", "absence",
                "abandonné", "abandonnée", "solitaire" },
    arte = { "art", "peinture", "poème", "poésie", "artiste", "tableau", "théâtre", "chanson", "peintre",
             "musique", "sculpteur", "opéra" },
    animais = { "cheval", "chevaux", "chien", "chiens", "chat", "chats", "loup", "loups", "serpent", "baleine",
                "rat", "insecte", "oiseaux", "bête", "bêtes", "animal", "animaux" },
    noite = { "nuit", "nuits", "lune", "obscurité", "ténèbres", "étoiles", "minuit", "bougie", "chandelle",
              "lanterne", "crépuscule" },
    viagem = { "voyage", "voyages", "chemin", "train", "voyageur", "horizon", "bagages", "carte", "étranger",
               "partit", "marchait", "route" },
    vinganca = { "vengeance", "venger", "haine", "trahison", "trahit", "trahi", "rancune", "culpabilité",
                 "châtiment", "punition", "vengé" },
    liberdade = { "liberté", "libre", "libres", "prison", "prisonnier", "prisonnière", "esclave", "esclaves",
                  "esclavage", "chaînes", "captivité", "cachot" },
    saber = { "livre", "livres", "lire", "lecture", "bibliothèque", "savoir", "vérité", "connaissance",
              "philosophie", "étude", "études" },
    medo = { "peur", "terreur", "effroi", "épouvante", "monstre", "fantôme", "hanté", "hantée", "cri", "frisson",
             "spectre", "angoisse" },
    -- obsessions de niche : des mots que le thème large n'a pas (le pluriel ou le mot précis va à la niche)
    navios = { "mât", "mâts", "ancre", "ancres", "voilure", "gréement", "cordages", "proue", "poupe", "tribord", "bâbord", "matelot", "matelots", "gouvernail", "timonier", "appareiller", "appareilla", "hune", "beaupré", "écoutille", "frégate", "goélette", "amarres" },
    fronteira = { "ranch", "corral", "shérif", "cowboy", "cowboys", "bétail", "troupeau", "troupeaux", "lasso", "chariot", "chariots", "pampa", "pampas", "gaucho", "gauchos", "saloon", "bison", "bisons", "mustang", "mustangs", "éperons", "trappeur", "trappeurs", "pionniers" },
    trens = { "trains", "ferroviaire", "locomotive", "locomotives", "rails", "wagon", "wagons", "mécanicien", "aiguillage", "compartiment", "cheminot", "cheminots", "gare", "gares" },
    detetives = { "détective", "détectives", "inspecteur", "enquête", "enquêteur", "suspect", "suspects", "alibi", "indice", "indices", "interrogatoire", "filature", "policier", "policiers" },
    coroas = { "château", "châteaux", "armure", "armures", "trompettes", "courtisans", "tournoi", "étendard", "héraut", "duché", "donjon", "remparts", "chevalier", "chevaliers", "écuyer", "couronne", "couronnes" },
    caes = { "chiot", "chiots", "aboiement", "aboiements", "aboya", "aboyait", "aboyer", "chenil", "museau", "limier", "limiers", "lévrier", "lévriers", "épagneul", "caniche", "dogue", "molosse", "toutou" },
    piratas = { "pirate", "pirates", "boucanier", "boucaniers", "corsaire", "corsaires", "trésor", "trésors", "pillage", "butin", "doublons", "galion", "galions", "flibustier", "flibustiers", "abordage" },
    medicos = { "médecin", "médecins", "chirurgien", "chirurgiens", "chirurgie", "patients", "patiente", "hôpital", "hôpitaux", "infirmière", "infirmières", "clinique", "diagnostic", "stéthoscope", "dispensaire" },
    fantasmas = { "fantômes", "spectres", "apparition", "apparitions", "revenants", "spectral", "spectrale", "hanter", "hantait", "hantise", "ectoplasme" },
    espaco = { "planète", "planètes", "interstellaire", "galaxie", "galaxies", "orbite", "astronef", "extraterrestre", "extraterrestres", "astronaute", "astronautes", "astéroïde", "météore", "fusée", "fusées", "martien", "martiens", "cosmos", "cosmonaute" },
    clero = { "sermon", "sermons", "chaire", "prédicateur", "prêche", "prêcher", "vicaire", "curé", "curés", "paroisse", "paroissiens", "évêque", "évêques", "religieuse", "religieuses", "couvent", "couvents", "monastère", "moine", "moines", "soutane", "sacristie", "aumônier", "abbaye", "chanoine" },
    revolucoes = { "révolutions", "révolutionnaire", "révolutionnaires", "rebelle", "rebelles", "rébellion", "barricade", "barricades", "insurrection", "insurgés", "émeute", "émeutes", "soulèvement", "conspirateurs", "patriotes", "guillotine", "mutinerie", "jacobins" },
    escolas = { "collège", "lycée", "pensionnat", "internat", "élève", "élèves", "écolier", "écoliers", "leçon", "leçons", "récréation", "cahier", "cahiers", "examen", "examens", "latin", "grammaire", "instituteur", "institutrice", "pupitre", "dictée" },
    jardins = { "jardin", "jardins", "jardinier", "jardinière", "rosier", "rosiers", "roses", "lys", "tulipes", "haie", "haies", "arrosoir", "potager", "verger", "pelouse", "parterre", "parterres", "bêche" },
    cavalos = { "rênes", "jument", "juments", "cavalier", "cavaliers", "galop", "galopa", "galopait", "galoper", "étrier", "étriers", "crinière", "sabots", "écurie", "écuries", "trot", "trotter", "trottait", "bride", "poulain", "monture", "palefrenier", "hennit", "hennissement" },
    gatos = { "chaton", "chatons", "ronronner", "ronronnait", "ronronna", "ronronnement", "miaulement", "miaula", "miaulait", "miauler", "griffes", "pelote", "félin", "félins", "minou", "matou", "matous" },
    ilhas = { "île", "îles", "îlot", "naufragé", "naufragés", "récif", "récifs", "lagon", "radeau", "rames", "pirogue", "atoll", "insulaire", "insulaires" },
    expedicoes = { "expédition", "expéditions", "explorateur", "explorateurs", "glacier", "glaciers", "iceberg", "icebergs", "traîneau", "traîneaux", "igloo", "sommet", "désert", "déserts", "caravane", "oasis", "dunes", "chameau", "chameaux", "dromadaire", "boussole", "banquise" },
    robos = { "robot", "robots", "automate", "automates", "androïde", "androïdes", "engrenages", "circuit", "circuits", "cyborg" },
    prisoes = { "cellule", "cellules", "geôlier", "geôliers", "geôle", "bagne", "bagnard", "bagnards", "forçat", "forçats", "condamnés", "barreaux", "pénitencier", "détenu", "détenus", "sentinelle", "prisons", "prisonniers", "menottes" },
    monstros = { "monstres", "monstrueux", "monstrueuse", "dragon", "dragons", "ogre", "ogres", "abomination", "garou", "chimère", "hydre", "léviathan", "kraken" },
    livros = { "manuscrit", "manuscrits", "éditeur", "éditeurs", "imprimerie", "typographie", "romancier", "romanciers", "romancière", "poète", "poètes", "écrivain", "écrivains", "encrier", "feuilleton", "feuilletons", "préface", "librairie", "libraire", "libraires", "brouillon", "brouillons" },
    musica = { "orchestre", "mélodie", "musicien", "musiciens", "musicienne", "chanteur", "chanteuse", "piano", "pianiste", "violon", "violoncelle", "flûte", "symphonie", "concert", "partition", "sonate", "clavecin" },
    sonhos = { "rêver", "rêvait", "rêva", "rêvé", "songes", "rêverie", "rêveries", "somnambule", "cauchemars", "rêveur", "rêveuse" },
    velhice = { "vieillesse", "vieillard", "vieillards", "aïeule", "mémé", "pépé", "rhumatismes", "canne", "dentier", "retraité", "retraitée", "hospice", "rides", "ridé", "ridée", "châle", "sénile", "décrépit", "décrépitude" },
    duplos = { "sosie", "sosies", "jumeau", "jumeaux", "jumelle", "imposteur", "imposteurs", "déguisement", "déguisé", "déguisée", "identité", "ressemblance" },
    viagem_tempo = { "paradoxe", "anachronisme", "chronomètre", "futuriste", "millénaire", "millénaires", "dimension", "dimensions", "préhistorique", "préhistoriques", "dinosaure", "dinosaures" },
    sobrenatural = { "surnaturel", "surnaturelle", "occultisme", "occulte", "spiritisme", "spirite", "médium", "clairvoyance", "télépathie", "prémonition", "hypnose", "hypnotisme", "magnétisme", "magnétiseur" },
    classes = { "misère", "mendiant", "mendiants", "mendiante", "aumône", "aumônes", "taudis", "majordome", "luxe", "millionnaire", "millionnaires", "indigent", "indigents", "loyer", "logeuse", "domesticité", "laquais", "gueux", "bourgeoisie", "prolétariat", "prolétaires" },
    heranca = { "orphelin", "orpheline", "orphelins", "orphelinat", "testament", "hérita", "hériter", "héritière", "déshérité", "déshéritée", "legs", "notaire", "tuteur", "tutrice", "adoption", "bâtard", "bâtarde",  },
    matrimonio = { "adultère", "divorce", "veuve", "veuf", "veuvage", "fiançailles", "infidélité", "conjugal", "conjugale", "époux", "cocu" },
    ruinas = { "ruines", "ruine", "momie", "momies", "pharaon", "pharaons", "hiéroglyphe", "hiéroglyphes", "pyramide", "pyramides", "archéologue", "archéologie", "fouilles", "sarcophage", "inscriptions", "vestiges", "antiquités" },
    exilio = { "exilé", "exilée", "exilés", "exils", "bannissement", "banni", "bannie", "émigré", "émigrés", "émigrant", "émigrants", "émigra", "immigrant", "immigrants", "immigration", "réfugié", "réfugiés", "passeport", "paquebot", "patrie", "apatride", "proscrit", "proscrits" },
}

-- Mots trop courants pour faire un thème seuls (il faut un 2e mot du thème sur la page, ou 3+ fois).
FR.GENERICAS = [[temps ans années vieux vieille rue rues foule coin place enfant enfants garçon école nuit lune
    étoiles livre livres lire vérité étude pauvre riche banque prix or argent fortune mère père fils fille frère
    sœur soeur femme mari parents cœur coeur âme ciel dieu seigneur libre sang ennemi mort port plage bateau vague
    fleur fleurs vent rivière champ oiseau arbre dîner déjeuner cuisine vin pain repas roi reine prince peuple loi
    théâtre chanson tableau art rêve rêves fièvre silence seul seule chemin route carte cheval chien bête
    bois café voile jardin roses sommet désert luxe loyer identité dimension dimensions concert cellule cellules]]

-- Événements : mêmes clés que M.EVENTOS.
FR.EVENTOS = {
    morte = { "mourut", "mort", "morte", "enterrement", "enterrèrent", "cercueil", "deuil", "veillée", "funérailles",
              "cadavre", "décéda", "défunt", "enterré" },
    casamento = { "mariage", "mariés", "épousa", "épouser", "fiancée", "fiancé", "autel", "noces", "alliance" },
    viagem = { "partit", "départ", "voyage", "voyagea", "route", "diligence", "voiture", "arriva", "arrivée",
               "embarqua", "partirent", "partir" },
    carta = { "lettre", "lettres", "écrivit", "enveloppe", "billet", "courrier", "cachet" },
    tempestade = { "tempête", "tonnerre", "éclair", "éclairs", "orage", "bourrasque", "ouragan" },
    doenca = { "maladie", "malade", "fièvre", "médecin", "toux", "docteur", "chevet", "agonie" },
    festa = { "fête", "bal", "danse", "dansèrent", "banquet", "musique", "festin", "valse" },
    briga = { "dispute", "disputèrent", "querelle", "cria", "hurla", "insulte", "insulta", "colère" },
    fuga = { "fuit", "fuite", "enfuit", "échappa", "cacha", "poursuite", "fuir", "fuirent", "évasion" },
    crime = { "crime", "meurtre", "assassinat", "tua", "assassin", "vol", "police", "meurtrier", "commissaire" },
}

-- Sujets de chapitre (mêmes clés que traca_banco/assuntos.lua).
FR.ASSUNTOS = {
    pressagio = { "cartes", "tarot", "chance", "destin", "prophétie", "présage", "augure", "voyante",
                  "prédiction", "oracle" },
    antepassados = { "ancêtre", "aïeul", "bisaïeul", "lignée", "généalogie", "descendance", "héritage", "patronyme",
                     "blason", "arbre généalogique" },
    pai = { "père", "papa", "fils", "conseil", "héritier", "paternel", "bénédiction" },
}

-- Ambiance (repli quand il n'y a pas de lexique de sentiment français).
FR.CLIMA_MAIS = [[heureux heureuse joie rire rit sourit sourire beau belle doux douce espoir paix lumière gentil
    tendresse bonheur ravi ravie délicieux charmant gaieté]]
FR.CLIMA_MENOS = [[triste tristesse douleur peur pleura pleurs larmes sombre ombre haine colère souffrance
    désespoir froid angoisse horreur mélancolie malheureux malheureuse chagrin effroi deuil]]

FR.NEGACAO = [[ne pas jamais rien personne aucun aucune sans ni guère plus]]

FR.DETERMINANTES = [[le la les l un une des du au aux ce cet cette ces son sa ses mon ma mes ton ta tes notre
    nos votre vos leur leurs quelque chaque]]

FR.EU = [[je j me m moi mon ma mes]]

FR.PREP_LUGAR = [[en dans]]  -- pas « à » : « dit à Camille »

FR.VERBO_FALA = [[dit disait demanda répondit cria murmura écria reprit ajouta répliqua chuchota souffla
    fit déclara continua lança interrogea balbutia soupira grommela expliqua avoua insista]]

FR.VERBO_PESSOA = [[dit demanda répondit cria murmura regarda sourit rit pleura pensa sentit soupira revint
    sortit entra arriva partit mourut embrassa courut leva assit arrêta vit entendit rappela éveilla
    dormit trembla hésita insista continua prit saisit ouvrit ferma voulait savait aimait haïssait hocha
    fronça tourna marcha resta répondait regardait souriait pensait]]

FR.NAO_NOMES = [[Il Elle Ils Elles Je Tu Nous Vous On Le La Les Un Une Des Du Au Aux Mais Et Ou Donc Puis Alors
    Quand Comme Si Oui Non Ce Cet Cette Ces Mon Ma Mes Ton Ta Tes Son Sa Ses Notre Nos Votre Vos Leur Leurs
    Qui Que Quoi Où Pourquoi Comment Rien Tout Tous Toute Toutes Personne Chacun Aucun Jamais Toujours Encore
    Déjà Ici Là Voilà Voici Aujourd Hier Demain Maintenant Ensuite Enfin Pourtant Cependant Ainsi Peut Après
    Avant Depuis Pendant Pour Par Avec Sans Sous Sur Dans Chez Entre Vers Contre Seigneur Dieu Madame Monsieur
    Mademoiselle Messieurs Mesdames Chapitre Partie Livre Tome Rue Place Boulevard Avenue Quai Saint Sainte
    Roi Reine Prince Princesse Comte Comtesse Duc Duchesse Baron Baronne Marquis Marquise Vicomte Docteur
    Abbé Père Mère Sœur Frère Oncle Tante Maître Capitaine Colonel Général Lieutenant Sergent Commissaire
    Inspecteur Professeur Majesté Altesse Excellence Monseigneur Janvier Février Mars Avril Mai Juin Juillet
    Août Septembre Octobre Novembre Décembre Lundi Mardi Mercredi Jeudi Vendredi Samedi Dimanche Noël Pâques
    Était Avait Fut Est Sont Ah Oh Eh Hélas Dès Aussi Fichtre Puisque Lorsque Tandis Parfois Soudain Bref Certes Peut-être Sauf Selon Malgré Durant Afin Quelques Quelque Certains Plusieurs Allons Allez Voyons Merci Pardon Adieu Bonjour Bonsoir Tiens Assez Non Oui Bon Bien Mal Très Trop Peu Plus Moins Grand Grande Petit Petite
    Nouveau Nouvelle Vieux Vieille Premier Première Second Seconde Dernier Dernière Nord Sud Est Ouest
    Français Française Anglais Anglaise Allemand Allemande Espagnol Italien Russe Américain Américaine
    Empire République Royaume État Église Université Académie Guerre Révolution Paradis Enfer Ciel Fin]]

FR.PAPEL_TEATRO = [[Roi Reine Prince Princesse Duc Comte Spectre Nourrice Valet Servante Docteur Capitaine
    Messager Bouffon Moine]]

FR.ABREVIACAO = [[M MM Mme Mmes Mlle Mlles Dr Pr St Ste Me Mgr]]

-- (pas « fort », « place », « ferme », « port », « passage » : « plus fort Dudley », « à la place de Camille »)
FR.ANTES_LUGAR = [[rue boulevard avenue quai fleuve rivière mont montagne lac île quartier village ville château
    vallée baie golfe pont faubourg impasse allée saint sainte]]

FR.TITULOS = [[M Mme Mlle MM Me Mgr Monsieur Madame Mademoiselle Maître Abbé Père Mère Docteur Capitaine
    Colonel Général Comte Comtesse Baron Baronne Duc Duchesse Marquis Marquise Vicomte Vicomtesse Oncle Tante
    Sœur Frère Monseigneur Commissaire Inspecteur Professeur Lieutenant Sergent]]

FR.REFERENCIAS = [[Hugo Molière Racine Corneille Pascal Montesquieu Diderot Stendhal Maupassant Chateaubriand
    Lamartine Musset Verlaine Mallarmé Apollinaire Sartre Camus Beauvoir Gide Colette Duras Céline Rabelais
    Ronsard Villon Sand Dumas Verne Platon Aristote Socrate Napoléon Jésus Christ Bouddha Moïse Bible Coran
    Vénus Jupiter Apollon Ulysse Œdipe Prométhée Narcisse Satan Lucifer Charlemagne Jeanne Robespierre]]

FR.LUGARES_CONHECIDOS = [[France Angleterre Écosse Irlande Espagne Italie Allemagne Prusse Autriche Suisse
    Hollande Belgique Russie Pologne Grèce Turquie Égypte Inde Chine Japon Mexique Amérique Europe Afrique
    Asie Londres Paris Rome Lisbonne Madrid Berlin Vienne Moscou Venise Florence Naples Genève Bruxelles
    Marseille Lyon Bordeaux Toulouse Strasbourg Nantes Lille Rouen Normandie Bretagne Provence Bourgogne
    Alsace Lorraine Champagne Auvergne Savoie Corse Méditerranée Atlantique Pacifique Seine Loire Rhône Rhin
    Garonne Nil Danube Alpes Pyrénées Vosges Jura Sibérie Sahara Algérie Maroc Tunisie Québec Canada Versailles
    Montmartre]]

-- Expressions figées (motifs Lua, en minuscules) qui fausseraient le compte.
FR.EXPRESSOES = {
    "mort[es]* de rire", "mort[es]* de fatigue", "mort[es]* de faim", "mort[es]* de honte", "mour%a* de peur",
    "mon dieu", "dieu merci", "grâce à dieu", "nom de dieu", "bon dieu", "de temps en temps", "tout le temps",
    "en même temps", "il fait beau temps", "guerre froide", "cœur d'or", "coeur d'or", "mer à boire",
    "à la folie", "par cœur", "par coeur", "en train d",
}

-- Le nom des thèmes avec leur article (TEMA_INFO) est dans traca_fr_livros.lua (FR.memoria), là où le moteur le lit.

-- Après un nom, ce qui en fait un lieu (« Baker Street ») : rien en français, où le mot vient avant (« rue de Rivoli »,
-- voir ANTES_LUGAR et LUGAR_ANTES).
FR.DEPOIS_LUGAR = [[]]

-- titre avant le nom → genre (en minuscules)
FR.TITULO_M = [[monsieur m messire maître docteur abbé père frère oncle capitaine colonel général lieutenant
    sergent commissaire inspecteur professeur comte duc marquis vicomte baron roi prince seigneur monseigneur mgr]]
FR.TITULO_F = [[madame mme mademoiselle mlle mère sœur soeur tante comtesse duchesse marquise vicomtesse baronne
    reine princesse]]

FR.INTERJEICOES = [[Ah Oh Eh Hé Hein Bah Bof Ouf Oups Hélas Zut Chut Allô Holà Ohé Aïe Euh Hum Ha Ho Pff Parbleu
    Morbleu Sapristi Bigre Diantre]]

-- avant « de » + nom : « ville de Rouen », « rue de Rivoli », « île de Ré » (« château de Machin » peut être à quelqu'un)
FR.LUGAR_ANTES = [[état ville village bourg hameau commune rivière fleuve rue place quartier faubourg capitale port
    île lac mont montagne vallée baie golfe cap province comté département région royaume avenue boulevard quai]]

-- pas « d » : « d'Artagnan entra » est bien quelqu'un
FR.PREPOSICAO = [[de du des à au aux en dans pour avec par sur sous chez vers sans entre contre depuis]]

FR.PESSOA_NOME = [[homme femme fille garçon vieillard vieille dame monsieur demoiselle sergent lieutenant colonel
    prêtre curé médecin servante domestique valet esclave veuve veuf fiancée fiancé mari épouse fils père mère
    frère sœur oncle tante ami amie bohémien bohémienne patron patronne cocher paysan paysanne]]

FR.FALA_EXTRA = [[rétorqua objecta observa remarqua protesta admit poursuivit conclut interrompit gémit plaignit
    marmonna bredouilla glissa renchérit acquiesça hurla rugit railla ricana trancha approuva enquit questionna
    assura affirma précisa bougonna maugréa]]

FR.GENTE_EXTRA = [[ordonna raconta trouva changea observait mangeait mangea buvait sentait disait aima épousa naquit
    pria priait chanta chantait dansa écrivit lut embrassait fumait fuma dormait rêva rêvait rougit gémissait
    sanglota toussa agenouilla approcha remercia promit jura décida résolut attendit attendait écoutait lisait
    écrivait sortait entrait mourait pleurait]]

return FR
