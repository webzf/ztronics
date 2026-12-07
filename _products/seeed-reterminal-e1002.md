---
layout: product
internal_links: true
title: "Seeed Studio reTerminal E1002 7.3-inch Full-Color ePaper Display"
product_verdict: "A compact full-color ePaper terminal for artwork, notices and dashboards that change occasionally. Spectra 6 color is its main attraction, but full-screen-only refresh and the lack of touch input make it less suitable for interactive or frequently updated dashboards."
editorial_review:
  rating: 8.3
  best_rating: 10
  worst_rating: 1
  author: "Embedded Nerd"
  summary: "The reTerminal E1002 brings a 7.3-inch 800 × 480 E Ink Spectra 6 color display to an ESP32-S3 platform with 8MB PSRAM, 32MB Flash, wireless connectivity and a 2000mAh battery. It is an appealing choice for color information boards and photo-style displays. Its full-screen refresh cycle is much slower than partial-refresh monochrome models, so the intended content should change infrequently."
  methodology: "This editorial assessment is based on Seeed Studio's published specifications, product documentation and ESPHome/Arduino resources. Embedded Nerd has not physically tested the E1002. The score reflects documented hardware capability, color-display usefulness, integration resources and refresh limitations, not laboratory measurements or long-term battery testing."
  pros:
    - "7.3-inch E Ink Spectra 6 panel provides full-color output"
    - "ESP32-S3 with 8MB PSRAM and 32MB Flash"
    - "Integrated battery and wireless connectivity for low-power display projects"
    - "Suitable for photo frames, visual notices and dashboards with infrequent updates"
  cons:
    - "No partial refresh; full-screen updates take approximately 15–20 seconds in Seeed's published guidance"
    - "No capacitive touchscreen for direct interaction"
    - "Color ePaper refresh behavior is unsuitable for animation or rapidly changing dashboards"
    - "The up-to-three-month battery figure is a manufacturer estimate, not a guaranteed runtime"
seo_title: "Seeed reTerminal E1002 Review: Color ePaper Specs"
seo_description: "Is the reTerminal E1002 worth it? 7.3-inch Spectra 6 color ePaper specs, ESP32-S3, refresh behavior, ESPHome and Home Assistant setup."
product_id: seeed-reterminal-e1002
category: Displays
manufacturer: "Seeed Studio"
image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/25.jpg"
alt: "Seeed Studio reTerminal E1002 7.3-inch Full-Color ePaper Display"
excerpt: "A 7.3-inch Spectra 6 color ESP32-S3 ePaper terminal for photo frames, dashboards and information boards that update occasionally."
description: "A 7.3-inch Spectra 6 color ESP32-S3 ePaper terminal for photo frames, dashboards and information boards."
permalink: /products/seeed-reterminal-e1002/
header:
  og_image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/25.jpg"
  og_image_alt: "Seeed Studio reTerminal E1002 7.3-inch Full-Color ePaper Display"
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
    value: "ESP32-S3 with 8MB PSRAM"
  - name: "Display"
    value: "7.3-inch E Ink Spectra 6 full-color ePaper"
  - name: "Resolution"
    value: "800 × 480"
  - name: "Refresh"
    value: "Full refresh only; approximately 15–20 seconds"
  - name: "Flash"
    value: "32MB"
  - name: "Wireless"
    value: "2.4GHz Wi-Fi and Bluetooth 5.0"
  - name: "Battery"
    value: "2000mAh; up to 3 months claimed by Seeed"
links:
  - title: "Seeed Studio RETERMINAL E1002 product page"
    icon: "fas fa-store"
    description: "Official product listing, current price, availability and package details."
    url: "https://www.seeedstudio.com/reTerminal-E1002-p-6533.html"
  - title: "reTerminal E Series documentation"
    icon: "fas fa-book"
    description: "Official hardware and software documentation for the E Series."
    url: "https://wiki.seeedstudio.com/reterminal_e10xx_main_page/"
related:
  - seeed-reterminal-e1001
  - seeed-reterminal-e1003
  - seeed-reterminal-e1004
---
The E1002 is the compact color option in the reTerminal E Series. Its 7.3-inch Spectra 6 panel can display color images and dashboards while retaining the low-power behavior of ePaper.

The trade-off is refresh speed: the E1002 does not support partial refresh and a full update takes approximately 15–20 seconds in Seeed's published guidance. It is best suited to photo frames, notices and dashboards that update occasionally rather than continuously.

## Key specifications

| Specification | Value |
| Processor | ESP32-S3 with 8MB PSRAM |
| Display | 7.3-inch E Ink Spectra 6 full-color ePaper |
| Resolution | 800 × 480 |
| Refresh | Full refresh only; approximately 15–20 seconds |
| Flash | 32MB |
| Wireless | 2.4GHz Wi-Fi and Bluetooth 5.0 |
| Battery | 2000mAh; up to 3 months claimed by Seeed |

Specifications and battery-life figures are based on Seeed Studio's published information. Actual battery runtime depends on refresh frequency, wireless activity, firmware and operating conditions.

## ESPHome and Home Assistant

The reTerminal E Series can be integrated with Home Assistant through ESPHome. Seeed provides setup guides and examples for the displays and onboard peripherals. Check the official documentation for current firmware and component requirements before flashing.

- [Seeed Studio reTerminal E Series documentation](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/)
- [Seeed Studio ESPHome guide](https://wiki.seeedstudio.com/reterminal_e10xx_esphome/)
- [Seeed Studio Arduino guide](https://wiki.seeedstudio.com/reterminal_e10xx_with_arduino/)

## Where to buy

Check the official Seeed Studio listing for current price, stock, shipping destination and package contents.

[Buy from Seeed Studio](/go/hardware/seeed-reterminal-e1002/)


## Is the reTerminal E1002 worth it?

The E1002 is the color-focused compact model in the E Series. Its 7.3-inch E Ink Spectra 6 panel is the reason to choose it: it can show color photos, artwork, notices and dashboards that benefit from more than grayscale.

The compromise is refresh behavior. The E1002 uses full-screen refreshes and does not support partial refresh. Seeed publishes an approximate 15–20 second refresh time, so it is better for content that changes occasionally than for rapidly updating controls or animated dashboards.

Choose the E1001 if quicker partial updates matter more than color. Choose the larger E1004 if you want a much bigger color canvas.

## ESPHome setup and Home Assistant

Seeed lists the E1002 as supported by its reTerminal E-Series ESPHome cookbooks. In the Firmware Hub, select **reTerminal E1002**, enable the hardware features needed, generate the YAML configuration and add it to the ESPHome dashboard in Home Assistant.

The E1002 has no capacitive touchscreen. Plan the interface around displayed information and the supported physical controls rather than touch-based interaction.

- [Seeed reTerminal E-Series Firmware Hub and model overview](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/)
- [Official ESPHome display cookbook](https://wiki.seeedstudio.com/reterminal_e10xx_esphome/)
- [ESPHome peripherals, battery and low-power cookbook](https://wiki.seeedstudio.com/reterminal_e10xx_with_esphome_advanced/)

## Real-world project considerations

- **Good fit:** digital photo frames, color notices, recipes, visual schedules and dashboards with infrequent updates.
- **Refresh behavior:** full refresh only; allow for the slower update cycle when designing the interface.
- **Battery expectations:** Seeed's up-to-three-month figure is a published estimate. Refresh frequency, Wi-Fi use and firmware affect actual runtime.
- **Color trade-off:** Spectra 6 provides color, but the E1002 is not the right choice for frequent partial updates.



Explore the other models: [reTerminal E1001](/products/seeed-reterminal-e1001/) · [reTerminal E1003](/products/seeed-reterminal-e1003/) · [reTerminal E1004](/products/seeed-reterminal-e1004/).

## Compare the reTerminal E Series

See the [Embedded Nerd comparison of all four reTerminal E Series models](/seeed-reterminal-e-series-comparison/) to compare display size, color, touch support, refresh speed, battery life and software compatibility.
