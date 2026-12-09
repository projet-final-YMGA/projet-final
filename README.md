# Projet final : déploiement avec Docker et scripts bash
## Présentation

Ce projet consiste à déployer un site statique en HTML et CSS sur un serveur Linux avec Docker. L’équipe collabore sur GitHub et utilise deux scripts Bash pour déployer le site et analyser les requêtes reçues.

## Arborescence

- `README.md` — documentation du projet
- `Dockerfile` — instructions pour construire l’image Docker
- `.dockerignore` — fichiers exclus du contexte de construction Docker
- `.github/workflows/docker.yml` — vérification automatique de la construction de l’image
- `scripts/` — scripts Bash du projet
  - `deploy.sh` — déploiement du site
  - `stats.sh` — analyse des requêtes reçues
- `site/` — fichiers du site
  - `index.html` — page d’accueil
  - `style.css` — mise en forme

  ## Aperçu en local

Ouvrir `site/index.html` dans le navigateur pour afficher le site.

## Commande deployer (bonus)

```bash
echo "alias deployer='~/serveur/projet-final/scripts/deploy.sh'" >> ~/.bashrc
source ~/.bashrc
deployer
```