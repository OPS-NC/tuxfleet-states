# Point d'entrée : états appliqués à tous les postes.
base:
  '*':
    - pkgs
    - locale
    - timezone
  # Postes du groupe TuxFleet « Developer » seulement.
  'groups:Developer':
    - match: grain
    - nodejs
