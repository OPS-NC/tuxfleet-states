# tuxfleet-states

États [Salt](https://docs.saltproject.io/) appliqués aux postes Linux gérés par TuxFleet,
sans master : l'agent TuxFleet récupère ce dépôt puis lance `salt-call --local`.

## Contenu

| Chemin | Rôle |
|---|---|
| `salt/top.sls` | Point d'entrée : quels états pour quels postes |
| `salt/pkgs/` | Paquets de base : `curl`, `git`, `htop` |
| `salt/snaps/` | Applications snap (`yq`) et `snapd` (`pkgs/snapd.sls`), sur Ubuntu : **appliqué à aucun poste** (absent de `top.sls`) |
| `salt/locale/` | Langue du système : `fr_FR.UTF-8` |
| `salt/timezone/` | Fuseau horaire : `Pacific/Noumea` |
| `salt/mise/` | mise, gestionnaire de versions d'outils (dépôt officiel via `extrepo` sur Debian et Ubuntu, dépôt `extra` sur Arch) |
| `salt/nodejs/` | Node.js LTS installé avec mise pour tous les comptes, sur les postes du groupe `Developer` seulement |

Ciblage par groupe : l'agent TuxFleet écrit les groupes TuxFleet du poste dans le grain
`groups` (une liste). Un état peut viser un groupe dans `top.sls` avec `match: grain`
(par exemple `'groups:Developer'`) ; les postes hors du groupe ne reçoivent rien.

Convention : les états sont sous `salt/` (racine de fichiers Salt). Un dossier `pillar/`
pourra accueillir des données, **jamais de secret** : ce dépôt est public.

## Commentaires

TuxFleet décrit ces états sur sa page « Mise en conformité » à partir des commentaires :

- le premier bloc de commentaires d'un fichier `.sls` est la description de l'état ;
- le bloc de commentaires placé juste au-dessus d'une déclaration (sans ligne vide) la décrit ;
- une note technique se sépare de la description par une ligne vide.

## Essayer à la main

```sh
git clone https://github.com/OPS-NC/tuxfleet-states.git
cd tuxfleet-states
# Essai à blanc : liste ce qui serait changé, sans rien modifier.
sudo salt-call --local --file-root "$PWD/salt" state.apply test=True
# Application réelle.
sudo salt-call --local --file-root "$PWD/salt" state.apply
```

## Règles

- Tout état doit être idempotent et fonctionner sur Ubuntu LTS, Debian et Arch ; un état
  propre à une distribution se garde par une condition sur les grains et ne déclare rien ailleurs.
- Un commit sur `main` devient applicable sur tout le parc : relire avant de fusionner.
- Aucun secret, aucun nom de poste, aucune adresse interne.
