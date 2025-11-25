FROM mcr.microsoft.com/powershell:latest
WORKDIR /app
COPY ./scripts /app/scripts
CMD ["pwsh"]
