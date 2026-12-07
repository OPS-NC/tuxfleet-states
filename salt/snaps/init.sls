# Applications snap présentes sur les postes Ubuntu.

# Debian et Arch ne reçoivent rien. L'état snap.installed de Salt n'est pas utilisé :
# sa présence dépend de la version de Salt installée sur le poste.

include:
  - pkgs.snapd

{% if grains['os'] == 'Ubuntu' %}
# yq : lecture et modification de fichiers YAML en ligne de commande.
snap_yq:
  cmd.run:
    - name: snap install yq
    - unless: snap list yq
    - require:
      - service: snapd.socket
{% endif %}
