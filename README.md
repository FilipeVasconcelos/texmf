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

C'est automatique : chaque mois (le 1er à 03:17 UTC), le workflow `maj-sous-module.yml` avance le
sous-module sur le dernier `main` de templatesLaTeX, lance `tests/paquets_seuls.sh`
et pousse le nouveau pointeur sur `master` si les tests passent (sinon le workflow
échoue et master ne bouge pas). Pour ne pas attendre : onglet Actions,
« Mise à jour du sous-module esme », « Run workflow ». Ensuite, sur chaque poste :

```bash
git pull && git submodule update --init --recursive
```

À la main, si besoin :

```bash
git submodule update --remote tex/latex/esme
git add tex/latex/esme && git commit -m "esme: mise à jour de templatesLaTeX"
```

Pour modifier un template depuis ce dépôt : `cd tex/latex/esme && git switch main`,
commit, `git push` vers templatesLaTeX, puis `git add tex/latex/esme` et commit ici.

Les paquets fmv (`tikzfmv`, `mathfmv`, `kinematik`, `fig-planes`, …) restent maintenus ici.

## Tests de compilation

`tests/paquets_seuls.sh` vérifie que chaque paquet fmv se charge seul dans un document minimal,
que quelques macros déjà cassées par le passé fonctionnent, et que les documentations compilent.
Il tourne à chaque push et pull request (GitHub Actions, workflow `Compilation`, TeX Live de
Ubuntu 24.04). En local : `TEXMFHOME=~/texmf tests/paquets_seuls.sh`.
