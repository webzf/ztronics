---
layout: product
lang: de
locale: de-DE
toc_label: Inhalt
internal_links: true
page_id: product-seeed-reterminal-e1002
translation_id: seeed-reterminal-e1002
available_languages: [en, de, es, fr, it, nl, pl, pt]
english_url: /products/seeed-reterminal-e1002/
title: "Seeed Studio reTerminal E1002: 7,3-Zoll-Farb-ePaper-Display"
product_verdict: "Ein kompaktes Farb-ePaper-Terminal für Grafiken, Hinweise und Dashboards, die nur gelegentlich aktualisiert werden. Spectra 6 ist der größte Vorteil; die ausschließliche Vollbildaktualisierung und fehlende Touch-Eingabe machen es jedoch weniger geeignet für interaktive oder häufig aktualisierte Dashboards."
editorial_review:
  rating: 8.3
  best_rating: 10
  worst_rating: 1
  author: "Embedded Nerd"
  summary: "Das reTerminal E1002 bringt ein 7,3-Zoll-E-Ink-Spectra-6-Farbdisplay mit 800 × 480 Pixeln auf eine ESP32-S3-Plattform mit 8 MB PSRAM, 32 MB Flash, Funkverbindungen und einem 2000-mAh-Akku. Es eignet sich für farbige Informationstafeln und fotobasierte Anzeigen. Die vollständige Aktualisierung dauert deutlich länger als bei monochromen Modellen mit Teilaktualisierung; Inhalte sollten daher nur gelegentlich wechseln."
  methodology: "Diese redaktionelle Bewertung basiert auf den veröffentlichten Spezifikationen von Seeed Studio, der Produktdokumentation und ESPHome-/Arduino-Ressourcen. Embedded Nerd hat den E1002 nicht physisch getestet. Die Bewertung berücksichtigt dokumentierte Hardwarefunktionen, den Nutzen des Farbdisplays, Integrationsressourcen und Aktualisierungseinschränkungen, nicht Labormessungen oder Langzeittests des Akkus."
  pros:
    - "7,3-Zoll-E-Ink-Spectra-6-Panel mit Farbdarstellung"
    - "ESP32-S3 mit 8 MB PSRAM und 32 MB Flash"
    - "Integrierter Akku und Funkverbindungen für energiesparende Displayprojekte"
    - "Geeignet für Bilderrahmen, visuelle Hinweise und Dashboards mit seltenen Aktualisierungen"
  cons:
    - "Keine Teilaktualisierung; vollständige Bildschirmaktualisierungen benötigen laut Seeed etwa 15–20 Sekunden"
    - "Kein kapazitiver Touchscreen für direkte Bedienung"
    - "Farb-ePaper eignet sich nicht für Animationen oder schnell wechselnde Dashboards"
    - "Die angegebene Akkulaufzeit von bis zu drei Monaten ist eine Hersteller-Schätzung und keine Garantie"
seo_title: "Seeed reTerminal E1002: Spectra-6-Farb-ePaper"
seo_description: "7,3-Zoll-Spectra-6-Farb-ePaper, ESP32-S3, Aktualisierungseinschränkungen, ESPHome-Einrichtung und Projektideen für den E1002."
product_id: seeed-reterminal-e1002
category: Displays
manufacturer: "Seeed Studio"
image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/25.jpg"
alt: "Seeed Studio reTerminal E1002 mit 7,3-Zoll-Farb-ePaper-Display"
excerpt: "Ein 7,3-Zoll-Spectra-6-Farb-ePaper-Terminal mit ESP32-S3 für digitale Bilderrahmen, visuelle Hinweise und gelegentlich aktualisierte Dashboards."
description: "Ein 7,3-Zoll-ESP32-S3-ePaper-Terminal mit Spectra-6-Farbdarstellung für Bilderrahmen, Hinweise und Dashboards mit seltenen Aktualisierungen."
permalink: /de/products/seeed-reterminal-e1002/
header:
  og_image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/25.jpg"
  og_image_alt: "Seeed Studio reTerminal E1002 mit 7,3-Zoll-Farb-ePaper-Display"
  teaser: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/25.jpg"
categories: [Displays, ESP32, ESP32-S3, ePaper, Home Assistant]
tags: [Seeed Studio, reTerminal E Series, ESP32-S3, ePaper, ESPHome, Home Assistant]
specifications:
  - name: Prozessor
    value: "ESP32-S3 mit 8 MB PSRAM"
  - name: Display
    value: "7,3-Zoll-E-Ink-Spectra-6-Farb-ePaper"
  - name: Auflösung
    value: "800 × 480"
  - name: Aktualisierung
    value: "Nur vollständige Aktualisierung; ungefähr 15–20 Sekunden"
  - name: Flash
    value: "32 MB"
  - name: Funk
    value: "2,4-GHz-WLAN und Bluetooth 5.0"
  - name: Akku
    value: "2000 mAh; laut Seeed bis zu 3 Monate"
links:
  - title: "Seeed Studio reTerminal E1002 Produktseite"
    icon: "fas fa-store"
    description: "Offizielles Angebot mit aktuellem Preis, Verfügbarkeit und Lieferumfang."
    url: "https://www.seeedstudio.com/reTerminal-E1002-p-6533.html"
  - title: "Dokumentation zur reTerminal E Series"
    icon: "fas fa-book"
    description: "Offizielle Hardware- und Softwaredokumentation der E-Serie."
    url: "https://wiki.seeedstudio.com/reterminal_e10xx_main_page/"
related: [seeed-reterminal-e1001, seeed-reterminal-e1003, seeed-reterminal-e1004]
---
Das **Seeed Studio reTerminal E1002** ist ein 7,3-Zoll-Farb-ePaper-Terminal auf Basis des ESP32-S3. Sein E-Ink-Spectra-6-Panel ist der Hauptgrund für die Wahl dieses Modells: Es kann Farbfotos, Grafiken, Rezepte, visuelle Hinweise und Dashboards darstellen, bei denen Farbe Informationen besser vermittelt.

Der entscheidende Kompromiss ist das Aktualisierungsverhalten. Der E1002 unterstützt **nur vollständige Bildschirmaktualisierungen** und keine Teilaktualisierung. Seeed nennt ungefähr 15–20 Sekunden pro Aktualisierung. Daher eignet sich dieses Modell besser für Inhalte, die sich gelegentlich ändern, als für schnell wechselnde Statusanzeigen oder interaktive Oberflächen.

## Was Spectra-6-Farbe in der Praxis bedeutet

Der E1002 verwendet ein 7,3-Zoll-E-Ink-Spectra-6-Display mit 800 × 480 Pixeln. Gegenüber einem monochromen Panel mit vier Graustufen eröffnet Farbe zusätzliche Möglichkeiten: Fotos, Illustrationen, Rezepte, Hinweise und Layouts, die Kategorien farblich unterscheiden.

Betrachte den E1002 als energiesparende visuelle Anzeige und nicht als herkömmliches Tablet oder Monitor. Farb-ePaper eignet sich für Bilder und Informationen, die längere Zeit sichtbar bleiben. Video, Animationen und schnelle Rückmeldungen sind nicht der vorgesehene Einsatzbereich.

Mögliche Projekte:
- **Digitaler Bilderrahmen:** Fotos oder Grafiken in geplanten Intervallen wechseln.
- **Visuelle Informationstafel:** Ankündigungen, Menüs, Erinnerungen oder Veranstaltungshinweise anzeigen.
- **Rezepte und Referenzkarten:** Zutaten, Schritte und Warnhinweise farblich unterscheiden.
- **Gelegentlich aktualisierte Dashboards:** Tagesübersichten, Zeitpläne oder Energieinformationen darstellen.
- **Lernanzeigen:** Diagramme, Karten und visuelle Inhalte ohne dauerhafte Hintergrundbeleuchtung präsentieren.

## Vollbildaktualisierung und Oberflächendesign

Seeed nennt für den E1002 eine ungefähre Vollbildaktualisierung von 15–20 Sekunden. Da keine Teilaktualisierung unterstützt wird, führt selbst die Änderung eines einzelnen Werts zu einer Aktualisierung des gesamten Displays.

Das hat direkte Folgen für die Gestaltung:
- Fasse Informationen auf stabilen Bildschirmen zusammen, statt Widgets ständig zu ändern.
- Vermeide Oberflächen, die sofortiges visuelles Feedback nach jeder Eingabe erwarten lassen.
- Plane Aktualisierungen für relevante Änderungen wie neue Hinweise, Bilder oder Tagesübersichten.
- Verzichte auf Animationen und schnell wechselnde Zähler.
- Berücksichtige den Aktualisierungszyklus bei der Planung von Home Assistant oder anderen Datenquellen.

Das tatsächliche Verhalten hängt von Inhalt, Firmware und Implementierung ab. Die veröffentlichte Zeit ist ein Planungswert und keine garantierte Ende-zu-Ende-Aktualisierungszeit.

Wenn schnellere Aktualisierungen und monochrome Lesbarkeit wichtiger sind als Farbe, kommt der [reTerminal E1001](/de/products/seeed-reterminal-e1001/) infrage. Für eine größere Farbfläche vergleiche den [reTerminal E1004](/de/products/seeed-reterminal-e1004/).

## ESPHome-Konfiguration für den E1002

Seeed führt den E1002 in den ESPHome-Ressourcen der reTerminal E Series. Er lässt sich über ESPHome mit Home Assistant verbinden. Wähle das Modell im Seeed Firmware Hub und aktiviere die benötigten integrierten Funktionen in der erzeugten Konfiguration.

Ein praktischer Ablauf:
1. Öffne die [Dokumentation zur reTerminal E Series](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/).
2. Wähle im Firmware-Hub den **reTerminal E1002**.
3. Aktiviere nur die für das Projekt benötigten Hardwarefunktionen und erzeuge die passende Konfiguration.
4. Füge sie zum ESPHome-Dashboard in Home Assistant hinzu.
5. Teste zunächst einen einfachen, weitgehend statischen Bildschirm.

Der E1002 besitzt **keinen kapazitiven Touchscreen**. Plane die Anzeige für Informationen und nutze die physischen Bedienelemente oder Peripherie, die von der gewählten Firmware unterstützt werden. Entwickle das Projekt nicht auf Grundlage von Touch-Eingaben auf dem Display.

Prüfe vor dem Flashen die aktuellen Ressourcen:
- [reTerminal E Series Firmware Hub und Modellübersicht](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/)
- [Offizielles ESPHome-Display-Kochbuch](https://wiki.seeedstudio.com/reterminal_e10xx_esphome/)
- [ESPHome-Anleitung für Peripherie, Akku und Energiesparen](https://wiki.seeedstudio.com/reterminal_e10xx_with_esphome_advanced/)
- [Seeed-Studio-Arduino-Anleitung](https://wiki.seeedstudio.com/reterminal_e10xx_with_arduino/)

## Farbeinschränkungen und Akkulaufzeit

Spectra 6 ist der Hauptgrund für den E1002, doch Farb-ePaper hat praktische Grenzen. Das Display erreicht weder Helligkeit und Sättigung noch Bewegungsdarstellung eines LCD- oder OLED-Displays. Wähle Bilder und Layouts passend zur Farbwiedergabe und zur vollständigen Aktualisierung.

Der E1002 besitzt einen 2000-mAh-Akku. Seeed nennt eine Laufzeit von bis zu drei Monaten; dies ist keine garantierte Laufzeit. Häufige Vollbildaktualisierungen, WLAN-Aktivität, Firmware und Peripherienutzung beeinflussen den Verbrauch. Bei häufig wechselnden Bildern sollte die maximale Herstellerangabe nicht vorausgesetzt werden.

Weitere Einschränkungen:
- **Keine Teilaktualisierung:** Jede Änderung aktualisiert den gesamten Bildschirm.
- **Langsame Aktualisierung:** Plane etwa 15–20 Sekunden für den vollständigen Zyklus ein.
- **Kein kapazitiver Touch:** Das Display ist keine Touch-Bedienfläche.
- **Nicht für Animationen:** Häufige Bildwechsel passen schlecht zu diesem Panel.
- **Farbe braucht passende Inhalte:** Besonders nützlich ist sie für Bilder, Diagramme und Hinweise, nicht zwingend für textlastige Statusanzeigen.

## Ist der reTerminal E1002 die richtige Wahl?

Wähle den E1002, wenn Farbe die dargestellten Informationen deutlich verbessert und Inhalte zwischen vollständigen Aktualisierungen längere Zeit unverändert bleiben können. Er eignet sich für Bilderrahmen, visuelle Informationstafeln, Rezeptanzeigen und Dashboards mit gelegentlichen Aktualisierungen.

Weniger geeignet ist er für häufige Änderungen, direkte Touch-Eingabe oder schnelle Interaktion. In solchen Fällen kann ein monochromes Modell mit Teilaktualisierung oder ein herkömmlicher Touchscreen besser passen.

Weitere Modelle:
- **E1001:** kompaktes monochromes Display mit Teilaktualisierung.
- **E1003:** großes monochromes Display mit kapazitivem Touch und Teilaktualisierung.
- **E1004:** deutlich größeres Spectra-6-Farbdisplay.

Der [Embedded-Nerd-Vergleich der reTerminal E Series](/de/seeed-reterminal-e-series-comparison/) stellt Displaygröße, Farbe, Touch, Aktualisierung, Akku und Softwarekompatibilität gegenüber.

## Bezugsquelle

Prüfe im offiziellen Seeed-Studio-Angebot den aktuellen Preis, Lagerbestand, Versand und Lieferumfang.

[reTerminal E1002 bei Seeed Studio kaufen](/go/hardware/seeed-reterminal-e1002/)

## Weitere Modelle der reTerminal E Series

- [reTerminal E1001](/de/products/seeed-reterminal-e1001/) – 7,5-Zoll-monochromes ePaper mit Teilaktualisierung.
- [reTerminal E1003](/de/products/seeed-reterminal-e1003/) – 10,3-Zoll-monochromes ePaper mit kapazitivem Touchscreen.
- [reTerminal E1004](/de/products/seeed-reterminal-e1004/) – 13,3-Zoll-Spectra-6-Farb-ePaper.

Siehe den [vollständigen Vergleich der reTerminal E Series](/de/seeed-reterminal-e-series-comparison/), um das passende Modell auszuwählen.
