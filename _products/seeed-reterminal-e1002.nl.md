---
layout: product
lang: nl
locale: nl-NL
toc_label: Inhoud
internal_links: true
page_id: product-seeed-reterminal-e1002
translation_id: seeed-reterminal-e1002
available_languages: [en, de, es, fr, it, nl, pl, pt]
english_url: /nl/products/seeed-reterminal-e1002/
title: "Seeed Studio reTerminal E1002: 7,3-inch Spectra 6-kleurenePaper-scherm"
product_verdict: "Een compacte ePaper-terminal in kleur voor afbeeldingen, mededelingen en dashboards die af en toe worden bijgewerkt. Spectra 6 is het belangrijkste pluspunt, maar volledige schermverversing en het ontbreken van touch maken hem minder geschikt voor interactieve of vaak bijgewerkte interfaces."
editorial_review:
  rating: 8.3
  best_rating: 10
  worst_rating: 1
  author: "Embedded Nerd"
  summary: "De reTerminal E1002 brengt een 7,3-inch E Ink Spectra 6-kleurenscherm van 800 × 480 naar een ESP32-S3-platform met 8 MB PSRAM, 32 MB Flash, draadloze connectiviteit en een batterij van 2000 mAh. Het is een aantrekkelijke keuze voor informatieborden in kleur en fotolijstachtige displays. De volledige verversingscyclus is veel trager dan bij monochrome modellen met gedeeltelijke verversing, dus de inhoud moet niet vaak veranderen."
  methodology: "Deze redactionele beoordeling is gebaseerd op de gepubliceerde specificaties van Seeed Studio, productdocumentatie en ESPHome/Arduino-bronnen. Embedded Nerd heeft de E1002 niet fysiek getest. De score weerspiegelt gedocumenteerde hardwaremogelijkheden, het nut van het kleurenscherm, integratiebronnen en verversingsbeperkingen, niet laboratoriummetingen of langdurige batterijtests."
  pros:
    - "7,3-inch E Ink Spectra 6-paneel met kleurweergave"
    - "ESP32-S3 met 8 MB PSRAM en 32 MB Flash"
    - "Geïntegreerde batterij en draadloze connectiviteit voor energiezuinige displayprojecten"
    - "Geschikt voor digitale fotolijsten, visuele mededelingen en dashboards met weinig updates"
  cons:
    - "Geen gedeeltelijke verversing; volledige schermupdates duren volgens Seeed ongeveer 15–20 seconden"
    - "Geen capacitief touchscreen voor directe bediening"
    - "De verversing van kleurenePaper is ongeschikt voor animatie of snel veranderende dashboards"
    - "De batterijduur tot drie maanden is een schatting van de fabrikant en geen gegarandeerde gebruiksduur"
seo_title: "Seeed reTerminal E1002: Spectra 6-kleurenePaper"
seo_description: "Ontdek het 7,3-inch Spectra 6-kleurenePaper-scherm, ESP32-S3-hardware, verversingsbeperkingen, ESPHome-configuratie en praktische E1002-projectideeën."
product_id: seeed-reterminal-e1002
category: Displays
manufacturer: "Seeed Studio"
image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/25.jpg"
alt: "Seeed Studio reTerminal E1002 met 7,3-inch kleurenePaper-scherm"
excerpt: "Een 7,3-inch ESP32-S3 ePaper-terminal met Spectra 6-kleur voor digitale fotolijsten, visuele mededelingen en dashboards die af en toe worden bijgewerkt."
description: "Een 7,3-inch Spectra 6-kleurenePaper-terminal met ESP32-S3 voor fotolijsten, mededelingen en dashboards met weinig updates."
permalink: /products/seeed-reterminal-e1002/
header:
  og_image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/25.jpg"
  og_image_alt: "Seeed Studio reTerminal E1002 met 7,3-inch kleurenePaper-scherm"
  teaser: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/25.jpg"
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
    value: "7,3-inch E Ink Spectra 6-kleurenePaper"
  - name: "Resolutie"
    value: "800 × 480"
  - name: "Verversing"
    value: "Alleen volledige verversing; ongeveer 15–20 seconden"
  - name: "Flash"
    value: "32 MB"
  - name: "Draadloos"
    value: "2,4GHz Wi-Fi en Bluetooth 5.0"
  - name: "Batterij"
    value: "2000 mAh; tot 3 maanden volgens Seeed"
links:
  - title: "Seeed Studio reTerminal E1002-productpagina"
    icon: "fas fa-store"
    description: "Officiële productvermelding, actuele prijs, beschikbaarheid en inhoud van de verpakking."
    url: "https://www.seeedstudio.com/reTerminal-E1002-p-6533.html"
  - title: "reTerminal E Series-documentatie"
    icon: "fas fa-book"
    description: "Officiële hardware- en softwaredocumentatie voor de E-serie."
    url: "https://wiki.seeedstudio.com/reterminal_e10xx_main_page/"
related:
  - seeed-reterminal-e1001
  - seeed-reterminal-e1003
  - seeed-reterminal-e1004
---
De Seeed Studio reTerminal E1002 is een 7,3-inch ePaper-terminal in kleur op basis van een ESP32-S3. Het E Ink Spectra 6-paneel is de reden om dit model te kiezen: het kan kleurenfoto's, illustraties, recepten, visuele mededelingen en dashboards weergeven waarin kleur helpt om informatie over te brengen.

De belangrijkste afweging is het verversingsgedrag. De E1002 ondersteunt **alleen volledige schermverversing** en heeft geen gedeeltelijke verversing. Seeed vermeldt een indicatieve verversingstijd van 15–20 seconden. Daardoor is dit model geschikter voor inhoud die af en toe verandert dan voor voortdurend bijgewerkte statuspanelen of interactieve interfaces.

## Wat Spectra 6-kleur in de praktijk betekent

De E1002 gebruikt een 7,3-inch E Ink Spectra 6-scherm met een resolutie van 800 × 480. Vergeleken met een monochroom paneel met vier grijsniveaus biedt kleur meer visuele mogelijkheden: foto's, illustraties, recepten, mededelingen en indelingen waarin kleur categorieën van elkaar scheidt.

Beschouw de E1002 als een energiezuinig visueel canvas, niet als een gewone tablet of monitor. KleurenePaper is geschikt voor afbeeldingen en informatie die enige tijd op het scherm kunnen blijven staan; het is niet ontworpen voor video, animatie of snelle feedback.

Geschikte projectideeën:

- **Digitale fotolijst:** wissel foto's of illustraties op geplande tijdstippen.
- **Visueel mededelingenbord:** toon aankondigingen, menu's, herinneringen of evenementinformatie.
- **Recepten en referentiekaarten:** gebruik kleur om ingrediënten, stappen en waarschuwingen te onderscheiden.
- **Dashboards met incidentele updates:** toon dagelijkse overzichten, schema's of energiegegevens die niet voortdurend hoeven te worden ververst.
- **Educatieve displays:** presenteer diagrammen, kaarten en visueel materiaal zonder voortdurende achtergrondverlichting.

## Volledige schermverversing en interfaceontwerp

Seeed vermeldt voor de E1002 een volledige verversingstijd van ongeveer 15–20 seconden. Het paneel ondersteunt geen gedeeltelijke verversing, dus zelfs het wijzigen van één waarde vereist een volledige schermupdate.

Dit heeft directe gevolgen voor het ontwerp van de interface:

- Groepeer informatie in stabiele schermen in plaats van widgets voortdurend te wijzigen.
- Vermijd ontwerpen die onmiddellijke feedback na elke interactie suggereren.
- Plan updates rond betekenisvolle wijzigingen, zoals een nieuwe mededeling, afbeelding of dagsamenvatting.
- Gebruik geen animaties of snel veranderende tellers.
- Houd rekening met de verversingscyclus wanneer je bepaalt hoe vaak Home Assistant of een andere bron nieuwe inhoud verstuurt.

Het werkelijke verversingsgedrag hangt af van de inhoud, firmware en implementatie. De gepubliceerde waarde is nuttig voor de planning, maar is geen gegarandeerde totale updatetijd.

Als snellere updates en monochrome leesbaarheid belangrijker zijn dan kleur, bekijk dan de [reTerminal E1001](/nl/products/seeed-reterminal-e1001/). Als het project een groter kleurenscherm nodig heeft, vergelijk dan de [reTerminal E1004](/products/seeed-reterminal-e1004/).

## ESPHome-configuratie voor de E1002

Seeed neemt de E1002 op in de ESPHome-bronnen voor de reTerminal E-serie. Het apparaat kan via ESPHome met Home Assistant worden verbonden. Selecteer het model in de Seeed Firmware Hub en schakel de benodigde ingebouwde functies in de gegenereerde configuratie in.

Praktische configuratiestappen:

1. Open de [Seeed reTerminal E Series-documentatie](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/).
2. Selecteer **reTerminal E1002** in de Firmware Hub-workflow voor de E-serie.
3. Schakel alleen de hardwarefuncties in die het project nodig heeft en genereer de bijbehorende configuratie.
4. Voeg de configuratie toe aan het ESPHome-dashboard in Home Assistant.
5. Test eerst een eenvoudig, grotendeels statisch scherm voordat je geplande afbeeldings- of dashboardupdates toevoegt.

De E1002 heeft **geen capacitief touchscreen**. Ontwerp hem voor het weergeven van informatie en gebruik de fysieke bediening of randapparatuur die door de gekozen firmware wordt ondersteund; baseer het project niet op aanraking van het scherm.

Controleer vóór het flashen de nieuwste Seeed-cookbook op firmware- en componentvereisten:

- [reTerminal E Series Firmware Hub en modellenoverzicht](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/)
- [Officiële ESPHome-display-cookbook](https://wiki.seeedstudio.com/reterminal_e10xx_esphome/)
- [ESPHome-cookbook voor randapparatuur, batterij en laag verbruik](https://wiki.seeedstudio.com/reterminal_e10xx_with_esphome_advanced/)
- [Seeed Studio Arduino-handleiding](https://wiki.seeedstudio.com/reterminal_e10xx_with_arduino/)

## Kleurbeperkingen en verwachtingen voor de batterij

Spectra 6 is de belangrijkste reden om de E1002 te kiezen, maar kleurenePaper heeft praktische beperkingen. Het scherm is niet bedoeld voor bewegende beelden of voortdurend veranderende inhoud. Het kleurenpalet en het verversingsgedrag vragen om ontwerpen die zijn afgestemd op statische afbeeldingen en geplande updates.

De ingebouwde batterij heeft een capaciteit van 2000 mAh. Seeed vermeldt een gebruiksduur tot drie maanden, maar dit is een schatting van de fabrikant en geen garantie. De updatefrequentie, Wi-Fi, firmware, randapparatuur en gebruiksomstandigheden beïnvloeden het werkelijke verbruik.

Houd rekening met deze punten:

- **Volledige verversing:** elke wijziging werkt het volledige scherm bij.
- **Geen capacitieve touch:** het is geen tablet of aanraakpaneel.
- **Geen animaties:** het scherm is niet geschikt voor video, animatie of snel veranderende tellers.
- **Inhoud ontwerpen voor kleur:** gebruik kleur en compositie om informatie begrijpelijk te maken.
- **Variabele batterijduur:** frequente updates en draadloze activiteit kunnen de gebruiksduur verkorten.

## Is de reTerminal E1002 geschikt voor jouw project?

De E1002 is een goede keuze als je een kleurenePaper-display zoekt voor afbeeldingen, illustraties, mededelingen en informatie die niet vaak verandert. Hij is vooral geschikt voor digitale fotolijsten, visuele informatieborden, recepten en dashboards met periodieke overzichten.

Kies een ander model als:

- Kies de **E1001** voor een monochroom scherm met gedeeltelijke verversing en snellere updates.
- Kies de **E1003** voor een groter monochroom scherm met hogere resolutie en capacitieve touch.
- Kies de **E1004** voor een veel groter Spectra 6-kleurenscherm.

Bekijk de [Embedded Nerd-vergelijking van de reTerminal E Series](/seeed-reterminal-e-series-comparison/) voor een vergelijking van schermgrootte, kleur, touch, verversing, batterij en softwarecompatibiliteit.

## Waar te koop

Controleer de officiële Seeed Studio-vermelding voor de actuele prijs, voorraad, verzendbestemming en inhoud van de verpakking.

[Koop de reTerminal E1002 bij Seeed Studio](/go/hardware/seeed-reterminal-e1002/)

## Ontdek de andere reTerminal E Series-modellen

- [reTerminal E1001](/nl/products/seeed-reterminal-e1001/) — 7,5-inch monochroom ePaper met gedeeltelijke verversing.
- [reTerminal E1003](/products/seeed-reterminal-e1003/) — 10,3-inch monochroom ePaper met capacitief touchscreen.
- [reTerminal E1004](/products/seeed-reterminal-e1004/) — 13,3-inch Spectra 6-kleurenePaper.

Bekijk de [volledige reTerminal E Series-vergelijking](/seeed-reterminal-e-series-comparison/) om te bepalen welk model het beste bij je project past.
