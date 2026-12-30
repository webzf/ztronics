---
layout: product
internal_links: true
page_id: product-seeed-reterminal-e1002
translation_id: seeed-reterminal-e1002
available_languages: [en, de, es, fr, it, nl, pl, pt]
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
seo_title: "Seeed reTerminal E1002: Spectra 6 Color ePaper"
seo_description: "Explore the 7.3-inch Spectra 6 color ePaper display, ESP32-S3 hardware, refresh limitations, ESPHome setup and practical E1002 project ideas."
product_id: seeed-reterminal-e1002
category: Displays
manufacturer: "Seeed Studio"
image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/25.jpg"
alt: "Seeed Studio reTerminal E1002 7.3-inch Full-Color ePaper Display"
excerpt: "A 7.3-inch Spectra 6 color ESP32-S3 ePaper terminal for photo frames, visual notices and dashboards that update occasionally."
description: "A 7.3-inch Spectra 6 full-color ESP32-S3 ePaper terminal for photo frames, notices and dashboards with infrequent updates."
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
The Seeed Studio reTerminal E1002 is a 7.3-inch full-color ePaper terminal built around an ESP32-S3. Its E Ink Spectra 6 panel is the reason to choose this model: it can present color photographs, artwork, recipes, visual notices and dashboards where color helps communicate information.

The key trade-off is refresh behavior. The E1002 uses **full-screen refresh only** and does not support partial refresh. Seeed publishes an approximate 15–20 second refresh time, so this model is better for content that changes occasionally than for rapidly changing status panels or interactive interfaces.

## What Spectra 6 color means in practice

The E1002 uses a 7.3-inch E Ink Spectra 6 display with an 800 × 480 resolution. Compared with a four-level monochrome panel, color gives a project more visual options: photographs, illustrations, recipes, notices and layouts that use color to separate categories.

It is best to treat the E1002 as a low-power visual canvas rather than a conventional tablet or monitor. Color ePaper is suited to images and information that can remain on screen for a while; it is not designed for video, animation or rapid feedback.

Good project ideas include:

- **Digital photo frame:** rotate photographs or artwork at planned intervals.
- **Visual notice board:** display announcements, menus, reminders or event information.
- **Recipes and reference cards:** use color to distinguish ingredients, steps and warnings.
- **Occasionally updated dashboards:** show daily summaries, schedules or energy information that does not need constant refresh.
- **Educational displays:** present diagrams, maps and visual material in a format that remains visible without continuous backlighting.

## Full-screen refresh and interface design

Seeed publishes an approximate 15–20 second full-refresh time for the E1002. The panel does not support partial refresh, so changing one value still involves refreshing the full display.

This has direct consequences for interface design:

- Group information into stable screens rather than frequently changing widgets.
- Avoid designs that imply immediate feedback after every interaction.
- Schedule updates around meaningful changes, such as a new notice, image or daily summary.
- Keep animations and rapidly changing counters out of the interface.
- Allow for the refresh cycle when deciding how often Home Assistant or another source should send new content.

Actual refresh behavior depends on the content, firmware and implementation. The published figure is useful for planning, not a guaranteed end-to-end update time.

If quicker updates and monochrome readability matter more than color, consider the [reTerminal E1001](/products/seeed-reterminal-e1001/). If the project needs a larger color canvas, compare the [reTerminal E1004](/products/seeed-reterminal-e1004/).

If you are comparing color ePaper with a more conventional DIY monochrome dashboard, also consider the [TRMNL BYOD 7.5-inch e-paper kit](/products/trmnl-byod-7-5-og-diy-kit/). It is a separate XIAO ESP32-S3 Plus-based platform and does not offer the E1002's Spectra 6 color panel.

## ESPHome configuration for the E1002

Seeed includes the E1002 in its reTerminal E-Series ESPHome resources. It can be connected to Home Assistant through ESPHome, with the model selected in the Seeed Firmware Hub and the required onboard features enabled in the generated configuration.

A practical setup sequence is:

1. Open the [Seeed reTerminal E Series documentation](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/).
2. Select **reTerminal E1002** in the E-Series Firmware Hub workflow.
3. Enable only the hardware features needed by the project and generate the matching configuration.
4. Add the configuration to the ESPHome dashboard in Home Assistant.
5. Test a simple, mostly static screen before adding scheduled image or dashboard updates.

The E1002 has **no capacitive touchscreen**. Plan for displayed information and the physical controls or peripherals supported by the selected firmware; do not design the project around tapping the display.

Check the latest Seeed cookbook for firmware and component requirements before flashing:

- [reTerminal E Series Firmware Hub and model overview](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/)
- [Official ESPHome display cookbook](https://wiki.seeedstudio.com/reterminal_e10xx_esphome/)
- [ESPHome peripherals, battery and low-power cookbook](https://wiki.seeedstudio.com/reterminal_e10xx_with_esphome_advanced/)
- [Seeed Studio Arduino guide](https://wiki.seeedstudio.com/reterminal_e10xx_with_arduino/)

## Color limitations and battery expectations

Spectra 6 is the main reason to select the E1002, but color ePaper has practical limits. The display is not intended to reproduce the brightness, saturation or motion of an LCD or OLED. Choose images and layouts with the panel's color rendering and full-refresh behavior in mind.

The E1002 includes a 2000mAh battery. Seeed publishes an estimate of up to three months, but this is not a guaranteed runtime. Frequent full-screen refreshes, Wi-Fi activity, firmware and peripheral use all affect battery consumption. A project that changes images often should not assume it will achieve the maximum advertised battery life.

Other limitations to consider:

- **No partial refresh:** every screen update requires a full refresh.
- **Slower visual updates:** allow for the published 15–20 second refresh cycle.
- **No capacitive touch:** the display itself is not a touch-control surface.
- **Not for animation:** frequent frame changes are a poor fit for this panel.
- **Color needs suitable content:** color is most useful for images, diagrams and notices, not necessarily for text-heavy status screens.

## Is the reTerminal E1002 right for your project?

Choose the E1002 when color materially improves the information being displayed and the content can remain on screen between full refreshes. It is a good fit for a photo-style display, visual notice board, recipe screen or dashboard built around occasional updates.

It is less suitable when the project depends on frequent changes, direct touch input or rapid interaction. In those cases, a monochrome partial-refresh model or a conventional touchscreen may be a better fit.

Consider the other E Series models if your priorities differ:

- Choose the **E1001** for a compact monochrome display with partial refresh.
- Choose the **E1003** for a large monochrome display with capacitive touch and partial refresh.
- Choose the **E1004** for a much larger Spectra 6 color display.

For a complete side-by-side comparison of screen size, color, touch, refresh behavior, battery and software compatibility, see the [Embedded Nerd reTerminal E Series comparison](/seeed-reterminal-e-series-comparison/).

## Where to buy

Check the official Seeed Studio listing for the current price, stock, shipping destination and package contents.

[Buy the reTerminal E1002 from Seeed Studio](/go/hardware/seeed-reterminal-e1002/)

## Explore the other reTerminal E Series models

- [reTerminal E1001](/products/seeed-reterminal-e1001/) — 7.5-inch monochrome ePaper with partial refresh.
- [reTerminal E1003](/products/seeed-reterminal-e1003/) — 10.3-inch monochrome ePaper with capacitive touchscreen.
- [reTerminal E1004](/products/seeed-reterminal-e1004/) — 13.3-inch Spectra 6 full-color ePaper.

See the [complete reTerminal E Series comparison](/seeed-reterminal-e-series-comparison/) to choose the model that best matches your display and update requirements.
