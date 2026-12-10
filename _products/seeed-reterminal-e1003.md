---
layout: product
internal_links: true
title: "Seeed Studio reTerminal E1003 10.3-inch Touch ePaper Display"
product_verdict: "The most versatile interactive model in the E Series: a high-resolution 10.3-inch monochrome ePaper touchscreen with partial refresh and ESPHome support. It is compelling for Home Assistant control panels, provided you accept ePaper's slower updates and the current ESPHome driver version requirement."
editorial_review:
  rating: 9.1
  best_rating: 10
  worst_rating: 1
  author: "Embedded Nerd"
  summary: "The reTerminal E1003 stands out with its 10.3-inch 1404 × 1872 monochrome ePaper panel, 16-level grayscale, capacitive touchscreen and ESP32-S3 platform. Partial refresh and touch input make it the most interactive member of the E Series, while Seeed's ESPHome cookbooks provide a route into Home Assistant projects. Its main compromises are the monochrome display, ePaper refresh speed and the requirement for ESPHome 2026.7.0 or later for the display driver."
  methodology: "This editorial assessment is based on Seeed Studio's published specifications, product documentation and current ESPHome resources. Embedded Nerd has not physically tested the E1003 or independently measured touch latency, refresh performance or battery life. The score reflects its documented display, touch capability and integration potential, balanced against software-version and ePaper limitations."
  pros:
    - "Large 10.3-inch 1404 × 1872 panel with 16-level grayscale"
    - "Capacitive touchscreen makes it the interactive E Series model"
    - "Partial refresh supports quicker updates than the color E1002 and E1004"
    - "ESPHome documentation covers display, touch and onboard peripherals"
    - "3000mAh battery with a manufacturer-stated runtime of up to six months"
  cons:
    - "Monochrome only; choose E1002 or E1004 if full color is essential"
    - "E-paper refresh remains slower than conventional LCD or AMOLED touchscreens"
    - "Seeed's current ESPHome cookbook specifies ESPHome 2026.7.0 or later for the display driver"
    - "The up-to-six-month battery figure depends on refresh frequency, wireless use and firmware"
seo_title: "Seeed reTerminal E1003 Review: Is It Worth It?"
seo_description: "Is the reTerminal E1003 worth it? ESP32-S3 specs, ESPHome and Home Assistant setup, real-world notes and where to buy it cheaper."
product_id: seeed-reterminal-e1003
category: Displays
manufacturer: "Seeed Studio"
image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/e1003/2-reTerminal-E1003-Epaper-Display.jpg"
alt: "Seeed Studio reTerminal E1003 10.3-inch Touch ePaper Display"
excerpt: "A 10.3-inch monochrome ESP32-S3 ePaper terminal with capacitive touch, 16-level grayscale, partial refresh and Home Assistant support."
description: "A 10.3-inch monochrome ESP32-S3 ePaper terminal with capacitive touchscreen, partial refresh and Home Assistant support."
permalink: /products/seeed-reterminal-e1003/
header:
  og_image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/e1003/2-reTerminal-E1003-Epaper-Display.jpg"
  og_image_alt: "Seeed Studio reTerminal E1003 10.3-inch Touch ePaper Display"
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
    value: "ESP32-S3 with 8MB PSRAM"
  - name: "Display"
    value: "10.3-inch monochrome ePaper"
  - name: "Resolution"
    value: "1404 × 1872"
  - name: "Grayscale"
    value: "16 levels"
  - name: "Touch"
    value: "Capacitive touchscreen"
  - name: "Refresh"
    value: "Partial refresh; approximately 2–3 seconds"
  - name: "Flash"
    value: "32MB"
  - name: "Wireless"
    value: "2.4GHz Wi-Fi and Bluetooth 5.0"
  - name: "Battery"
    value: "3000mAh; up to 6 months claimed by Seeed"
links:
  - title: "Seeed Studio RETERMINAL E1003 product page"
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
The E1003 combines a large 10.3-inch monochrome ePaper panel with a capacitive touchscreen. It is the interactive model in the reTerminal E Series and is a strong option for Home Assistant control panels, room dashboards and interfaces where touch input matters.

Unlike the color E1002 and E1004, the E1003 supports partial refresh. Seeed's published guidance gives approximately 2–3 seconds for partial updates. The display uses 16-level grayscale and a 1404 × 1872 resolution.

## Key specifications

| Specification | Value |
| Processor | ESP32-S3 with 8MB PSRAM |
| Display | 10.3-inch monochrome ePaper |
| Resolution | 1404 × 1872 |
| Grayscale | 16 levels |
| Touch | Capacitive touchscreen |
| Refresh | Partial refresh; approximately 2–3 seconds |
| Flash | 32MB |
| Wireless | 2.4GHz Wi-Fi and Bluetooth 5.0 |
| Battery | 3000mAh; up to 6 months claimed by Seeed |

Specifications and battery-life figures are based on Seeed Studio's published information. Actual battery runtime depends on refresh frequency, wireless activity, firmware and operating conditions.

## ESPHome and Home Assistant

The reTerminal E Series can be integrated with Home Assistant through ESPHome. Seeed provides setup guides and examples for the displays and onboard peripherals. Check the official documentation for current firmware and component requirements before flashing.

- [Seeed Studio reTerminal E Series documentation](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/)
- [Seeed Studio ESPHome guide](https://wiki.seeedstudio.com/reterminal_e10xx_esphome/)
- [Seeed Studio Arduino guide](https://wiki.seeedstudio.com/reterminal_e10xx_with_arduino/)

## Where to buy

Check the official Seeed Studio listing for current price, stock, shipping destination and package contents.

[Buy from Seeed Studio](/go/hardware/seeed-reterminal-e1003/)

This is an affiliate link. Embedded Nerd may earn a commission from qualifying purchases at no additional cost to the buyer.

## Is the reTerminal E1003 worth it?

The E1003 is the most interactive model in the reTerminal E Series. Its 10.3-inch monochrome panel combines 1404 × 1872 resolution, 16-level grayscale, partial refresh and a capacitive touchscreen. That makes it particularly interesting for Home Assistant control panels, room dashboards and interfaces where users need to interact directly with the display.

It is worth considering if you specifically need a large ePaper touchscreen and can work within ePaper's slower refresh behavior. If color is more important than touch, compare the E1002 and E1004. If you only need a simpler monochrome information board, the E1001 may be more economical.

## ESPHome and Home Assistant setup

Seeed provides an E-Series Firmware Hub that can generate a model-specific ESPHome YAML configuration. Select **reTerminal E1003**, enable the display and peripherals required, then copy or download the generated configuration into the ESPHome dashboard connected to Home Assistant.

**Version requirement:** Seeed's current ESPHome cookbook specifies ESPHome **2026.7.0 or later** for the E1003 display driver. Check the current cookbook before flashing, particularly if your Home Assistant installation manages ESPHome add-on or device versions separately.

The E1003's capacitive touch controller is GT911. Seeed's advanced cookbook includes examples for touch, buttons, buzzer, battery monitoring, sensors and low-power behavior.

- [Seeed reTerminal E-Series Firmware Hub and model overview](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/)
- [Official ESPHome display cookbook](https://wiki.seeedstudio.com/reterminal_e10xx_esphome/)
- [ESPHome touch, buttons, battery and low-power cookbook](https://wiki.seeedstudio.com/reterminal_e10xx_with_esphome_advanced/)

## Real-world project considerations

- **Good fit:** interactive Home Assistant dashboards, room control panels, wall-mounted interfaces and detailed monochrome information displays.
- **Touch input:** unlike the E1001, E1002 and E1004, the E1003 has a capacitive touchscreen.
- **Refresh behavior:** partial refresh is supported; Seeed publishes approximately 2–3 seconds for partial updates. This is not equivalent to a continuously refreshing LCD.
- **Battery expectations:** the up-to-six-month figure is a manufacturer estimate. Actual runtime depends on refresh frequency, wireless activity, firmware and touch usage.
- **Color limitation:** the E1003 is monochrome. Choose an E1002 or E1004 for Spectra 6 color.



Explore the other models: [reTerminal E1001](/products/seeed-reterminal-e1001/) · [reTerminal E1002](/products/seeed-reterminal-e1002/) · [reTerminal E1004](/products/seeed-reterminal-e1004/).

## Compare the reTerminal E Series

See the [Embedded Nerd comparison of all four reTerminal E Series models](/seeed-reterminal-e-series-comparison/) to compare display size, color, touch support, refresh speed, battery life and software compatibility.

For a complete project walkthrough, see our [reTerminal E1003 Home Assistant touchscreen dashboard guide](/reterminal-e1003-home-assistant-esphome-dashboard/), including the ESPHome configuration, GT911 touch input and Home Assistant light control.
