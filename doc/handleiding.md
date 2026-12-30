---
title: Handleiding Dock - de door2doc Upload Service
author: door2doc
---

# Overzicht

Dit document beschrijft de installatie van Dock -- een Windows service die op regelmatige basis 
data uitleest uit het ZIS en deze doorzet naar de door2doc Cloud omgeving.  

# Voorbereidingen

Voordat u aan de installatie kunt beginnen, dient over het volgende te beschikken:

## Server 
Een server waarop Dock geïnstalleerd kan worden. Dit hoeft geen dedicated server te zijn. Deze server
moet connectie kunnen maken met de ZIS database, en moet connectie kunnen maken met `https://integration.door2doc.net` 
(al dan niet via een proxy).

Op deze server dient een browser geïnstalleerd te zijn om de web interface te kunnen gebruiken. 

## Database gegevens
Om verbinding te maken met de database zijn er connectie gegevens nodig. Gebruikersnaam en wachtwoord zijn niet verplicht;
indien afwezig, wordt SQL Server Integrated Security gebruikt. 

## Door2doc Credentials
Voor de upload naar door2doc heeft de service een door2doc gebruikersnaam en wachtwoord nodig. Deze krijgt u door ons geleverd. 

## Queries
Dock voert op regelmatige basis queries uit om de data uit uw database te halen. Deze queries worden door
door2doc en uw dienst informatievoorziening opgesteld en aangeleverd. 

## Software
U kunt de laatste versie van deze software downloaden van 

`https://github.com/Door2doc/dock/releases`. 

De software wordt geleverd als `.exe` bestand.  

# Installatie

## Installatie 

Installatie vindt plaats door een dubbelklik op het `.exe` bestand. Kies de installatiemap
(standaard `C:\Program Files\Door2doc\UploadService`) en klik op *Install*. Bij een upgrade
staat de map van de vorige installatie al ingevuld.

![Installatiemap kiezen](install-software-1.png){width=400px}\ 

Dit moet in enkele seconden afgerond zijn. Klik daarna op *Close*.

![Installatie afgerond](install-software-2.png){width=400px}\ 

U kunt de installatie verifiëren via Administrative Tools > Services. 
Hier is nu de service Door2doc Upload Service te zien in de status Running. 

![Services overzicht](running-service.png){width=400px}\ 

# Configuratie

De service dient nu geconfigureerd te worden. Dit gebeurt via een web interface op `http://localhost:17226`.

![Configuratiescherm](config-scherm.png){width=400px}\ 

Vul hier de gegevens in die u aan het begin verzameld hebt. Wanneer alle gegevens correct zijn ingevoerd, zal 
de service de volgende status geven. 

![Succes](configured-ok.png){width=400px}\ 

# Beheer

## Starten/Stoppen service

De service kan gepauzeerd worden via Administrative Tools > Services. 

## Logs 

Foutmeldingen worden naar de Windows event log gestuurd, en kunnen worden gemonitord via de Windows Event Viewer:

![Event viewer](eventviewer.png){width=400px}\
   

## Configuratie

Het configuratiebestand is:

    C:\ProgramData\door2doc\Upload Service\door2doc.json

De map `ProgramData` is standaard verborgen in de Verkenner; plak het pad in de adresbalk om hem te openen.

Naast het configuratiebestand staat een reservekopie, `door2doc.json.bak`. Als het configuratiebestand ontbreekt of onleesbaar is, herstelt de service het automatisch vanuit deze kopie. Een onleesbaar bestand wordt daarbij bewaard als `door2doc.json.damaged-<datum>-<tijd>`.

Wilt u de configuratie volledig wissen, stop dan de service en verwijder zowel `door2doc.json` als `door2doc.json.bak`.
     

## Beveiliging

De configuratie interface kan indien gewenst beveiligd worden onder de tab "Security".  
