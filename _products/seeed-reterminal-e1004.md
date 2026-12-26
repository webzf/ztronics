---
layout: product
internal_links: true
lang: en
locale: en
page_id: product-seeed-reterminal-e1004
translation_id: seeed-reterminal-e1004
available_languages: [en, de, es, fr, it, nl, pl, pt]
title: "Seeed Studio reTerminal E1004: 13.3-inch Spectra 6 Color ePaper"
product_verdict: "A large 13.3-inch full-color ESP32-S3 ePaper terminal for photo frames, notices and dashboards that update occasionally. Spectra 6 color and a 5000mAh battery are appealing, but the lack of capacitive touch and partial refresh makes it a specialist display rather than a responsive control panel."
editorial_review:
  rating: 8.5
  best_rating: 10
  worst_rating: 1
  author: "Embedded Nerd"
  summary: "The reTerminal E1004 is the large-format color option in the E Series, pairing a 13.3-inch 1200 × 1600 E Ink Spectra 6 panel with an ESP32-S3, 8MB PSRAM, 32MB Flash, microSD expansion and a 5000mAh battery. Its size and color output suit photo frames, notices and visual dashboards. The long full-screen refresh and absence of capacitive touch are important limitations for interactive projects."
  methodology: "This editorial assessment is based on Seeed Studio's published specifications, product documentation and ESPHome/Arduino resources. Embedded Nerd has not physically tested the E1004 or independently measured refresh speed or battery life. The score reflects its large color display, connectivity and expansion features, balanced against its slow full-refresh behavior and lack of capacitive touch."
  pros:
    - "Large 13.3-inch 1200 × 1600 Spectra 6 full-color ePaper display"
    - "ESP32-S3 with 8MB PSRAM and 32MB Flash"
    - "5000mAh battery and microSD expansion, with a 16GB card included according to Seeed"
    - "Temperature and humidity sensing, Wi-Fi, Bluetooth and buzzer"
    - "Seeed provides ESPHome, Arduino and SenseCraft HMI resources"
  cons:
    - "No capacitive touchscreen; physical buttons provide basic interaction"
    - "No partial refresh; full-screen updates take roughly 20–40 seconds in published guidance"
    - "Not suitable for animation or dashboards that need frequent visual updates"
    - "ESPHome display driver requires ESPHome 2026.7.0 or later"
    - "The up-to-six-month battery figure is a manufacturer estimate and varies with use"
seo_title: "Seeed reTerminal E1004: 13.3-inch Spectra 6 Color ePaper"
seo_description: "Explore the 13.3-inch Spectra 6 color ePaper display, ESP32-S3 hardware, full-refresh behavior, ESPHome requirements and project ideas for the reTerminal E1004."
product_id: seeed-reterminal-e1004
category: Displays
manufacturer: "Seeed Studio"

image: "https://media-cdn.seeedstudio.com/media/catalog/product/cache/48035b5512857d0ab907b31a092da78f/2/-/2-reterminal-e1004-epaper-display.jpg"
header:
  og_image: "https://media-cdn.seeedstudio.com/media/catalog/product/cache/48035b5512857d0ab907b31a092da78f/2/-/2-reterminal-e1004-epaper-display.jpg"
  og_image_alt: "Seeed Studio reTerminal E1004 13.3-inch full-color ePaper terminal"
  teaser: "https://media-cdn.seeedstudio.com/media/catalog/product/cache/48035b5512857d0ab907b31a092da78f/2/-/2-reterminal-e1004-epaper-display.jpg"

alt: "Seeed Studio reTerminal E1004 13.3-inch Spectra 6 full-color ePaper display"

excerpt: "Seeed Studio reTerminal E1004 with a 13.3-inch 1200×1600 Spectra 6 color ePaper display, ESP32-S3, 5000mAh battery, Wi-Fi and Bluetooth."

description: "The Seeed Studio reTerminal E1004 is a 13.3-inch full-color ePaper terminal powered by ESP32-S3. It combines an E Ink Spectra 6 display, 5000mAh battery, Wi-Fi, Bluetooth, microSD storage and support for SenseCraft HMI, Arduino and ESPHome."

categories:
  - Displays
  - ESP32
  - ESP32-S3
  - ePaper
  - Home Assistant
tags:
  - Seeed Studio
  - reTerminal E1004
  - reTerminal E Series
  - ESP32
  - ESP32-S3
  - ePaper
  - E Ink Spectra 6
  - 13.3-inch
  - Home Assistant
  - ESPHome
  - Arduino
  - SenseCraft HMI

permalink: /products/seeed-reterminal-e1004/

specifications:
  - name: Processor
    value: "ESP32-S3 with 8 MB PSRAM"
  - name: Display
    value: "13.3-inch E Ink Spectra 6 full-color ePaper"
  - name: Resolution
    value: "1200 × 1600 pixels"
  - name: Refresh
    value: "Approximately 20–40 seconds in published guidance; full refresh only"
  - name: Touch
    value: "No capacitive touchscreen; physical touch buttons"
  - name: Flash
    value: "32 MB"
  - name: Storage Expansion
    value: "microSD up to 32 GB; 16 GB card included"
  - name: Wireless
    value: "2.4 GHz Wi-Fi 802.11 b/g/n and Bluetooth 5.0"
  - name: Sensors
    value: "Temperature and humidity"
  - name: Audio
    value: "On-board buzzer"
  - name: Battery
    value: "5000 mAh; manufacturer claims up to 6 months"
  - name: Power Input
    value: "USB-C, 5 V / 1 A"
  - name: Dimensions
    value: "376 × 311 × 40 mm"
  - name: Operating Temperature
    value: "0–40 °C"

links:
  - title: "Seeed Studio reTerminal E1004 product page"
    icon: "fas fa-store"
    description: "Official product listing, current price, availability and package details."
    url: "https://www.seeedstudio.com/reTerminal-E1004-p-6692.html"
  - title: "reTerminal E Series documentation"
    icon: "fas fa-book"
    description: "Official comparison of E1001, E1002, E1003 and E1004, including hardware and software support."
    url: "https://wiki.seeedstudio.com/reterminal_e10xx_main_page/"
  - title: "ESPHome display cookbook"
    icon: "fab fa-github"
    description: "Official ESPHome examples for the reTerminal E Series. E1004 requires ESPHome 2026.7.0 or later."
    url: "https://wiki.seeedstudio.com/reterminal_e10xx_esphome/"
  - title: "Arduino ePaper display cookbook"
    icon: "fab fa-github"
    description: "Official Arduino examples for drawing content on the reTerminal E Series."
    url: "https://wiki.seeedstudio.com/reterminal_e10xx_with_arduino/"

related:
  - seeed-reterminal-e1001
  - seeed-reterminal-e1002
  - seeed-reterminal-e1003
---
The **Seeed Studio reTerminal E1004** is a 13.3-inch full-color ePaper terminal built around the ESP32-S3. Its large E Ink Spectra 6 panel is designed for information that can remain on screen for long periods: digital photo frames, home dashboards, room schedules, notices and visual status boards.

Unlike an LCD or AMOLED panel, ePaper only needs power when the displayed content changes. That makes the E1004 interesting for always-on information displays, especially when it runs from its built-in battery. The trade-off is refresh speed: Published guidance varies by source: Seeed's family overview lists around 20 seconds, while its Arduino cookbook gives a 25–40-second range for six-color panels. The E1004 has no partial refresh and is not a conventional real-time touchscreen.

<figure>
  <img src="https://files.seeedstudio.com/wiki/reterminal_e10xx/img/e1004/mainpic2.jpeg" alt="Seeed Studio reTerminal E1004 13.3-inch full-color ePaper display shown as a finished digital frame" loading="lazy" decoding="async" style="width: 100%; max-width: 800px; height: auto;">
  <figcaption>reTerminal E1004 product photograph. Image: <a href="https://wiki.seeedstudio.com/getting_started_with_reterminal_e1004/" rel="nofollow">Seeed Studio documentation</a>.</figcaption>
</figure>

## Is the reTerminal E1004 worth considering?

The E1004 is worth considering when screen size and full-color ePaper matter more than interaction speed. Its 13.3-inch panel, 1200 × 1600 resolution and 5000mAh battery make it the largest and most capable color model in Seeed's reTerminal E Series.

The main limitations are just as important as the headline specifications: the E1004 does not have a capacitive touchscreen, does not support partial refresh, and takes roughly 20–40 seconds for a full screen update, depending on the published guidance and refresh mode. It is best suited to photo frames, calendars, notices and dashboards that update occasionally rather than continuously.

## Key specifications

| Specification | reTerminal E1004 |
|---|---|
| Processor | ESP32-S3 with 8MB PSRAM |
| Display | 13.3-inch E Ink Spectra 6 full-color ePaper |
| Resolution | 1200 × 1600 |
| Refresh time | Approximately 20–40 seconds (published figures vary) |
| Partial refresh | Not supported |
| Touchscreen | No |
| Controls | Physical touch buttons |
| Flash | 32MB |
| microSD | Up to 32GB; 16GB card included |
| Wireless | 2.4GHz Wi-Fi and Bluetooth 5.0 |
| Sensors | Temperature and humidity |
| Battery | 5000mAh |
| Battery life | Up to 6 months, according to Seeed |
| Power input | USB-C, 5V / 1A |
| Dimensions | 376 × 311 × 40mm |

Specifications and battery-life figures are based on Seeed Studio's published documentation. Battery runtime depends on refresh frequency, wireless activity, firmware and operating conditions; the six-month figure should be treated as a manufacturer estimate, not an independently measured result.

## 13.3-inch E Ink Spectra 6 color display

The E1004 uses a 13.3-inch E Ink Spectra 6 panel with a resolution of 1200 × 1600 pixels. It can display color images and dashboards while retaining the paper-like appearance and low power consumption associated with ePaper.

The large portrait-oriented panel is particularly useful for artwork, menus, calendars, room information and visual dashboards. It is not designed to replace a fast LCD interface: Seeed's E Series comparison lists a full refresh time of approximately 20 seconds and no partial-refresh support. Its Arduino cookbook gives a broader 25–40-second range for full refreshes on six-color panels. Treat these figures as approximate operating guidance rather than a guaranteed update time.

This refresh behavior should influence the project design. Use the E1004 for information that changes every few minutes or hours, not for rapidly animated widgets, scrolling charts or controls that need immediate visual feedback.

## ESP32-S3 hardware and connectivity

<figure>
  <img src="https://files.seeedstudio.com/wiki/reterminal_e10xx/img/209.png" alt="Annotated hardware overview of the Seeed reTerminal E1004 showing the display, buttons, USB-C port, status LEDs, expansion connector and mounting points" loading="lazy" decoding="async" style="width: 100%; max-width: 900px; height: auto;">
  <figcaption>Hardware layout and physical controls. Image: <a href="https://wiki.seeedstudio.com/getting_started_with_reterminal_e1004/" rel="nofollow">Seeed Studio documentation</a>.</figcaption>
</figure>

The terminal is based on an ESP32-S3 with 8MB PSRAM and 32MB Flash. It includes 2.4GHz Wi-Fi, Bluetooth 5.0, temperature and humidity sensing, a buzzer and a microSD card slot.

Seeed lists support for microSD cards up to 32GB and includes a 16GB card with the E1004. The board can be powered through USB-C at 5V / 1A, while the built-in 5000mAh battery is intended for low-power operation.

The enclosure measures 376 × 311 × 40mm. This is a complete terminal rather than a bare ePaper panel, so it is better suited to finished wall displays, photo frames and information boards than to compact embedded installations.

## Home Assistant and ESPHome compatibility

The E1004 can be integrated with Home Assistant through ESPHome. Seeed provides an ESPHome cookbook for the reTerminal E Series, including examples for the display and onboard peripherals.

**Important version requirement:** the E1004 display driver requires ESPHome 2026.7.0 or later. Check the current cookbook and generated configuration before flashing, because component support and YAML options can change between ESPHome releases.

The official documentation also provides Arduino examples and support information for SenseCraft HMI. SenseCraft HMI is the no-code option for creating and uploading dashboard content, while Arduino and ESPHome are more appropriate when you want to develop a custom interface or integrate the terminal into an existing system.

- [Seeed Studio ESPHome cookbook](https://wiki.seeedstudio.com/reterminal_e10xx_esphome/)
- [Seeed Studio Arduino ePaper cookbook](https://wiki.seeedstudio.com/reterminal_e10xx_with_arduino/)
- [reTerminal E Series documentation](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/)

## E1004 limitations to understand before buying

The E1004 is a specialist display, and its limitations are important when choosing hardware:

- **No capacitive touchscreen:** the E1004 uses physical touch buttons. If direct touchscreen interaction is essential, consider the E1003 instead.
- **No partial refresh:** the color panel requires a full refresh.
- **Slow screen updates:** published full-refresh guidance ranges from approximately 20 to 40 seconds.
- **Not suitable for animation:** rapidly changing dashboards and video-like content are a poor fit for this display technology.
- **Large enclosure:** its 376 × 311mm dimensions need to be considered before planning a wall mount or frame.
- **Battery life varies:** the advertised six-month figure depends on usage and refresh behavior.

## Who should choose the reTerminal E1004?

**A good fit for:**

- Large digital photo frames and artwork displays
- Home Assistant dashboards with infrequent updates
- Family calendars, notices and information boards
- Office, classroom and meeting-room signage
- Projects where full-color ePaper and low power consumption are more important than touch input

**Consider another model if:**

- You need a touchscreen: the E1003 has a 10.3-inch monochrome capacitive touchscreen.
- You need faster partial refresh: the E1001 and E1003 are monochrome models with partial-refresh support.
- You need color in a smaller form factor: compare the 7.3-inch E1002.
- You need a responsive user interface: a conventional ESP32 LCD or AMOLED display is a better choice.

{% include product-stock-notice.html %}

## Where to buy the Seeed reTerminal E1004

The official Seeed Studio store is the purchase source for this product. Check the live price, stock status, shipping destination and package contents directly with Seeed before ordering.

[Buy the reTerminal E1004 from Seeed Studio](/go/hardware/seeed-reterminal-e1004/)

This is an affiliate link. Embedded Nerd may earn a commission from qualifying purchases at no additional cost to the buyer.

## FAQ

### Does the reTerminal E1004 have a touchscreen?

No. The E1004 does not have a capacitive touchscreen. It uses physical touch buttons for basic control. The reTerminal E1003 is the model in the E Series with a capacitive touchscreen.

### How large is the E1004 display?

It has a 13.3-inch E Ink Spectra 6 full-color ePaper display with a resolution of 1200 × 1600 pixels.

### How long does the E1004 take to refresh?

Seeed's comparison lists approximately 20 seconds, while its Arduino cookbook gives a 25–40-second range for six-color panels. The E1004 does not support partial refresh.

### Can the reTerminal E1004 work with Home Assistant?

Yes. It can be integrated with Home Assistant through ESPHome. The E1004 display driver requires ESPHome 2026.7.0 or later.

### Does it support Arduino?

Yes. Seeed provides Arduino examples and documentation for the reTerminal E Series, including the E1004.

### How long does the battery last?

Seeed advertises up to six months from the built-in 5000mAh battery. Actual runtime depends on refresh frequency, wireless activity, firmware and operating conditions.

### Is the reTerminal E1004 suitable for a real-time dashboard?

Not for dashboards that need frequent visual updates. Its full-color panel takes roughly 20–40 seconds to refresh in published guidance and does not support partial refresh. It is better suited to static or slowly changing information.

## Compare the Seeed reTerminal E Series

The E1004 is only one of four devices in the reTerminal E Series. The E1001 and E1003 use monochrome panels with partial refresh, while the E1002 and E1004 use full-color Spectra 6 panels with slower full-screen updates.

See the [official reTerminal E Series documentation](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/) for the current model matrix. Read the [Embedded Nerd comparison of all four reTerminal E Series models](/seeed-reterminal-e-series-comparison/) to compare display size, color, touch, refresh speed, battery life and software compatibility.


Explore the other models: [reTerminal E1001](/products/seeed-reterminal-e1001/) · [reTerminal E1002](/products/seeed-reterminal-e1002/) · [reTerminal E1003](/products/seeed-reterminal-e1003/).
