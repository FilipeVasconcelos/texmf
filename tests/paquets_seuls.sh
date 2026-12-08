#!/bin/bash
# Vérifie que chaque paquet fmv se charge seul dans un document minimal, que
# quelques macros sensibles fonctionnent, et que les documentations compilent.
# Prérequis : TEXMFHOME pointe sur ce dépôt (voir README.md).
cd "$(dirname "$0")/.." || exit 1
racine=$PWD
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
echec=0
ok()    { echo "OK     $1"; }
ko()    { echo "ÉCHEC  $1"; grep -m3 -A2 '^!' "$2" 2>/dev/null; echec=$((echec + 1)); }

paquets=(bode_diagram fig-planes gfluence kinematik mathfmv nntikz
         poles qcmexoq routhtab rstikz schemablocfmv siunitxfmv tdexoq tikzfmv vecteurs)
# nom|paquets|corps (macros qui ont déjà été cassées)
cas=(
  "tikzfmv-macros|tikzfmv|\\tikz\\node[cross=3pt]{};\\tikz\\draw[dblarw](0,0)--(1,0);\\begin{tikzpicture}\\coordinate(A) at (1,0);\\coordinate(O) at (0,0);\\coordinate(B) at (0,1);\\markangle{A}{O}{B}{\$a\$}{5}\\end{tikzpicture}"
  "mathfmv-macros|mathfmv|\$\\hmm{a}{red}\\cosb\\sinb\$"
  "vecteurs-macros|vecteurs|\$\\ddvect{u}{ab}\\ddvecte{2}{u}\\dvecte{2}{u}\$"
  "gfluence-macros|gfluence|\\tikz\\draw[gfStyleLien](0,0)--(1,0);"
  "qcmexoq-macros|qcmexoq|\\question{a}\\facile"
  "examen-puis-tdexoq|examen,tdexoq|\\exercice{E}\\question{a}\\facile"
  "tdexoq-et-qcmexoq|tdexoq,qcmexoq|\\exercice{E}\\question{a}\\facile"
  "rstikz-exemple|rstikz|\\input{$racine/tex/latex/rstikz/tikz/rstikz.tex}"
  "kinematik-vecteurs|kinematik|\$\\torCeFull{a}{b}{c}{d}{e}\\rep{O}{0}\$"
)
for p in "${paquets[@]}"; do
  cas+=("$p|$p|x")
done
for c in "${cas[@]}"; do
  IFS='|' read -r nom paq corps <<<"$c"
  printf '%s\n' '\documentclass{article}' '\usepackage[french]{babel}' "\\usepackage{$paq}" \
    '\begin{document}' "$corps" '\end{document}' > "$tmp/$nom.tex"
  if (cd "$tmp" && pdflatex -interaction=nonstopmode -halt-on-error "$nom.tex" >/dev/null 2>&1)
  then ok "$nom"; else ko "$nom" "$tmp/$nom.log"; fi
done
# mintedscilabfmv demande -shell-escape
printf '%s\n' '\documentclass{article}' '\usepackage{mintedscilabfmv}' \
  '\begin{document}' '\begin{Scilabcode}' 'x = 1' '\end{Scilabcode}' '\end{document}' > "$tmp/scilab.tex"
if (cd "$tmp" && pdflatex -shell-escape -interaction=nonstopmode -halt-on-error scilab.tex >/dev/null 2>&1)
then ok "mintedscilabfmv"; else ko "mintedscilabfmv" "$tmp/scilab.log"; fi

# documentations
docs=(bode_diagram/bode_diagram.tex fig-planes/fig-planes.tex gfluence/gfluence.tex
      kinematik/kinematik.tex mathfmv/mathfmv.tex nntikz/nntikz.tex
      poles/poles.tex schemablocfmv/schemablocfmv.tex tikzfmv/tikzfmv.tex)
for d in "${docs[@]}"; do
  dir=tex/latex/$(dirname "$d"); base=$(basename "$d" .tex)
  if (cd "$dir" && pdflatex -interaction=nonstopmode -halt-on-error -output-directory="$tmp" "$base.tex" >/dev/null 2>&1)
  then ok "doc $d"; else ko "doc $d" "$tmp/$base.log"; fi
done
[ $echec -eq 0 ] && echo "Tout compile." || echo "$echec cas en échec."
exit $echec
