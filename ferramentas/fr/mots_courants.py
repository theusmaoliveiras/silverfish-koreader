#!/usr/bin/env python3
"""Mots courants du français (silverfish.koplugin/traca_palavras_comuns_fr.lua) à partir d'un corpus de textes bruts
(corpus_fr.py) : en minuscules, 5 lettres et plus, présents dans au moins `min_livres` livres.
Un mot courant n'est jamais un mot marquant d'un livre (traca_memoria.lua, M.candidata).
Usage : mots_courants.py <dossier_corpus> <sortie.lua> [min_livres=6]"""
import glob, re, sys, collections
dossier, sortie = sys.argv[1], sys.argv[2]
minimum = int(sys.argv[3]) if len(sys.argv) > 3 else 6
livres = sorted(glob.glob(dossier + "/*.txt"))
compte = collections.Counter()
for f in livres:
    mots = set(re.findall(r"[a-zà-ÿœæ]+", open(f, encoding="utf-8").read().lower().replace("’", " ").replace("'", " ")))
    compte.update(w for w in mots if len(w) >= 5)
mots = sorted((w for w, n in compte.items() if n >= minimum), key=lambda w: (w.replace("œ", "oe"), w))
lignes, ligne = [], ""
for w in mots:
    if len(ligne) + len(w) + 1 > 110:
        lignes.append(ligne); ligne = w
    else:
        ligne = (ligne + " " + w) if ligne else w
lignes.append(ligne)
with open(sortie, "w", encoding="utf-8") as o:
    o.write("-- Mots courants du français (généré par ferramentas/fr/mots_courants.py sur %d livres) :\n" % len(livres))
    o.write("-- en minuscules, 5 lettres et plus, présents dans au moins %d livres. Exclus des mots marquants d'un livre.\n" % minimum)
    o.write("local C = {}\nfor w in ([[\n" + "\n".join(lignes) + "\n]]):gmatch(\"%S+\") do C[w] = true end\nreturn C\n")
print(len(mots), "mots")
