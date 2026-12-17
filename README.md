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

## Installation sur un serveur neuf

Sur Ubuntu (WSL ou Multipass), il faut avoir Git, Docker et `curl` installés. Docker doit être démarré et accessible depuis le terminal.

```bash
mkdir -p ~/serveur
cd ~/serveur
git clone https://github.com/projet-final-YMGA/projet-final.git
cd projet-final
ls -l scripts/
```

Les deux scripts doivent être exécutables (`-rwxr-xr-x`). Si l’entrée du domaine local manque dans `/etc/hosts`, ajoute-la une seule fois :

```bash
echo "127.0.0.1 projet-final.test" | sudo tee -a /etc/hosts
```

Si une ancienne ligne `porjet-final.test` existe déjà dans `/etc/hosts`, corrige-la :

```bash
sudo sed -i 's/porjet-final\.test/projet-final.test/' /etc/hosts
```

Lance le premier déploiement, puis vérifie que le site répond :

```bash
./scripts/deploy.sh
curl -fsS http://projet-final.test:8081
```

## Commande `deployer` (bonus)

Pour lancer le déploiement depuis n'importe quel dossier, ajoute un alias dans `~/.bashrc` :

```bash
echo "alias deployer='~/serveur/projet-final/scripts/deploy.sh'" >> ~/.bashrc
source ~/.bashrc
deployer
```


## Scripts

- `deploy.sh` récupère les dernières modifications, reconstruit l’image Docker, remplace le conteneur `site` et vérifie que le site répond.
- `stats.sh` lit les logs du conteneur et affiche le nombre de requêtes, le nombre d’erreurs 404, l’IP la plus active et la page la plus demandée.

Pour afficher les statistiques depuis la racine du dépôt :

```bash
./scripts/stats.sh site
```

Exemple de sortie :

```text
Requêtes : 7
Erreurs 404 : 2
IP la plus active : 172.17.0.1
Page la plus demandée : /
```

## Répartition de l’équipe

| Membre | PR rédigées | Revues principales |
|---|---|---|
| A — `assyarabhi321` | #8 site et squelette du README, #17 README complet | #7 script de statistiques (modification demandée), #14 commande `deployer` |
| B — `mathysmnl1` | #6 Dockerfile et `.dockerignore`, #12 workflow GitHub Actions, #15 commentaires du workflow | #16 message de déploiement, #21 statistiques et README (modification demandée) |
| C — `mayegrace45-pixel` | #9 script de déploiement, #14 commande `deployer`, #16 message de déploiement | #12 et #15 workflow, #21 statistiques et README (modification demandée) |
| D — `itsszakariaa` | #7 script de statistiques, #21 vérification du conteneur, README et résolution du conflit | #16 message de déploiement (modification demandée), #6, #8 et #9 |

Le conflit a été résolu dans la PR #21 : les PR #16 et #21 modifiaient la même ligne de `scripts/deploy.sh`. Après la fusion de #16, `main` a été fusionnée dans la branche `feat/18-stats-captures`.

## Captures

### Déploiement avec `./scripts/deploy.sh`

![Déploiement réussi](docs/captures/deploy.png)

### Statistiques avec `./scripts/stats.sh`

![Statistiques du site](docs/captures/stats.png)

### Accès par le domaine local avec `curl http://projet-final.test:8081`

![Réponse du site sur le domaine local](docs/captures/curl.png)
