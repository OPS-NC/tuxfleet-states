# Snap : gestionnaire de paquets snap, sur Ubuntu seulement.

# Debian et Arch ne reçoivent rien : ce fichier ne déclare alors aucun état.

{% if grains['os'] == 'Ubuntu' %}
# Le paquet « snapd » fournit le service et la commande snap.
snapd:
  pkg.installed: []

# Le service snapd démarre à la demande, par sa socket.
snapd.socket:
  service.running:
    - enable: True
    - require:
      - pkg: snapd
{% endif %}
