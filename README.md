# Lab 1 - Terraform + GCP

## Vad projektet gör
Det här projektet använder Terraform för att skapa en Linux-VM i GCP. VM:n använder Ubuntu 22.04, har en extern IP, kör ett startup-script för basic hardening och har en snapshot policy för dagliga backuper.

## Hur man kör
```bash
terraform init
terraform plan
terraform apply

Säkerhetsbeslut 
Jag använder ufw för att begränsa inkommande trafik och bara tillåta det som behövs, till exempel SSH. Jag använder fail2ban för att minska risken för brute force-attacker mot inloggningstjänster. Jag använder också unattended-upgrades för att automatiskt installera säkerhetsuppdateringar så att servern hålls uppdaterad.

Screenshots
Pipeline som passerar

VM i GCP Console