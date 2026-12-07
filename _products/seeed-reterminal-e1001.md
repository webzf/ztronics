---
layout: product
internal_links: true
title: "Seeed Studio reTerminal E1001 7.5-inch Monochrome ePaper Display"
product_verdict: "A practical 7.5-inch monochrome ePaper terminal for low-power dashboards and information boards. Partial refresh makes it more responsive than the color E1002, but the four-level grayscale panel and lack of touch input limit interactive use."
editorial_review:
  rating: 8.6
  best_rating: 10
  worst_rating: 1
  author: "Embedded Nerd"
  summary: "The reTerminal E1001 combines a 7.5-inch 800 × 480 monochrome ePaper panel with an ESP32-S3, 8MB PSRAM, 32MB Flash, Wi-Fi, Bluetooth and a 2000mAh battery. Partial refresh is its main advantage for status boards and periodically updated Home Assistant dashboards. Its straightforward monochrome display is practical, but it has no capacitive touchscreen and only four grayscale levels."
  methodology: "This editorial assessment is based on Seeed Studio's published specifications, product documentation and ESPHome/Arduino resources. Embedded Nerd has not physically tested the E1001. The score reflects documented hardware capability, integration resources and stated limitations, not laboratory measurements or long-term battery testing."
  pros:
    - "7.5-inch 800 × 480 monochrome ePaper display suited to readable information panels"
    - "Partial refresh supports quicker updates than the color E1002 and E1004"
    - "ESP32-S3, 32MB Flash, 8MB PSRAM, Wi-Fi and Bluetooth in an integrated terminal"
    - "Seeed provides ESPHome and Arduino documentation for the E Series"
  cons:
    - "No capacitive touchscreen, so it is not a direct-touch control panel"
    - "Four grayscale levels offer less tonal detail than the E1003's 16 levels"
    - "The 2000mAh battery's up-to-three-month figure is a manufacturer estimate and depends on usage"
    - "The smaller 7.5-inch panel may be restrictive for dense dashboards"
seo_title: "Seeed reTerminal E1001 Review: Specs & ESPHome"
seo_description: "Is the reTerminal E1001 worth it? 7.5-inch monochrome ePaper specs, ESP32-S3, partial refresh, ESPHome setup and Home Assistant ideas."
product_id: seeed-reterminal-e1001
category: Displays
manufacturer: "Seeed Studio"
image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/24.jpg"
alt: "Seeed Studio reTerminal E1001 7.5-inch Monochrome ePaper Display"
excerpt: "A 7.5-inch monochrome ESP32-S3 ePaper terminal with partial refresh, low-power operation and ESPHome and Home Assistant support."
description: "A 7.5-inch monochrome ESP32-S3 ePaper terminal with partial refresh, low-power operation and support for ESPHome and Home Assistant."
permalink: /products/seeed-reterminal-e1001/
header:
  og_image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/24.jpg"
  og_image_alt: "Seeed Studio reTerminal E1001 7.5-inch Monochrome ePaper Display"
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
    value: "ESP32-S3 with 8MB PSRAM"
  - name: "Display"
    value: "7.5-inch monochrome ePaper"
  - name: "Resolution"
    value: "800 × 480"
  - name: "Grayscale"
    value: "4 levels"
  - name: "Refresh"
    value: "Partial refresh; approximately 2–5 seconds"
  - name: "Flash"
    value: "32MB"
  - name: "Wireless"
    value: "2.4GHz Wi-Fi and Bluetooth 5.0"
  - name: "Battery"
    value: "2000mAh; up to 3 months claimed by Seeed"
links:
  - title: "Seeed Studio RETERMINAL E1001 product page"
    icon: "fas fa-store"
    description: "Official product listing, current price, availability and package details."
    url: "https://www.seeedstudio.com/reTerminal-E1001-p-6534.html"
  - title: "reTerminal E Series documentation"
    icon: "fas fa-book"
    description: "Official hardware and software documentation for the E Series."
    url: "https://wiki.seeedstudio.com/reterminal_e10xx_main_page/"
related:
  - seeed-reterminal-e1002
  - seeed-reterminal-e1003
  - seeed-reterminal-e1004
---
The E1001 is the monochrome model for projects that benefit from a large, low-power display and relatively quick partial updates. It is suitable for room information, calendars, status boards and Home Assistant dashboards that change periodically.

Its partial-refresh support makes it a better fit than the color E1002 when updates need to be more frequent. The 2000mAh battery is rated by Seeed for up to three months, depending on refresh frequency and wireless activity.

## Key specifications

| Specification | Value |
| Processor | ESP32-S3 with 8MB PSRAM |
| Display | 7.5-inch monochrome ePaper |
| Resolution | 800 × 480 |
| Grayscale | 4 levels |
| Refresh | Partial refresh; approximately 2–5 seconds |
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

[Buy from Seeed Studio](/go/hardware/seeed-reterminal-e1001/)


## Is the reTerminal E1001 worth it?

The E1001 is the entry-level monochrome model in the E Series. Its strongest advantage is the combination of a 7.5-inch display, partial refresh and a relatively accessible published starting price. It makes sense for calendars, room status, task lists and Home Assistant dashboards where a few updates per minute are sufficient.

Choose it over the E1002 if refresh speed and monochrome readability matter more than color. Choose the E1003 if you need a much higher-resolution panel or direct capacitive touch input.

## ESPHome setup and Home Assistant

Seeed documents ESPHome support for all four E Series models. The practical workflow is to select **reTerminal E1001** in Seeed's E-Series Firmware Hub, choose the onboard features required by the project, generate the matching YAML and add it to the ESPHome dashboard in Home Assistant.

The E1001 does not have a capacitive touchscreen. Its ESPHome use is therefore focused on displaying information and using the onboard controls and peripherals documented by Seeed.

- [Seeed reTerminal E-Series Firmware Hub and model overview](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/)
- [Official ESPHome display cookbook](https://wiki.seeedstudio.com/reterminal_e10xx_esphome/)
- [ESPHome peripherals, battery and low-power cookbook](https://wiki.seeedstudio.com/reterminal_e10xx_with_esphome_advanced/)

## Real-world project considerations

- **Good fit:** room dashboards, calendars, reminders, status panels and text-heavy information boards.
- **Refresh behavior:** partial refresh is supported; Seeed publishes an approximate 2–5 second refresh figure. Actual results depend on the content and firmware.
- **Battery expectations:** the up-to-three-month figure is a manufacturer estimate, not a guaranteed runtime. Frequent Wi-Fi activity and screen updates reduce battery life.
- **Color limitation:** this is a monochrome, four-level grayscale panel. For full color, compare the E1002 or E1004.



Explore the other models: [reTerminal E1002](/products/seeed-reterminal-e1002/) · [reTerminal E1003](/products/seeed-reterminal-e1003/) · [reTerminal E1004](/products/seeed-reterminal-e1004/).

## Compare the reTerminal E Series

See the [Embedded Nerd comparison of all four reTerminal E Series models](/seeed-reterminal-e-series-comparison/) to compare display size, color, touch support, refresh speed, battery life and software compatibility.
