# mise : gestionnaire de versions d'outils de développement (Node.js, Python…).

# Sur Debian et Ubuntu, mise vient du dépôt officiel de son éditeur, activé par extrepo
# (méthode documentée sur mise.jdx.dev). Sur Arch, il vient du dépôt « extra ».

{% if grains['os_family'] == 'Debian' %}
# extrepo : outil Debian qui active des dépôts externes référencés, avec leur clé.
extrepo:
  pkg.installed: []

# Dépôt officiel de mise, ajouté aux sources APT.
mise_repo:
  cmd.run:
    - name: extrepo enable mise
    - creates: /etc/apt/sources.list.d/extrepo_mise.sources
    - require:
      - pkg: extrepo

# Le paquet « mise » fournit la commande mise.
#
# La liste des paquets est relue avant l'installation, pour voir le dépôt ajouté.
mise:
  pkg.installed:
    - refresh: True
    - require:
      - cmd: mise_repo
{% elif grains['os_family'] == 'Arch' %}
# Le paquet « mise » fournit la commande mise.
mise:
  pkg.installed: []
{% endif %}
