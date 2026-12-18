---
layout: product
lang: pl
locale: pl-PL
toc_label: Spis treści
internal_links: true
page_id: product-seeed-reterminal-e1002
translation_id: seeed-reterminal-e1002
available_languages: [en, de, es, fr, it, nl, pl, pt]
english_url: /pl/products/seeed-reterminal-e1002/
title: "Seeed Studio reTerminal E1002: 7,3-calowy kolorowy wyświetlacz ePaper Spectra 6"
product_verdict: "Kompaktowy, kolorowy terminal ePaper do zdjęć, komunikatów i pulpitów aktualizowanych od czasu do czasu. Spectra 6 to jego główna zaleta, ale odświeżanie całego ekranu i brak dotyku ograniczają zastosowanie w interaktywnych interfejsach i często aktualizowanych pulpitach."
editorial_review:
  rating: 8.3
  best_rating: 10
  worst_rating: 1
  author: "Embedded Nerd"
  summary: "reTerminal E1002 łączy 7,3-calowy kolorowy wyświetlacz E Ink Spectra 6 o rozdzielczości 800 × 480 z platformą ESP32-S3, 8 MB PSRAM, 32 MB Flash, łącznością bezprzewodową i akumulatorem 2000 mAh. To interesujący wybór do kolorowych tablic informacyjnych i ekranów przypominających cyfrowe ramki na zdjęcia. Pełny cykl odświeżania jest znacznie wolniejszy niż w monochromatycznych modelach z odświeżaniem częściowym, dlatego wyświetlane treści powinny zmieniać się rzadko."
  methodology: "Ta ocena redakcyjna opiera się na opublikowanych specyfikacjach Seeed Studio, dokumentacji produktu oraz materiałach ESPHome/Arduino. Embedded Nerd nie testował fizycznie modelu E1002. Ocena odzwierciedla udokumentowane możliwości sprzętu, użyteczność kolorowego ekranu, zasoby integracyjne i ograniczenia odświeżania, a nie pomiary laboratoryjne ani długoterminowe testy akumulatora."
  pros:
    - "7,3-calowy panel E Ink Spectra 6 zapewniający obraz w pełnym kolorze"
    - "ESP32-S3 z 8 MB PSRAM i 32 MB Flash"
    - "Zintegrowany akumulator i łączność bezprzewodowa do energooszczędnych projektów wyświetlaczy"
    - "Odpowiedni do cyfrowych ramek na zdjęcia, komunikatów wizualnych i pulpitów aktualizowanych rzadko"
  cons:
    - "Brak odświeżania częściowego; według dokumentacji Seeed pełna aktualizacja ekranu trwa około 15–20 sekund"
    - "Brak pojemnościowego ekranu dotykowego do bezpośredniej obsługi"
    - "Odświeżanie kolorowego ePaper nie nadaje się do animacji ani szybko zmieniających się pulpitów"
    - "Deklarowany czas pracy do trzech miesięcy to szacunek producenta, a nie gwarantowany wynik"
seo_title: "Seeed reTerminal E1002: kolorowy ePaper Spectra 6"
seo_description: "Poznaj 7,3-calowy kolorowy wyświetlacz ePaper Spectra 6, platformę ESP32-S3, ograniczenia odświeżania, konfigurację ESPHome i pomysły na projekty E1002."
product_id: seeed-reterminal-e1002
category: Displays
manufacturer: "Seeed Studio"
image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/25.jpg"
alt: "Seeed Studio reTerminal E1002 z 7,3-calowym kolorowym wyświetlaczem ePaper"
excerpt: "7,3-calowy kolorowy terminal ePaper ESP32-S3 z technologią Spectra 6 do ramek cyfrowych, komunikatów wizualnych i pulpitów aktualizowanych okazjonalnie."
description: "7,3-calowy kolorowy terminal ePaper Spectra 6 z ESP32-S3 do ramek na zdjęcia, komunikatów i pulpitów z rzadkimi aktualizacjami."
permalink: /products/seeed-reterminal-e1002/
header:
  og_image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/25.jpg"
  og_image_alt: "Seeed Studio reTerminal E1002 z 7,3-calowym kolorowym wyświetlaczem ePaper"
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
  - name: "Procesor"
    value: "ESP32-S3 z 8 MB PSRAM"
  - name: "Wyświetlacz"
    value: "7,3-calowy kolorowy ePaper E Ink Spectra 6"
  - name: "Rozdzielczość"
    value: "800 × 480"
  - name: "Odświeżanie"
    value: "Tylko pełne odświeżanie; około 15–20 sekund"
  - name: "Flash"
    value: "32 MB"
  - name: "Łączność bezprzewodowa"
    value: "Wi-Fi 2,4 GHz i Bluetooth 5.0"
  - name: "Akumulator"
    value: "2000 mAh; do 3 miesięcy według deklaracji Seeed"
links:
  - title: "Strona produktu Seeed Studio reTerminal E1002"
    icon: "fas fa-store"
    description: "Oficjalna oferta produktu, aktualna cena, dostępność i zawartość zestawu."
    url: "https://www.seeedstudio.com/reTerminal-E1002-p-6533.html"
  - title: "Dokumentacja reTerminal E Series"
    icon: "fas fa-book"
    description: "Oficjalna dokumentacja sprzętu i oprogramowania serii E."
    url: "https://wiki.seeedstudio.com/reterminal_e10xx_main_page/"
related:
  - seeed-reterminal-e1001
  - seeed-reterminal-e1003
  - seeed-reterminal-e1004
---
Seeed Studio reTerminal E1002 to 7,3-calowy kolorowy terminal ePaper oparty na ESP32-S3. Najważniejszym powodem wyboru tego modelu jest panel E Ink Spectra 6, który pozwala wyświetlać kolorowe fotografie, ilustracje, przepisy, komunikaty wizualne i pulpity, w których kolor pomaga przekazywać informacje.

Głównym kompromisem jest sposób odświeżania. E1002 obsługuje **wyłącznie odświeżanie całego ekranu** i nie ma funkcji odświeżania częściowego. Seeed podaje orientacyjny czas 15–20 sekund, dlatego model lepiej nadaje się do treści zmieniających się sporadycznie niż do często aktualizowanych tablic statusu lub interaktywnych interfejsów.

## Co w praktyce oznacza kolor Spectra 6

E1002 wykorzystuje 7,3-calowy wyświetlacz E Ink Spectra 6 o rozdzielczości 800 × 480. W porównaniu z monochromatycznym panelem oferującym cztery poziomy szarości kolor zapewnia więcej możliwości wizualnych: fotografie, ilustracje, przepisy, komunikaty i układy, w których barwy rozdzielają kategorie.

Najlepiej traktować E1002 jako energooszczędne płótno do prezentacji treści, a nie zwykły tablet czy monitor. Kolorowy ePaper sprawdza się przy obrazach i informacjach, które mogą pozostać na ekranie przez pewien czas; nie jest przeznaczony do wideo, animacji ani szybkiej reakcji.

Przykładowe zastosowania:

- **Cyfrowa ramka na zdjęcia:** zmieniaj fotografie lub ilustracje w zaplanowanych odstępach czasu.
- **Wizualna tablica ogłoszeń:** wyświetlaj komunikaty, menu, przypomnienia lub informacje o wydarzeniach.
- **Przepisy i karty informacyjne:** używaj kolorów do rozróżniania składników, etapów i ostrzeżeń.
- **Pulpity aktualizowane okazjonalnie:** pokazuj dzienne podsumowania, harmonogramy lub informacje o energii, które nie wymagają ciągłego odświeżania.
- **Wyświetlacze edukacyjne:** prezentuj diagramy, mapy i materiały wizualne bez ciągłego podświetlenia.

## Pełne odświeżanie ekranu i projektowanie interfejsu

Seeed podaje orientacyjny czas pełnego odświeżenia E1002 wynoszący około 15–20 sekund. Panel nie obsługuje odświeżania częściowego, więc nawet zmiana jednej wartości wymaga odświeżenia całego ekranu.

Ma to bezpośredni wpływ na projekt interfejsu:

- Grupuj informacje na stabilnych ekranach zamiast często zmieniać pojedyncze widżety.
- Unikaj projektów sugerujących natychmiastową reakcję po każdej interakcji.
- Planuj aktualizacje w związku z istotnymi zmianami, takimi jak nowy komunikat, obraz lub dzienne podsumowanie.
- Nie stosuj animacji ani szybko zmieniających się liczników.
- Uwzględnij cykl odświeżania, określając, jak często Home Assistant lub inne źródło ma wysyłać nowe treści.

Rzeczywiste zachowanie zależy od treści, firmware'u i implementacji. Podana wartość pomaga w planowaniu, ale nie gwarantuje całkowitego czasu aktualizacji aplikacji.

Jeśli ważniejsze są szybsze aktualizacje i czytelność monochromatyczna, rozważ [reTerminal E1001](/pl/products/seeed-reterminal-e1001/). Jeśli projekt wymaga większej kolorowej powierzchni, porównaj [reTerminal E1004](/products/seeed-reterminal-e1004/).

## Konfiguracja ESPHome dla E1002

Seeed uwzględnia E1002 w materiałach ESPHome dla serii reTerminal E. Urządzenie można połączyć z Home Assistant przez ESPHome, wybierając model w Seeed Firmware Hub i włączając potrzebne funkcje sprzętowe w wygenerowanej konfiguracji.

Praktyczna kolejność konfiguracji:

1. Otwórz [dokumentację Seeed reTerminal E Series](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/).
2. Wybierz **reTerminal E1002** w procedurze Firmware Hub dla serii E.
3. Włącz tylko funkcje sprzętowe wymagane przez projekt i wygeneruj odpowiednią konfigurację.
4. Dodaj konfigurację do panelu ESPHome w Home Assistant.
5. Najpierw przetestuj prosty, w większości statyczny ekran, a dopiero później dodaj zaplanowane aktualizacje obrazów lub pulpitu.

E1002 **nie ma pojemnościowego ekranu dotykowego**. Projektuj go jako wyświetlacz informacji i korzystaj z fizycznych przycisków lub urządzeń peryferyjnych obsługiwanych przez wybrany firmware; nie opieraj projektu na dotykaniu ekranu.

Przed wgraniem firmware'u sprawdź najnowszy poradnik Seeed dotyczący wymagań firmware'u i komponentów:

- [Firmware Hub reTerminal E Series i przegląd modeli](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/)
- [Oficjalny poradnik ESPHome dla wyświetlacza](https://wiki.seeedstudio.com/reterminal_e10xx_esphome/)
- [Poradnik ESPHome: urządzenia peryferyjne, akumulator i niski pobór energii](https://wiki.seeedstudio.com/reterminal_e10xx_with_esphome_advanced/)
- [Przewodnik Seeed Studio dla Arduino](https://wiki.seeedstudio.com/reterminal_e10xx_with_arduino/)

## Ograniczenia kolorów i oczekiwana praca akumulatora

Spectra 6 to główny powód wyboru E1002, ale kolorowy ePaper ma praktyczne ograniczenia. Ekran nie jest przeznaczony do wyświetlania ruchomych obrazów ani treści zmieniających się bez przerwy. Paleta barw i sposób odświeżania wymagają projektowania pod kątem statycznych obrazów i zaplanowanych aktualizacji.

Wbudowany akumulator ma pojemność 2000 mAh. Seeed deklaruje czas pracy do trzech miesięcy, ale jest to szacunek producenta, a nie gwarancja. Częstotliwość aktualizacji, Wi-Fi, firmware, urządzenia peryferyjne i warunki pracy wpływają na rzeczywiste zużycie energii.

Przed wyborem uwzględnij następujące kwestie:

- **Pełne odświeżanie:** każda zmiana aktualizuje cały ekran.
- **Brak dotyku pojemnościowego:** to nie tablet ani panel dotykowy.
- **Brak animacji:** ekran nie nadaje się do wideo, animacji ani szybko zmieniających się liczników.
- **Treści zaprojektowane pod kolor:** używaj kolorów i kompozycji, aby informacje były zrozumiałe.
- **Zmienny czas pracy:** częste aktualizacje i łączność bezprzewodowa mogą skrócić czas działania.

## Czy reTerminal E1002 pasuje do Twojego projektu?

E1002 to dobry wybór, jeśli potrzebujesz kolorowego wyświetlacza ePaper do zdjęć, ilustracji, komunikatów i informacji, które nie zmieniają się często. Szczególnie dobrze sprawdzi się jako cyfrowa ramka na zdjęcia, wizualna tablica informacyjna, ekran z przepisami lub pulpit z okresowymi podsumowaniami.

Wybierz inny model, jeśli:

- Wybierz **E1001**, jeśli potrzebujesz monochromatycznego ekranu z odświeżaniem częściowym i szybszymi aktualizacjami.
- Wybierz **E1003**, jeśli potrzebujesz większego monochromatycznego ekranu o wyższej rozdzielczości z dotykiem pojemnościowym.
- Wybierz **E1004**, jeśli potrzebujesz znacznie większego kolorowego wyświetlacza.

Porównanie rozmiaru ekranu, kolorów, obsługi dotyku, odświeżania, akumulatora i zgodności oprogramowania znajdziesz w [porównaniu reTerminal E Series przygotowanym przez Embedded Nerd](/seeed-reterminal-e-series-comparison/).

## Gdzie kupić

Sprawdź oficjalną ofertę Seeed Studio, aby poznać aktualną cenę, dostępność, koszt wysyłki do wybranego kraju i zawartość zestawu.

[Kup reTerminal E1002 w Seeed Studio](/go/hardware/seeed-reterminal-e1002/)

## Poznaj pozostałe modele reTerminal E Series

- [reTerminal E1001](/pl/products/seeed-reterminal-e1001/) — 7,5-calowy monochromatyczny ePaper z odświeżaniem częściowym.
- [reTerminal E1003](/products/seeed-reterminal-e1003/) — 10,3-calowy monochromatyczny ePaper z pojemnościowym ekranem dotykowym.
- [reTerminal E1004](/products/seeed-reterminal-e1004/) — 13,3-calowy kolorowy ePaper Spectra 6.

Zobacz [pełne porównanie reTerminal E Series](/seeed-reterminal-e-series-comparison/), aby wybrać model najlepiej dopasowany do projektu.
