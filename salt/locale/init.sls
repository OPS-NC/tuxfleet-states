# Langue du système : français, UTF-8.

{% if grains['os_family'] == 'Debian' %}
# Debian et Ubuntu : le paquet « locales » fournit locale-gen.
locales:
  pkg.installed:
    - require_in:
      - locale: fr_FR.UTF-8
{% endif %}

fr_FR.UTF-8:
  locale.present

locale_par_defaut:
  locale.system:
    - name: fr_FR.UTF-8
    - require:
      - locale: fr_FR.UTF-8
