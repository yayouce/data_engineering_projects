## AUTOMATISATION D'ARCHIVAGE DE FICHIER
** Objectif
Créer un script Bash réaliste qui automatise l’archivage de fichiers .csv selon leur ancienneté.

** Contexte
Tu travailles dans une équipe data. Chaque jour, des fichiers .csv sont déposés dans un dossier data/.
Tu dois créer un script qui :

Repère tous les fichiers .csv modifiés il y a plus de 7 jours
Les archive dans un fichier .tar.gz nommé archive_YYYYMMDD.tar.gz
Déplace ces fichiers dans un dossier archive/

**Contraintes
Le script doit fonctionner même si aucun fichier n’est éligible
L’archive doit être horodatée automatiquement
Le dossier archive/ doit être créé s’il n’existe pas
Ajouter du logging pour tracer les actions