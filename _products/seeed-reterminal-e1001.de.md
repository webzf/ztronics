---
layout: product
lang: de
locale: de-DE
toc_label: Inhalt
internal_links: true
page_id: product-seeed-reterminal-e1001
translation_id: seeed-reterminal-e1001
available_languages: [en, de, es, fr, it, nl, pl, pt]
english_url: /products/seeed-reterminal-e1001/
title: "Seeed Studio reTerminal E1001: 7,5-Zoll-monochromes ePaper-Display"
product_verdict: "Ein praktisches monochromes 7,5-Zoll-ePaper-Terminal für energiesparende Dashboards und Informationstafeln. Die Teilaktualisierung ermöglicht schnellere Änderungen als beim Farbmodell E1002; vier Graustufen und der fehlende Touchscreen schränken jedoch die interaktive Nutzung ein."
editorial_review:
  rating: 8.6
  best_rating: 10
  worst_rating: 1
  author: "Embedded Nerd"
  summary: "Das reTerminal E1001 kombiniert ein monochromes 7,5-Zoll-ePaper-Panel mit 800 × 480 Pixeln mit ESP32-S3, 8 MB PSRAM, 32 MB Flash, WLAN, Bluetooth und einem 2000-mAh-Akku. Die Teilaktualisierung ist der wichtigste Vorteil für Statusanzeigen und regelmäßig aktualisierte Home-Assistant-Dashboards. Das Display ist praktisch, besitzt aber keinen kapazitiven Touchscreen und bietet nur vier Graustufen."
  methodology: "Diese redaktionelle Bewertung basiert auf den veröffentlichten Spezifikationen von Seeed Studio, der Produktdokumentation und ESPHome-/Arduino-Ressourcen. Embedded Nerd hat den E1001 nicht physisch getestet. Die Bewertung berücksichtigt dokumentierte Hardwarefunktionen, Integrationsressourcen und bekannte Einschränkungen, nicht Labormessungen oder Langzeittests des Akkus."
  pros:
    - "Monochromes 7,5-Zoll-ePaper-Display mit 800 × 480 Pixeln für gut lesbare Informationstafeln"
    - "Teilaktualisierung ermöglicht schnellere Änderungen als bei den Farbmodellen E1002 und E1004"
    - "ESP32-S3, 32 MB Flash, 8 MB PSRAM, WLAN und Bluetooth in einem integrierten Terminal"
    - "Seeed bietet ESPHome- und Arduino-Dokumentation für die E-Serie"
  cons:
    - "Kein kapazitiver Touchscreen und daher kein direktes Touch-Bedienfeld"
    - "Vier Graustufen bieten weniger Abstufungen als die 16 Stufen des E1003"
    - "Die angegebene Akkulaufzeit von bis zu drei Monaten ist eine nutzungsabhängige Herstellerangabe"
    - "Das kleinere 7,5-Zoll-Panel kann bei komplexen Dashboards einschränkend sein"
seo_title: "Seeed reTerminal E1001: monochromes ePaper und ESPHome"
seo_description: "Monochromes 7,5-Zoll-ePaper mit ESP32-S3, Teilaktualisierung und geringem Stromverbrauch. Technische Daten, ESPHome-Einrichtung und Projektideen."
product_id: seeed-reterminal-e1001
category: Displays
manufacturer: "Seeed Studio"
image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/24.jpg"
alt: "Seeed Studio reTerminal E1001 mit monochromem 7,5-Zoll-ePaper-Display"
excerpt: "Monochromes 7,5-Zoll-ESP32-S3-ePaper-Terminal mit vier Graustufen und Teilaktualisierung für Informationstafeln, Kalender und energiesparende Dashboards."
description: "Monochromes 7,5-Zoll-ESP32-S3-ePaper-Terminal mit vier Graustufen, Teilaktualisierung und energiesparendem Betrieb für Informationsanzeigen."
permalink: /de/products/seeed-reterminal-e1001/
header:
  og_image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/24.jpg"
  og_image_alt: "Seeed Studio reTerminal E1001 mit monochromem 7,5-Zoll-ePaper-Display"
  teaser: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/24.jpg"
categories: [Displays, ESP32, ESP32-S3, ePaper, Home Assistant]
tags: [Seeed Studio, reTerminal E Series, ESP32-S3, ePaper, ESPHome, Home Assistant]
specifications:
  - name: Prozessor
    value: "ESP32-S3 mit 8 MB PSRAM"
  - name: Display
    value: "7,5-Zoll-monochromes ePaper"
  - name: Auflösung
    value: "800 × 480"
  - name: Graustufen
    value: "4 Stufen"
  - name: Aktualisierung
    value: "Teilaktualisierung; ungefähr 2–5 Sekunden"
  - name: Flash
    value: "32 MB"
  - name: Funk
    value: "2,4-GHz-WLAN und Bluetooth 5.0"
  - name: Akku
    value: "2000 mAh; laut Seeed bis zu 3 Monate"
links:
  - title: "Seeed Studio reTerminal E1001 Produktseite"
    icon: "fas fa-store"
    description: "Offizielles Angebot mit aktuellem Preis, Verfügbarkeit und Lieferumfang."
    url: "https://www.seeedstudio.com/reTerminal-E1001-p-6534.html"
  - title: "Dokumentation zur reTerminal E Series"
    icon: "fas fa-book"
    description: "Offizielle Hardware- und Softwaredokumentation der E-Serie."
    url: "https://wiki.seeedstudio.com/reterminal_e10xx_main_page/"
related: [seeed-reterminal-e1002, seeed-reterminal-e1003, seeed-reterminal-e1004]
---
Das **Seeed Studio reTerminal E1001** ist ein monochromes 7,5-Zoll-ePaper-Terminal für Informationen, die bei geringem Stromverbrauch dauerhaft sichtbar bleiben sollen. Sein 800 × 480 Pixel großes Display, vier Graustufen und der ESP32-S3 machen es zu einer praktischen Lösung für Kalender, Raumstatus, Erinnerungen und Home-Assistant-Dashboards mit regelmäßigen Aktualisierungen.

Das entscheidende Merkmal ist die **Teilaktualisierung**. Anders als das Farbmodell E1002, das nur den gesamten Bildschirm aktualisiert, kann der E1001 einzelne Displaybereiche ändern. Damit eignet er sich besser für wechselnde Texte und Statuswerte. Es bleibt jedoch ein ePaper-Display und kein Bildschirm mit hoher Bildwiederholrate: Es ist für gezielte Aktualisierungen und nicht für Animationen oder kontinuierliche Interaktion gedacht.

## Was das monochrome 7,5-Zoll-Display gut kann

Der E1001 verwendet ein monochromes 7,5-Zoll-Panel mit 800 × 480 Pixeln und vier Graustufen. Diese Kombination eignet sich für gut lesbaren Text, einfache Symbole, Zeitpläne und Statusinformationen, weniger für detailreiche Fotos oder farbcodierte Oberflächen.

Typische Projekte sind Home-Assistant-Statusanzeigen für Temperatur, Türen und Energieverbrauch, Kalender und Tagespläne, Raum- und Arbeitsplatzinformationen sowie energiesparende Informationstafeln. Die vier Graustufen sind eine wichtige Designgrenze: Nutze Kontrast, Typografie, Abstände und klare Symbole statt Farbe oder feiner Schattierungen.

## Teilaktualisierung und Aktualisierungsverhalten

Seeed nennt für den E1001 eine ungefähre Aktualisierungszeit von 2–5 Sekunden. Die Teilaktualisierung ist sein wichtigster praktischer Vorteil gegenüber dem E1002: Wechselnde Bereiche können aktualisiert werden, ohne denselben vollständigen Farb-Refresh auszulösen.

Nicht jede Aktualisierung dauert exakt 2–5 Sekunden. Das tatsächliche Verhalten hängt von Inhalt, Firmware, Aktualisierungsmodus und Implementierung ab. Plane die Oberfläche für gelegentliche Statusänderungen, nicht für schnelle Animationen oder Videos.

Wähle den E1001, wenn gut lesbare monochrome Informationen und schnellere Aktualisierungen wichtiger sind als Farbe. Für Farbfotos und visuelle Hinweise mit langsameren vollständigen Aktualisierungen eignet sich der [reTerminal E1002](/de/products/seeed-reterminal-e1002/).

## ESPHome-Konfiguration für den E1001

Der E1001 lässt sich über ESPHome in Home Assistant integrieren. Seeeds E-Series Firmware Hub und ESPHome-Kochbuch enthalten modellspezifische Einrichtungsressourcen. Ein sinnvoller Ablauf:

1. Öffne die [Dokumentation zur reTerminal E Series](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/) und wähle den E1001.
2. Nutze die dokumentierten Firmware- und Konfigurationsoptionen sowie die für das Projekt benötigten integrierten Funktionen.
3. Füge die erzeugte oder angepasste Konfiguration zum ESPHome-Dashboard in Home Assistant hinzu.
4. Beginne mit einem einfachen Layout und einem vorsichtigen Aktualisierungsintervall.

Der E1001 besitzt **keinen kapazitiven Touchscreen**. Gestalte ihn als Informationsdisplay und verwende nur die Bedienelemente und Peripherie, die von der gewählten Firmware unterstützt werden. Prüfe vor dem Flashen die aktuellen Anforderungen und Konfigurationsänderungen im Seeed-Kochbuch.

Herstellerressourcen:
- [reTerminal E Series Firmware Hub und Modellübersicht](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/)
- [Offizielles ESPHome-Display-Kochbuch](https://wiki.seeedstudio.com/reterminal_e10xx_esphome/)
- [ESPHome-Anleitung für Peripherie, Akku und Energiesparen](https://wiki.seeedstudio.com/reterminal_e10xx_with_esphome_advanced/)
- [Seeed-Studio-Arduino-Anleitung](https://wiki.seeedstudio.com/reterminal_e10xx_with_arduino/)

## Akkulaufzeit und praktische Einschränkungen

Der E1001 besitzt einen 2000-mAh-Akku. Seeed gibt eine Laufzeit von bis zu drei Monaten an; dies ist eine Hersteller-Schätzung und keine Garantie. Aktualisierungshäufigkeit, WLAN-Aktivität, Firmware, Peripherienutzung und Betriebsbedingungen beeinflussen den tatsächlichen Verbrauch.

Beachte folgende Einschränkungen:
- **Nur monochrom:** Das Panel bietet vier Graustufen und keine Vollfarbe.
- **Kein kapazitiver Touch:** Eine direkte Bedienung durch Berühren des Displays ist nicht möglich.
- **Moderate Aktualisierung:** Teilaktualisierung hilft bei Statusänderungen, ist aber nicht für Animationen gedacht.
- **Begrenzte Dashboard-Dichte:** 7,5 Zoll und 800 × 480 Pixel können bei vielen kleinen Widgets oder langen Beschriftungen einschränkend sein.
- **Akkulaufzeit variiert:** Häufige Funkkommunikation und Displayaktualisierungen können die Laufzeit deutlich verkürzen.

## Ist der reTerminal E1001 die richtige Wahl?

Der E1001 eignet sich, wenn ein kompaktes, gut lesbares und energiesparendes Informationsdisplay mit Teilaktualisierung gefragt ist. Besonders passend ist er für textlastige Dashboards, Kalender, Erinnerungen und Statusanzeigen, die sich regelmäßig ändern.

Andere Modelle sind sinnvoll, wenn:
- **E1002:** kompaktes Spectra-6-Farbdisplay für selten wechselnde Inhalte.
- **E1003:** größeres, hochauflösendes monochromes Display mit kapazitivem Touch.
- **E1004:** deutlich größeres Farbdisplay.

Der [Embedded-Nerd-Vergleich der reTerminal E Series](/de/seeed-reterminal-e-series-comparison/) vergleicht Displaygröße, Farbe, Touch, Aktualisierung, Akku und Softwarekompatibilität.

## Bezugsquelle

Prüfe im offiziellen Seeed-Studio-Angebot den aktuellen Preis, Lagerbestand, Versand und Lieferumfang.

[reTerminal E1001 bei Seeed Studio kaufen](/go/hardware/seeed-reterminal-e1001/)

## Weitere Modelle der reTerminal E Series

- [reTerminal E1002](/de/products/seeed-reterminal-e1002/) – 7,3-Zoll-Spectra-6-Farb-ePaper.
- [reTerminal E1003](/de/products/seeed-reterminal-e1003/) – 10,3-Zoll-monochromes ePaper mit kapazitivem Touchscreen.
- [reTerminal E1004](/de/products/seeed-reterminal-e1004/) – 13,3-Zoll-Spectra-6-Farb-ePaper.

Siehe den [vollständigen Vergleich der reTerminal E Series](/de/seeed-reterminal-e-series-comparison/), um das passende Modell auszuwählen.
