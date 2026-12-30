---
layout: product
internal_links: true
page_id: product-seeed-reterminal-e1001
translation_id: seeed-reterminal-e1001
available_languages: [en, de, es, fr, it, nl, pl, pt]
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
seo_title: "Seeed reTerminal E1001: Monochrome ePaper & ESPHome"
seo_description: "7.5-inch monochrome ePaper display with ESP32-S3, partial refresh and low-power operation. Explore E1001 specifications, ESPHome setup and project ideas."
product_id: seeed-reterminal-e1001
category: Displays
manufacturer: "Seeed Studio"
image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/24.jpg"
alt: "Seeed Studio reTerminal E1001 7.5-inch Monochrome ePaper Display"
excerpt: "A 7.5-inch monochrome ESP32-S3 ePaper terminal with four-level grayscale and partial refresh for information boards, calendars and low-power dashboards."
description: "A 7.5-inch monochrome ESP32-S3 ePaper terminal with four-level grayscale, partial refresh and low-power operation for information displays."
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
The Seeed Studio reTerminal E1001 is a 7.5-inch monochrome ePaper terminal built for information that should remain visible while using little power. Its 800 × 480 display, four grayscale levels and ESP32-S3 make it a practical fit for calendars, room status, reminders and Home Assistant dashboards that update periodically.

The defining feature is **partial refresh**. Unlike the full-screen-only color E1002, the E1001 can update parts of its display, making it better suited to changing text and status values. It is still an ePaper display, not a conventional high-frame-rate screen: it is designed for deliberate updates rather than animation or continuous interaction.

## What the 7.5-inch monochrome display does well

The E1001 uses a 7.5-inch, 800 × 480 monochrome panel with four grayscale levels. That combination favors clear text, simple icons, schedules and status information rather than detailed photographs or color-coded interfaces.

Typical projects include:

- **Home Assistant status boards:** show temperatures, door states, energy summaries or other values that change occasionally.
- **Calendars and daily schedules:** keep appointments, reminders and task lists visible without a continuously lit display.
- **Room and workplace information:** display meeting-room availability, notices, menus or environmental readings.
- **Low-power information panels:** present content that can remain unchanged for minutes or hours between updates.

The four-level grayscale range is an important design constraint. Use contrast, typography, spacing and simple symbols to establish hierarchy instead of relying on color or subtle shades.

## Partial refresh and update behavior

Seeed publishes an approximate 2–5 second refresh figure for the E1001. Partial refresh is its main practical advantage over the E1002: a project can update changing areas without requiring the same full-screen color refresh cycle.

This does not mean every update will take exactly 2–5 seconds. Actual behavior depends on the displayed content, firmware, update mode and implementation. Plan the interface around occasional status changes, not rapid animation or video.

Choose the E1001 when readable monochrome information and more responsive updates matter more than color. If the project needs color photographs or visual notices and can tolerate slower full-screen updates, consider the [reTerminal E1002](/products/seeed-reterminal-e1002/).

For a different DIY approach, compare the [TRMNL BYOD 7.5-inch e-paper kit](/products/trmnl-byod-7-5-og-diy-kit/). It uses a XIAO ESP32-S3 Plus and a monochrome panel, with a different enclosure, software platform and integration approach from the reTerminal E1001.

## ESPHome configuration for the E1001

The E1001 can be integrated with Home Assistant through ESPHome. Seeed's E-Series Firmware Hub and ESPHome cookbook provide the model-specific setup resources. A practical workflow is:

1. Open the [Seeed reTerminal E Series documentation](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/) and select the E1001 workflow.
2. Use the firmware/configuration options documented for the E1001 and the onboard features required by the project.
3. Add the generated or adapted configuration to the ESPHome dashboard in Home Assistant.
4. Start with a simple screen layout and a conservative update interval, then adjust it to the information being displayed and the battery requirements.

The E1001 has **no capacitive touchscreen**. Design its interface as an information display and use only the onboard controls and peripherals supported by the selected firmware. Check Seeed's current cookbook for component requirements and configuration changes before flashing.

Useful manufacturer resources:

- [reTerminal E Series Firmware Hub and model overview](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/)
- [Official ESPHome display cookbook](https://wiki.seeedstudio.com/reterminal_e10xx_esphome/)
- [ESPHome peripherals, battery and low-power cookbook](https://wiki.seeedstudio.com/reterminal_e10xx_with_esphome_advanced/)
- [Seeed Studio Arduino guide](https://wiki.seeedstudio.com/reterminal_e10xx_with_arduino/)

## Battery life and practical limitations

The E1001 includes a 2000mAh battery. Seeed advertises up to three months of battery life, but this is a manufacturer estimate rather than a guaranteed runtime. Refresh frequency, Wi-Fi activity, firmware, peripheral use and operating conditions all affect actual consumption.

Keep these limitations in mind when planning a project:

- **Monochrome only:** the panel has four grayscale levels, not full color.
- **No capacitive touch:** it is not suitable when users must tap directly on the display.
- **Moderate update speed:** partial refresh is useful for status changes, but the display is not intended for animation.
- **Dashboard density:** the 7.5-inch, 800 × 480 panel can become restrictive when a layout contains many small widgets or long labels.
- **Battery estimates vary:** frequent wireless communication and screen updates can shorten runtime considerably.

## Is the reTerminal E1001 right for your project?

The E1001 is a strong candidate when the priority is a compact, readable, low-power information display with partial refresh. It is particularly appropriate for text-heavy dashboards, calendars, reminders and status boards that change periodically.

Choose another model if the project requirements point elsewhere:

- Choose the **E1002** for a compact full-color Spectra 6 display and content that changes infrequently.
- Choose the **E1003** for a larger, higher-resolution monochrome screen with capacitive touch.
- Choose the **E1004** for a much larger full-color display.

For a side-by-side assessment of display size, color, touch support, refresh behavior, battery and software compatibility, see the [Embedded Nerd reTerminal E Series comparison](/seeed-reterminal-e-series-comparison/).

## Where to buy

Check the official Seeed Studio listing for the current price, stock, shipping destination and package contents.

[Buy the reTerminal E1001 from Seeed Studio](/go/hardware/seeed-reterminal-e1001/)

## Explore the other reTerminal E Series models

- [reTerminal E1002](/products/seeed-reterminal-e1002/) — 7.3-inch Spectra 6 full-color ePaper.
- [reTerminal E1003](/products/seeed-reterminal-e1003/) — 10.3-inch monochrome ePaper with capacitive touchscreen.
- [reTerminal E1004](/products/seeed-reterminal-e1004/) — 13.3-inch Spectra 6 full-color ePaper.

See the [complete reTerminal E Series comparison](/seeed-reterminal-e-series-comparison/) to decide which model best matches your project.
