# Règle de test GOUVBUNTU : dépose un petit fichier texte, sans effet sur le poste.

# Fichier témoin : sa présence prouve que la règle est bien arrivée sur le poste.
/etc/test-gouvbuntu.txt:
  file.managed:
    - user: root
    - group: root
    - mode: '0644'
    - contents: |
        Bonjour, cette règle de test vient de GitHub.
