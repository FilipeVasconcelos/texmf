# my_texmf

Les paquets sont essentiellement liés à la production de document $\LaTeX$ pour les différents modules enseignés à l'ESME.

## Installation

Ce dépôt contient un submodule git (`tex/latex/esme`, dépôt
[EsmeEngineeringSchool/templatesLaTeX](https://github.com/EsmeEngineeringSchool/templatesLaTeX)) :

```bash
git clone --recurse-submodules https://github.com/FilipeVasconcelos/texmf.git ~/texmf
# clone existant :
git pull && git submodule update --init --recursive
```

## Mettre à jour les templates ESME

```bash
git submodule update --remote tex/latex/esme
git add tex/latex/esme && git commit -m "esme: mise à jour de templatesLaTeX"
```

Pour modifier un template depuis ce dépôt : `cd tex/latex/esme && git switch main`,
commit, `git push` vers templatesLaTeX, puis `git add tex/latex/esme` et commit ici.

Les paquets fmv (`tikzfmv`, `mathfmv`, `kinematik`, `fig-planes`, …) restent maintenus ici.
