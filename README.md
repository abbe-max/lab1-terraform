# Lab 1 - Terraform + GCP

## Vad projektet gör
Det här projektet använder Terraform för att definiera infrastruktur i Google Cloud Platform. Konfigurationen skapar en Linux-VM i GCP och inkluderar även en backup-strategi med snapshot policy. Projektet innehåller dessutom ett startup-script för grundläggande hardening av servern.

## Hur man kör
Kör följande kommandon i projektmappen:

terraform init
terraform plan
terraform apply

## Säkerhetsbeslut
Jag använder `ufw` för att begränsa inkommande trafik och bara tillåta det som behövs, till exempel SSH. Jag använder `fail2ban` för att minska risken för brute force-attacker mot inloggningstjänster. Jag använder också `unattended-upgrades` för att automatiskt installera säkerhetsuppdateringar så att servern hålls uppdaterad.

## Backup-strategi
Projektet använder en snapshot policy i Terraform som skapar dagliga snapshots av disken och behåller dem i 7 dagar.

## GitHub Actions
Projektet innehåller en GitHub Actions-pipeline som kör:
- lint
- security scan
- validate

## Screenshots

### Pipeline som passerar
![Pipeline basic](screenshots/pipeline-basic.png)

### Terraform plan i GitHub Actions
![Terraform plan](screenshots/pipeline-plan.png)

### VM i GCP Console
![VM i GCP Console](screenshots/vm-gcp.png)

## Notering om GCP-access
Terraform-konfigurationen validerar korrekt och GitHub Actions-pipelinen går igenom. När jag körde `terraform apply` lokalt blockerades skapandet av VM och backup policy av otillräckliga GCP-rättigheter i projektet.
