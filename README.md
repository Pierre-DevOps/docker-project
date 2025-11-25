# docker-project

Projet test pour apprendre Docker avec PowerShell.
Contient :
- un Dockerfile basique
- un script build.ps1 pour lancer l’image
- un docker-compose.yml

Usage rapide :
docker build -t ps-docker-image .
docker run -it --rm ps-docker-image pwsh
