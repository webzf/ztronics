---
layout: product
lang: nl
locale: nl-NL
toc_label: Inhoud
internal_links: true
page_id: product-seeed-reterminal-e1001
translation_id: seeed-reterminal-e1001
available_languages: [en, de, es, fr, it, nl, pl, pt]
english_url: /nl/products/seeed-reterminal-e1001/
title: "Seeed Studio reTerminal E1001: 7,5-inch monochroom ePaper-scherm"
product_verdict: "Een praktisch 7,5-inch monochroom ePaper-terminal voor energiezuinige dashboards en informatieborden. De gedeeltelijke verversing is sneller dan bij de E1002 in kleur, maar de vier grijsniveaus en het ontbreken van touch beperken interactief gebruik."
editorial_review:
  rating: 8.6
  best_rating: 10
  worst_rating: 1
  author: "Embedded Nerd"
  summary: "De reTerminal E1001 combineert een 7,5-inch monochroom ePaper-paneel van 800 × 480 met een ESP32-S3, 8 MB PSRAM, 32 MB Flash, Wi-Fi, Bluetooth en een batterij van 2000 mAh. Gedeeltelijke verversing is het belangrijkste voordeel voor statusborden en Home Assistant-dashboards die periodiek worden bijgewerkt. Het monochrome scherm is praktisch, maar heeft geen capacitief touchscreen en slechts vier grijsniveaus."
  methodology: "Deze redactionele beoordeling is gebaseerd op de gepubliceerde specificaties van Seeed Studio, productdocumentatie en ESPHome/Arduino-bronnen. Embedded Nerd heeft de E1001 niet fysiek getest. De score weerspiegelt gedocumenteerde hardwaremogelijkheden, integratiebronnen en genoemde beperkingen, niet laboratoriummetingen of langdurige batterijtests."
  pros:
    - "7,5-inch monochroom ePaper-scherm van 800 × 480, geschikt voor goed leesbare informatiepanelen"
    - "Gedeeltelijke verversing maakt updates sneller dan bij de E1002 en E1004 in kleur"
    - "ESP32-S3, 32 MB Flash, 8 MB PSRAM, Wi-Fi en Bluetooth geïntegreerd"
    - "Seeed biedt ESPHome- en Arduino-documentatie voor de E-serie"
  cons:
    - "Geen capacitief touchscreen; niet geschikt als direct aanraakbaar bedieningspaneel"
    - "Vier grijsniveaus bieden minder toondetail dan de 16 niveaus van de E1003"
    - "De geclaimde batterijduur tot drie maanden bij 2000 mAh is een schatting van de fabrikant en hangt af van het gebruik"
    - "Het 7,5-inch scherm kan beperkend zijn voor dashboards met veel informatie"
seo_title: "Seeed reTerminal E1001: monochroom ePaper en ESPHome"
seo_description: "7,5-inch monochroom ePaper-scherm met ESP32-S3, gedeeltelijke verversing en laag energieverbruik. Bekijk E1001-specificaties, ESPHome-configuratie en projectideeën."
product_id: seeed-reterminal-e1001
category: Displays
manufacturer: "Seeed Studio"
image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/24.jpg"
alt: "Seeed Studio reTerminal E1001 met 7,5-inch monochroom ePaper-scherm"
excerpt: "Een 7,5-inch monochroom ESP32-S3 ePaper-terminal met vier grijsniveaus en gedeeltelijke verversing voor informatieborden, kalenders en energiezuinige dashboards."
description: "Een 7,5-inch monochroom ESP32-S3 ePaper-terminal met vier grijsniveaus, gedeeltelijke verversing en laag energieverbruik voor informatiedisplays."
permalink: /products/seeed-reterminal-e1001/
header:
  og_image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/24.jpg"
  og_image_alt: "Seeed Studio reTerminal E1001 met 7,5-inch monochroom ePaper-scherm"
  teaser: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/24.jpg"
categories:
  - Displays
  - ESP32
  - ESP32-S3
  - ePaper
  - Home Assistant
tags:
  - Seeed Studio
  - reTerminal E Series
  - ESP32-S3
  - ePaper
  - ESPHome
  - Home Assistant
specifications:
  - name: "Processor"
    value: "ESP32-S3 met 8 MB PSRAM"
  - name: "Scherm"
    value: "7,5-inch monochroom ePaper"
  - name: "Resolutie"
    value: "800 × 480"
  - name: "Grijsniveaus"
    value: "4 niveaus"
  - name: "Verversing"
    value: "Gedeeltelijke verversing; ongeveer 2–5 seconden"
  - name: "Flash"
    value: "32 MB"
  - name: "Draadloos"
    value: "2,4GHz Wi-Fi en Bluetooth 5.0"
  - name: "Batterij"
    value: "2000 mAh; tot 3 maanden volgens Seeed"
links:
  - title: "Seeed Studio reTerminal E1001-productpagina"
    icon: "fas fa-store"
    description: "Officiële productvermelding, actuele prijs, beschikbaarheid en inhoud van de verpakking."
    url: "https://www.seeedstudio.com/reTerminal-E1001-p-6534.html"
  - title: "reTerminal E Series-documentatie"
    icon: "fas fa-book"
    description: "Officiële hardware- en softwaredocumentatie voor de E-serie."
    url: "https://wiki.seeedstudio.com/reterminal_e10xx_main_page/"
related:
  - seeed-reterminal-e1002
  - seeed-reterminal-e1003
  - seeed-reterminal-e1004
---
De Seeed Studio reTerminal E1001 is een 7,5-inch monochroom ePaper-terminal voor informatie die zichtbaar moet blijven terwijl het energieverbruik laag blijft. Het 800 × 480-scherm, de vier grijsniveaus en de ESP32-S3 maken hem geschikt voor kalenders, kamerstatus, herinneringen en Home Assistant-dashboards die periodiek worden bijgewerkt.

Het belangrijkste kenmerk is **gedeeltelijke verversing**. Anders dan de E1002 in kleur kan de E1001 delen van het scherm bijwerken. Daardoor is hij beter geschikt voor veranderende tekst en statuswaarden. Het blijft wel een ePaper-scherm en geen conventioneel scherm met een hoge verversingssnelheid: het is ontworpen voor geplande updates, niet voor animatie of voortdurende interactie.

## Wat het 7,5-inch monochrome scherm goed doet

De E1001 gebruikt een monochroom paneel van 7,5 inch met een resolutie van 800 × 480 en vier grijsniveaus. Deze combinatie is vooral geschikt voor duidelijke tekst, eenvoudige pictogrammen, schema's en statusinformatie, niet voor gedetailleerde foto's of interfaces die sterk op kleur steunen.

Typische projecten zijn:

- **Home Assistant-statusborden:** toon temperaturen, deurstatus, energieoverzichten en andere waarden die af en toe veranderen.
- **Kalenders en dagschema's:** houd afspraken, herinneringen en takenlijsten zichtbaar zonder voortdurend verlicht scherm.
- **Informatie voor ruimtes en werkplekken:** toon beschikbaarheid van vergaderruimtes, mededelingen, menu's of omgevingsmetingen.
- **Energiezuinige informatiepanelen:** geef inhoud weer die minuten of uren ongewijzigd kan blijven.

De vier grijsniveaus vormen een belangrijke ontwerpbeperking. Gebruik contrast, typografie, witruimte en eenvoudige symbolen om de visuele hiërarchie te bepalen in plaats van kleur of subtiele tinten.

## Gedeeltelijke verversing en updategedrag

Seeed vermeldt voor de E1001 een indicatieve verversingstijd van ongeveer 2–5 seconden. Gedeeltelijke verversing is het belangrijkste praktische voordeel ten opzichte van de E1002: een project kan veranderende delen bijwerken zonder dezelfde volledige kleurverversingscyclus.

Dat betekent niet dat elke update precies 2–5 seconden duurt. Het werkelijke gedrag hangt af van de inhoud, firmware, updatemodus en implementatie. Ontwerp de interface voor incidentele statuswijzigingen, niet voor snelle animatie of video.

Kies de E1001 wanneer leesbare monochrome informatie en snellere updates belangrijker zijn dan kleur. Als het project kleurenfoto's of visuele mededelingen nodig heeft en langzamere volledige updates kan verdragen, bekijk dan de [reTerminal E1002](/nl/products/seeed-reterminal-e1002/).

## ESPHome-configuratie voor de E1001

De E1001 kan via ESPHome met Home Assistant worden geïntegreerd. De E-Series Firmware Hub en de ESPHome-cookbook van Seeed bevatten modelspecifieke configuratiebronnen. Een praktische werkwijze:

1. Open de [Seeed reTerminal E Series-documentatie](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/) en kies de E1001-workflow.
2. Gebruik de firmware- en configuratieopties die voor de E1001 zijn gedocumenteerd en schakel de benodigde ingebouwde functies in.
3. Voeg de gegenereerde of aangepaste configuratie toe aan het ESPHome-dashboard in Home Assistant.
4. Begin met een eenvoudige schermindeling en een ruim update-interval; pas dit daarna aan de getoonde informatie en batterijvereisten aan.

De E1001 heeft **geen capacitief touchscreen**. Ontwerp de interface als informatiedisplay en gebruik alleen de ingebouwde bediening en randapparatuur die door de gekozen firmware worden ondersteund. Controleer vóór het flashen de actuele Seeed-cookbook op componentvereisten en configuratiewijzigingen.

Bronnen van de fabrikant:

- [reTerminal E Series Firmware Hub en modellenoverzicht](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/)
- [Officiële ESPHome-display-cookbook](https://wiki.seeedstudio.com/reterminal_e10xx_esphome/)
- [ESPHome-cookbook voor randapparatuur, batterij en laag verbruik](https://wiki.seeedstudio.com/reterminal_e10xx_with_esphome_advanced/)
- [Seeed Studio Arduino-handleiding](https://wiki.seeedstudio.com/reterminal_e10xx_with_arduino/)

## Batterijduur en praktische beperkingen

De E1001 bevat een batterij van 2000 mAh. Seeed noemt een batterijduur tot drie maanden, maar dit is een schatting van de fabrikant en geen gegarandeerde gebruiksduur. Verversingsfrequentie, Wi-Fi-activiteit, firmware, randapparatuur en gebruiksomstandigheden beïnvloeden het werkelijke verbruik.

Houd bij het plannen rekening met deze beperkingen:

- **Alleen monochroom:** het paneel heeft vier grijsniveaus en geen kleur.
- **Geen capacitieve touch:** niet geschikt wanneer gebruikers het scherm rechtstreeks moeten aanraken.
- **Matige updatesnelheid:** gedeeltelijke verversing is handig voor statuswijzigingen, maar het scherm is niet bedoeld voor animatie.
- **Dashboarddichtheid:** het 7,5-inch paneel van 800 × 480 kan krap worden met veel kleine widgets of lange labels.
- **Variabele batterijduur:** veel draadloze communicatie en schermupdates kunnen de gebruiksduur aanzienlijk verkorten.

## Is de reTerminal E1001 geschikt voor jouw project?

De E1001 is een sterke kandidaat wanneer een compact, goed leesbaar en energiezuinig informatiescherm met gedeeltelijke verversing prioriteit heeft. Hij past vooral bij tekstgerichte dashboards, kalenders, herinneringen en statusborden die periodiek veranderen.

Kies een ander model als de projecteisen anders zijn:

- Kies de **E1002** voor een compact Spectra 6-kleurenscherm en inhoud die niet vaak verandert.
- Kies de **E1003** voor een groter monochroom scherm met hogere resolutie en capacitieve touch.
- Kies de **E1004** voor een veel groter kleurenscherm.

Bekijk de [Embedded Nerd-vergelijking van de reTerminal E Series](/seeed-reterminal-e-series-comparison/) voor een vergelijking van schermgrootte, kleur, touch, verversing, batterij en softwarecompatibiliteit.

## Waar te koop

Controleer de officiële Seeed Studio-vermelding voor de actuele prijs, voorraad, verzendbestemming en inhoud van de verpakking.

[Koop de reTerminal E1001 bij Seeed Studio](/go/hardware/seeed-reterminal-e1001/)

## Ontdek de andere reTerminal E Series-modellen

- [reTerminal E1002](/nl/products/seeed-reterminal-e1002/) — 7,3-inch Spectra 6-kleurenePaper.
- [reTerminal E1003](/products/seeed-reterminal-e1003/) — 10,3-inch monochroom ePaper met capacitief touchscreen.
- [reTerminal E1004](/products/seeed-reterminal-e1004/) — 13,3-inch Spectra 6-kleurenePaper.

Bekijk de [volledige reTerminal E Series-vergelijking](/seeed-reterminal-e-series-comparison/) om te bepalen welk model het beste bij je project past.
