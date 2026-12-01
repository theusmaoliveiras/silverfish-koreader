--[[--
Marks: word families counted on every page that are not themes (no lines, nothing on screen). Each book keeps the
count (L.marcas); the book vector turns it into "how far above an average book" (traca_base_livros.lua, marcas),
and the influence recipes can use it as "_<mark>". Exact lower-case forms, one list per language (pt, en, es, fr).
Experiment of 26 Nov 2026 (BRAIN-EXPANSION.md §8): magic, to repair magical realism.
Experiment of 27 Nov 2026 (§11): inner life (mente), to repair psychology. List as measured in §3.1, not tuned.
Experiment of 27 Nov 2026 (§12): lyric interjections (interj), for poetry. List as measured in §3.1.
Experiment of 27 Nov 2026 (§21): heroic register (heroico), for epic; chosen by hand from the most distinctive words of epic books.
Experiment of 27 Nov 2026 (§22): society manners (salao) and spoken register (coloquial), for satire.
French (1 Dec 2026): after the es and pt lists, checked on 60 French novels; no words split by an apostrophe or a
hyphen ("peut-être" cannot be counted), no false friends (tour, lance, château, société, salon, sirène, enchanté,
salut, ben, eh). "Ô" at the start of a sentence is not counted (lower() is ASCII only), as "Ó" in Portuguese.
]]
return {
    magia = {
        pt = [[magia mágico mágica mágicos mágicas feitiço feitiços feiticeira feiticeiro bruxa bruxas bruxo bruxaria encantado encantada encantamento fada fadas sortilégio duende duendes sereia sereias dragão lobisomem saci curupira boitatá iara talismã amuleto]],
        en = [[magic magical spell spells witch witches wizard wizards enchanted enchantment enchantress enchanter fairy fairies sorcerer sorceress sorcery elf elves goblin goblins mermaid mermaids dragon dragons talisman amulet ogre troll]],
        es = [[magia mágico mágica mágicos mágicas hechizo hechizos hechicera hechicero bruja brujas brujo brujería encantado encantada encantamiento hada hadas sortilegio duende duendes sirena sirenas dragón talismán amuleto]],
        fr = [[magie magique magiques sortilège sortilèges sorcière sorcières sorcier sorciers sorcellerie enchantement enchanteur fée fées lutin elfe elfes dragon dragons talisman amulette maléfice magicien magicienne mage licorne]],
    },
    heroico = {
        pt = [[reino reinos trono majestade cavaleiro cavaleiros cavalaria castelo castelos torre torres espada espadas lança lanças elmo escudo escudos guerreiro guerreiros herói heróis heroico heroica deuses deusa bronze arauto corcel façanha façanhas glória]],
        en = [[kingdom kingdoms realm throne majesty knight knights chivalry castle castles tower towers sword swords blade spear spears helmet shield shields warrior warriors hero heroes heroic slain smote gods goddess bronze herald steed quest deeds glory]],
        es = [[reino reinos trono majestad caballero caballeros caballería castillo castillos torre torres espada espadas lanza lanzas yelmo celada escudo escudos guerrero guerreros héroe héroes heroico heroica dioses diosa bronce heraldo corcel hazaña hazañas gloria saeta flechas]],
        fr = [[royaume royaumes trône majesté chevalier chevaliers chevalerie citadelle forteresse épée épées lances heaume bouclier boucliers guerrier guerriers guerrière héros héroïque héroïques dieux déesse bronze héraut destrier destriers exploit exploits gloire flèches glaive sire vassaux]],
    },
    salao = {
        pt = [[senhoras sociedade visitas visita namoro namoros gravata colete deputado jantar chá baile salão salões cerimónia cerimônia etiqueta elegante elegantes casamento casar casada]],
        en = [[gentleman gentlemen ladies society club dinner tea polite visit visits calling married marry engagement fashionable fashion etiquette drawing ball]],
        es = [[señoras sociedad visitas visita tertulia baile salón salones cena alcalde boda casarse casada elegante elegantes etiqueta cortesía novio novios]],
        fr = [[dames visite visites bal dîner souper thé mondain mondaine mondains mondaines cérémonie élégant élégante mariage épouser noces fiançailles fiancée cravate convenances politesse courtoisie]],
    },
    coloquial = {
        pt = [[olhe ande cá oiça homessa safa caramba diabo arre]],
        en = [[everybody somebody anybody nobody folks stuff guess reckon gonna ain't feller]],
        es = [[mire miren perdone hola anda calla acá oiga caramba diantre demonio vaya]],
        fr = [[ouais hein bah truc trucs machin mec gars fric boulot bagnole gosse dingue fichtre parbleu diable]],
    },
    interj = {
        pt = [[ó oh ah ai]],
        en = [[o oh ah alas]],
        es = [[oh ah ay]],
        fr = [[ô oh ah hélas]],
    },
    mente = {
        pt = [[pensei pensava pensou pensamento pensamentos senti sentia sentiu lembrei lembrava imaginei imaginava talvez parecia pareceu consciência refleti reflexão espírito alma]],
        en = [[thought thoughts felt feel feeling wondered wonder perhaps seemed seem mind conscious consciousness realized imagined remember remembered reflected reflection]],
        es = [[pensé pensaba pensó pensamiento pensamientos sentí sentía sintió recordé recordaba imaginé imaginaba quizá quizás parecía pareció conciencia reflexión espíritu]],
        fr = [[pensa pensait pensais pensée pensées sentit sentait sentais souvint souvenait imagina imaginait sembla semblait parut paraissait conscience réflexion réfléchit esprit songea]],
    },
}
