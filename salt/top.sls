# Point d'entrée : états appliqués à tous les postes.
base:
  '*':
    - pkgs
    - locale
    - timezone
    - test_gouvbuntu
  # Postes du groupe TuxFleet « Developer » seulement.
  'groups:Developer':
    - match: grain
    - nodejs
