#!/bin/sh


DATA_DIR="./data"
ARCHIVE_DIR="./archive"
DAYS_OLD=7
DATE_TAG=$(date +%Y%m%d)
ARCHIVE_NAME="archive_${DATE_TAG}.tar.gz"
LOG_FILE="archiche.log"

#fonction de logging

log(){
	echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}
#tee simply receives stdout from the pipe chain and reliably reproduces it

log "demarage du script d'archivage"


#verifier que le dossier source existe

if [! -d "$DATA_DIR"];then
	log "erreur: le dossier $DATA_DIR n'existe pas"
	exit 1
fi

#creation du dossier d'archivage

mkdir -p "$ARCHIVE_DIR"

log "dossier d'archivage créé"

#trouver les fichiers csv de plus de 7 jours

OLD_FILES=$(find . -name "*.csv" -mtime +$DAYS_OLD -type f)

#verifier s'il y a des fichiers à archiver
if [ -z OLD_FILES ];then
	log "aucun fichier CSV de plus de $DAYS_OLD jours trouvé"
	exit 0
fi

# exit 0 succès, exit 1 erreur: très utile dans les logs

#on va compter le nombre de fichier
NB_FILES=$(echo "$OLD_FILES" | wc -l)
log "le nombre de fichier de plus de 7jour est $NB_FILES"

log " Création de l'archive $ARCHIVE_NAME..."
echo "$OLD_FILES" | tar -czvf "$ARCHIVE_DIR/$ARCHIVE_NAME" -T -
if [ $? -eq 0 ]; then
    log "Archive créée avec succès"
    
    # Déplacer les fichiers archivés
    for file in $OLD_FILES; do
        mv "$file" "$ARCHIVE_DIR/"
        log "Déplacé: $(basename "$file")"
    done
    
    log "Archivage terminé avec succès"
else
    log " Erreur lors de la création de l'archive"
    exit 1
fi







#echo "script de recuperation de fichier csv il y a plus de 7jours"

#echo "recuperation des fichiers mis à jours il y a 7 jours avec -mtime -7d" 
#fichiers_csv_7jours=find . data/*.csv -mtime -7d -type f

#echo"definition du repertoir de l'archive"
#archive_directory="data/archive_$(date)"



#echo "lancement de la boucle de deplacement ou copie des fichiers dans le repertoir destiné à être compressé en TAR"
#for file in "$fichiers_csv_7jours";do
 #   mv data/file $"archive_directory";
#done

#echo"archivage du repertoir en tar.gz"
#tar -csv archive_director.tar.gz archive_directory/


#echo "FIN DU SCRIPT"
