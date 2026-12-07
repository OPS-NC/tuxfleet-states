# Langue du système : français, UTF-8.

# Identifiants distincts du nom de la locale : un requisite « locale: fr_FR.UTF-8 »
# désignerait aussi l'état locale.system (même nom) et formerait une boucle.

{% if grains['os_family'] == 'Debian' %}
# Debian et Ubuntu : le paquet « locales » fournit locale-gen.
locales:
  pkg.installed:
    - require_in:
      - locale: locale_fr_present
{% endif %}

locale_fr_present:
  locale.present:
    - name: fr_FR.UTF-8

locale_par_defaut:
  locale.system:
    - name: fr_FR.UTF-8
    - require:
      - locale: locale_fr_present
