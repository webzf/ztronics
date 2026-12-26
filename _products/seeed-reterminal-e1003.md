---
layout: product
internal_links: true
lang: en
locale: en
page_id: product-seeed-reterminal-e1003
translation_id: seeed-reterminal-e1003
available_languages: [en, de, es, fr, it, nl, pl, pt]
title: "Seeed Studio reTerminal E1003: 10.3-inch Touch ePaper Display"
product_verdict: "The most interactive model in the E Series: a 10.3-inch high-resolution monochrome ePaper touchscreen with 16-level grayscale, partial refresh and ESPHome support. It is a strong fit for Home Assistant control panels, provided you account for ePaper refresh behavior and the current ESPHome driver requirement."
editorial_review:
  rating: 9.1
  best_rating: 10
  worst_rating: 1
  author: "Embedded Nerd"
  summary: "The reTerminal E1003 combines a 10.3-inch 1404 × 1872 monochrome ePaper panel, 16-level grayscale, capacitive touch and an ESP32-S3 platform. Partial refresh makes it more suitable for changing information than the color E1002 and E1004, while the touchscreen enables direct control. Its main compromises are monochrome output, ePaper refresh speed and the ESPHome version requirement for the display driver."
  methodology: "This editorial assessment is based on Seeed Studio's published specifications, product documentation and current ESPHome resources. Embedded Nerd has not physically tested the E1003 or independently measured touch latency, refresh performance or battery life. The score reflects documented display, touch and integration capabilities, balanced against software-version and ePaper limitations."
  pros:
    - "Large 10.3-inch 1404 × 1872 panel with 16-level grayscale"
    - "Capacitive touchscreen makes it the interactive model in the E Series"
    - "Partial refresh supports quicker updates than the color E1002 and E1004"
    - "Seeed's ESPHome resources cover display, touch and onboard peripherals"
    - "3000mAh battery with a manufacturer-stated runtime of up to six months"
  cons:
    - "Monochrome only; choose E1002 or E1004 if full color is essential"
    - "E-paper refresh remains slower than conventional LCD or AMOLED touchscreens"
    - "The display driver requires ESPHome 2026.7.0 or later"
    - "The up-to-six-month battery figure depends on refresh frequency, wireless use and firmware"
seo_title: "Seeed reTerminal E1003: 10.3-inch Touch ePaper & ESPHome"
seo_description: "Explore the 10.3-inch monochrome reTerminal E1003 touchscreen, 16-level grayscale, partial refresh, ESPHome version requirements and Home Assistant dashboard project."
product_id: seeed-reterminal-e1003
category: Displays
manufacturer: "Seeed Studio"
image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/e1003/2-reTerminal-E1003-Epaper-Display.jpg"
alt: "Seeed Studio reTerminal E1003 10.3-inch monochrome ePaper touchscreen"
excerpt: "A 10.3-inch monochrome ESP32-S3 ePaper terminal with capacitive touch, 16-level grayscale, partial refresh and Home Assistant support."
description: "A 10.3-inch monochrome ESP32-S3 ePaper terminal with capacitive touchscreen, partial refresh and ESPHome support for Home Assistant projects."
permalink: /products/seeed-reterminal-e1003/
header:
  og_image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/e1003/2-reTerminal-E1003-Epaper-Display.jpg"
  og_image_alt: "Seeed Studio reTerminal E1003 10.3-inch monochrome ePaper touchscreen"
  teaser: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/e1003/2-reTerminal-E1003-Epaper-Display.jpg"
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
    value: "ESP32-S3 with 8 MB PSRAM"
  - name: "Display"
    value: "10.3-inch monochrome ePaper"
  - name: "Resolution"
    value: "1404 × 1872"
  - name: "Grayscale"
    value: "16 levels"
  - name: "Touch"
    value: "Capacitive touchscreen with GT911 controller"
  - name: "Refresh"
    value: "Partial refresh; approximately 2–3 seconds"
  - name: "Flash"
    value: "32 MB"
  - name: "Wireless"
    value: "2.4 GHz Wi-Fi and Bluetooth 5.0"
  - name: "Battery"
    value: "3000 mAh; up to 6 months claimed by Seeed"
links:
  - title: "Seeed Studio reTerminal E1003 product page"
    icon: "fas fa-store"
    description: "Official product listing, current price, availability and package details."
    url: "https://www.seeedstudio.com/reTerminal-E1003-p-6731.html"
  - title: "reTerminal E Series documentation"
    icon: "fas fa-book"
    description: "Official hardware and software documentation for the E Series."
    url: "https://wiki.seeedstudio.com/reterminal_e10xx_main_page/"
related:
  - seeed-reterminal-e1001
  - seeed-reterminal-e1002
  - seeed-reterminal-e1004
---
The **Seeed Studio reTerminal E1003** is the interactive model in the reTerminal E Series. It combines a large 10.3-inch monochrome ePaper panel with 16-level grayscale, partial refresh and a capacitive touchscreen. That combination makes it especially interesting for Home Assistant room dashboards, wall-mounted control panels and interfaces where users need to interact directly with the display.

The key distinction is touch. The E1001 is a smaller monochrome information display, while the E1002 and E1004 prioritize full-color Spectra 6 output. The E1003 is the only model in the family with a capacitive touchscreen, and its partial-refresh panel is better suited to changing status information than the color models.

## 10.3-inch monochrome display with capacitive touch

The E1003 uses a 10.3-inch panel with a resolution of 1404 × 1872 pixels and 16 grayscale levels. The high resolution gives dashboards room for larger labels, detailed layouts, charts and multiple information areas. Its monochrome output is best suited to text, icons, line graphics and carefully designed grayscale interfaces rather than color-coded content.

The capacitive touchscreen is based on a GT911 controller. It enables direct input on the display, making the E1003 a better fit than the other E Series models when a user must tap a control rather than simply read information.

Typical projects include:

- **Home Assistant wall panels:** show room sensors, lights, climate controls and occupancy, with touch targets for common actions.
- **Room and building dashboards:** combine schedules, environmental readings and simple control actions.
- **Detailed information boards:** display maps, diagrams, floor plans and structured information in grayscale.
- **Interactive status displays:** let users acknowledge or trigger selected actions without adding a separate physical control panel.

## Partial refresh and update behavior

Unlike the color E1002 and E1004, the E1003 supports partial refresh. Seeed publishes an indicative partial-refresh time of approximately 2–3 seconds. This is useful when only a portion of the dashboard changes, such as a sensor value, room status or button state.

That figure is not the same as the response time of a conventional LCD. Actual visible update time depends on the selected waveform, display content, firmware and the amount of the screen being refreshed. Design the interface around deliberate updates rather than animation or rapid continuous feedback.

The 16 grayscale levels provide more tonal detail than the four levels on the E1001. They are useful for diagrams and visual hierarchy, but the display remains monochrome. If color is essential, compare the [reTerminal E1002](/products/seeed-reterminal-e1002/) and [reTerminal E1004](/products/seeed-reterminal-e1004/).

## ESPHome and Home Assistant compatibility

The E1003 can be integrated with Home Assistant through ESPHome. Seeed's E-Series Firmware Hub can generate a model-specific ESPHome configuration, and the official cookbooks cover the display and onboard peripherals.

**Display driver requirement:** Seeed's current ESPHome cookbook specifies ESPHome **2026.7.0 or later** for the E1003 IT8951 display driver. Check the latest cookbook before flashing, because component support and YAML options can change between releases.

The capacitive touchscreen uses the GT911 controller. Seeed's advanced cookbook includes examples for touch, buttons, buzzer, battery monitoring, sensors and low-power behavior.

Official resources:

- [reTerminal E Series Firmware Hub and model overview](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/)
- [Official ESPHome display cookbook](https://wiki.seeedstudio.com/reterminal_e10xx_esphome/)
- [ESPHome touch, buttons, battery and low-power cookbook](https://wiki.seeedstudio.com/reterminal_e10xx_with_esphome_advanced/)
- [Seeed Studio Arduino guide](https://wiki.seeedstudio.com/reterminal_e10xx_with_arduino/)

## A practical Home Assistant touchscreen project

We have a separate hands-on configuration guide that builds a room dashboard with temperature, humidity, occupancy and a touchscreen light control. It uses the IT8951 display component, GT911 touch input and ESPHome's Home Assistant integration.

The guide includes a complete YAML configuration, required ESPHome versions, entity mapping, touch-coordinate checks, refresh scheduling and troubleshooting. The configuration compiled successfully, but it has not been installed and verified on a physical E1003. Touch coordinates and runtime behavior therefore still need to be checked on the actual device.

Continue with the [reTerminal E1003 Home Assistant touchscreen dashboard guide](/reterminal-e1003-home-assistant-esphome-dashboard/).

Note that the tutorial's complete example YAML has a higher minimum version than the display driver alone: it requires **ESPHome 2026.9.0 or later** for encrypted OTA support. The driver itself has a 2026.7.0 minimum.

## Battery and practical limitations

The E1003 includes a 3000 mAh battery. Seeed advertises up to six months of runtime, but this is a manufacturer estimate rather than a guaranteed result. Refresh frequency, Wi-Fi activity, firmware, touch usage and operating conditions all affect actual battery life.

Consider these limitations when planning a project:

- **Monochrome display:** 16 grayscale levels are available, but there is no full-color output.
- **ePaper refresh behavior:** partial refresh is useful for status changes, but updates are not as immediate as on LCD or AMOLED.
- **ESPHome version:** the display driver requires ESPHome 2026.7.0 or later; the full tutorial configuration requires 2026.9.0 or later.
- **Battery life varies:** frequent updates and continuous wireless connectivity can reduce runtime.
- **Interface design matters:** touch targets should be large and well spaced, and layouts should avoid depending on fast visual feedback.

## Is the reTerminal E1003 right for your project?

The E1003 is the strongest choice in the E Series when direct touchscreen interaction matters more than color. Its large high-resolution panel, 16-level grayscale and partial refresh make it well suited to Home Assistant control panels, room dashboards and detailed monochrome information displays.

Choose another model if your priorities differ:

- Choose **E1001** for a smaller monochrome information display with partial refresh and no touchscreen.
- Choose **E1002** for a compact Spectra 6 color display and content that changes infrequently.
- Choose **E1004** for a much larger full-color ePaper panel, without capacitive touch.

For a side-by-side look at screen size, color, touch, refresh behavior, battery and software compatibility, see the [Embedded Nerd reTerminal E Series comparison](/seeed-reterminal-e-series-comparison/).

{% include product-stock-notice.html %}

## Where to buy

Check the official Seeed Studio listing for current pricing, availability, shipping destination and package contents.

[Buy the reTerminal E1003 from Seeed Studio](/go/hardware/seeed-reterminal-e1003/)

This is an affiliate link. Embedded Nerd may earn a commission from qualifying purchases at no additional cost to the buyer.

## Explore the other reTerminal E Series models

- [reTerminal E1001](/products/seeed-reterminal-e1001/) — 7.5-inch monochrome ePaper with partial refresh.
- [reTerminal E1002](/products/seeed-reterminal-e1002/) — 7.3-inch Spectra 6 color ePaper.
- [reTerminal E1004](/products/seeed-reterminal-e1004/) — 13.3-inch Spectra 6 color ePaper.

See the [complete reTerminal E Series comparison](/seeed-reterminal-e-series-comparison/) to choose the right model for your project.
