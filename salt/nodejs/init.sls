# Node.js LTS, installé avec mise pour tous les comptes du poste.

# Réservé aux postes du groupe TuxFleet « Developer » (voir top.sls). L'installation est
# faite au niveau système : /usr/local/share/mise/installs, et non dans le dossier d'un compte.

include:
  - mise

# Version de Node.js retenue pour tout le poste : la dernière LTS.
/etc/mise/config.toml:
  file.managed:
    - makedirs: True
    - mode: '0644'
    - contents: |
        [tools]
        node = "lts"

{% if grains['os_family'] == 'Debian' %}
# Bibliothèque système dont le Node.js fourni par mise a besoin pour démarrer.
#
# Absente d'une installation minimale de Debian ou d'Ubuntu : sans elle, l'installation
# de Node.js échoue (« libatomic.so.1 » introuvable). Sur Arch, elle fait partie de la base.
libatomic1:
  pkg.installed:
    - require_in:
      - cmd: nodejs_lts
{% endif %}

# Installation de Node.js LTS pour tous les comptes.
#
# N'est lancée que si aucun Node.js n'est encore installé au niveau système : une nouvelle
# LTS n'est donc pas installée d'elle-même. « reshim » (re)crée les lanceurs node, npm et npx.
nodejs_lts:
  cmd.run:
    - name: mise install --system node@lts && mise reshim --system
    - unless: ls /usr/local/share/mise/installs/node/*/bin/node
    - require:
      - pkg: mise
      - file: /etc/mise/config.toml

# Les lanceurs de mise sont ajoutés au PATH de chaque session.
#
# Lu par les shells de connexion ; une session déjà ouverte doit être rouverte.
/etc/profile.d/mise.sh:
  file.managed:
    - mode: '0644'
    - contents: |
        # Géré par Salt (tuxfleet-states) : lanceurs des outils installés par mise.
        case ":$PATH:" in
          *:/usr/local/share/mise/shims:*) ;;
          *) PATH="/usr/local/share/mise/shims:$PATH" ;;
        esac
        export PATH
