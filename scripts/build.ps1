param(
    [string]$ImageName = "ps-docker-image",
    [string]$ContainerName = "ps-docker"
)

Write-Host "==> Construction de l'image Docker: $ImageName"
docker build -t $ImageName .

if ($LASTEXITCODE -ne 0) {
    Write-Error "Échec du build. Vérifie la sortie Docker."
    exit 1
}

Write-Host "==> Lancement du conteneur: $ContainerName"
docker run -it --rm --name $ContainerName $ImageName pwsh

