#!/bin/bash
# project = "$1"
# echo "creation des repertoires de travail"
# mkdir -p data_engineering_projects/$project/{ config  data/{ logs, raw,  processed }, scripts }

# touch  data_engineering_projects/$project/{ scripts/ { extract_data.py,  transform_data.py,  load_data.py }  README.md }

# echo "arborescence etablie"


#!/bin/bash

# Vérifie qu'un nom de projet est fourni
if [ -z "$1" ]; then
  echo "❌ Usage: ./arborescence.sh <nom_du_projet>"
  exit 1
fi

PROJECT=$1
echo "📁 Création de l’arborescence pour le projet: $PROJECT"
echo "-------------------------------------------"

# Crée les répertoires de travail
mkdir -p $PROJECT/{config,data/{raw,processed,logs},scripts,notebooks,dags,docker,tests}
mkdir -p utils

# Crée les fichiers vides de base
touch $PROJECT/{README.md,requirements.txt}
touch $PROJECT/scripts/{extract_weather.py,transform_weather.py,load_to_postgres.py,etl_weather.py}
touch $PROJECT/config/config.yaml
touch utils/{logger.py,db_connection.py,helpers.py}
touch .gitignore

echo "✅ Arborescence créée avec succès dans: $(pwd)/$PROJECT"
