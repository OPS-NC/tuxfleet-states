# Paquets de base présents sur tous les postes.

include:
  - pkgs.snapd

# Outils attendus partout.
paquets_de_base:
  pkg.installed:
    - pkgs:
      - curl
      - git
      - htop
