---
layout: product
lang: en
locale: en-US
page_id: product-guition-jc8012p4a1c
translation_id: guition-jc8012p4a1c
available_languages:
  - en
english_url: /products/guition-jc8012p4a1c/
internal_links: true
title: "Guition JC8012P4A1C ESP32-P4 10.1-Inch Display"
product_verdict: "A large 10.1-inch portrait MIPI-DSI touchscreen built around ESP32-P4 with an ESP32-C6 for wireless connectivity. The Y and Y1 purchase variants differ in included hardware, so check the exact bundle before ordering."
seo_title: "Guition JC8012P4A1C Review: ESP32-P4 10.1-Inch Display"
seo_description: "Guition JC8012P4A1C 10.1-inch ESP32-P4 display: 800×1280 IPS, MIPI-DSI, ESP32-C6 Wi-Fi, 32MB PSRAM, 16MB Flash, Y/Y1 variants and ESPHome revision notes."
product_id: guition-jc8012p4a1c
category: Displays
manufacturer: "Guition"
alt: "Guition JC8012P4A1C 10.1-inch ESP32-P4 touchscreen display module"
excerpt: "Guition JC8012P4A1C with ESP32-P4, ESP32-C6, 10.1-inch 800×1280 IPS MIPI-DSI display, 32MB PSRAM and 16MB Flash."
description: "A 10.1-inch 800×1280 IPS MIPI-DSI touchscreen module powered by ESP32-P4, with ESP32-C6 wireless connectivity, 32MB PSRAM and 16MB Flash."
categories:
  - Displays
  - ESP32
  - ESP32-P4
  - Smart Home
tags:
  - ESP32-P4
  - ESP32-C6
  - Guition
  - JC8012P4A1C
  - 10.1-inch
  - 800x1280
  - MIPI-DSI
  - IPS
  - LVGL
  - ESPHome
  - Home Assistant
permalink: /products/guition-jc8012p4a1c/
specifications:
  - name: Main processor
    value: "ESP32-P4 dual-core RISC-V MCU"
  - name: Wireless processor
    value: "ESP32-C6"
  - name: CPU frequency
    value: "Up to 360 MHz (manufacturer specification)"
  - name: PSRAM
    value: "32 MB"
  - name: Flash
    value: "16 MB"
  - name: Display size
    value: "10.1 inches"
  - name: Resolution
    value: "800 × 1280 pixels"
  - name: Display type
    value: "IPS TFT, portrait orientation"
  - name: Display interface
    value: "MIPI-DSI, 2 lanes"
  - name: Display controller
    value: "JD9365"
  - name: Touch
    value: "Capacitive; GSL3680 controller reported for this board"
  - name: Wireless
    value: "Wi-Fi 6 and Bluetooth 5.4 via ESP32-C6"
  - name: Expansion
    value: "TF / microSD slot, GPIO and UART interfaces"
  - name: Power
    value: "5V USB-C"
links:
  - title: "GUITION manufacturer product page"
    icon: "fas fa-book"
    description: "Manufacturer specifications and model information for the 10.1-inch JC8012P4A1C display."
    url: "https://www.guition.com/esp32p4-display-module/10-1-inch-esp32p4-display-module"
  - title: "ESPHome MIPI-DSI display documentation"
    icon: "fab fa-github"
    description: "Display driver documentation, including the JC8012P4A1 hardware revision distinction."
    url: "https://next.esphome.io/components/display/mipi_dsi/"
  - title: "ESP32-P4 Weather Station project"
    icon: "fas fa-cloud-sun"
    description: "A real project using the Guition 10.1-inch display as an alternative panel."
    url: "https://www.haraldkreuzer.net/en/news/guition-jc8012p4a1c-display-weather-station-30"
related:
  - guition-jc8048w550
  - waveshare-esp32-p4-wifi6-touch-lcd-7b
---
The **Guition JC8012P4A1C** is a 10.1-inch ESP32-P4 display module designed for larger embedded interfaces. It combines a portrait 800×1280 IPS touchscreen with an ESP32-P4 main processor and an ESP32-C6 wireless companion, plus 32MB PSRAM and 16MB Flash.

Unlike the more common ESP32-S3 display boards, this is an ESP32-P4 platform using a MIPI-DSI display connection. That makes it interesting for advanced LVGL interfaces, smart-home control panels, industrial HMIs and projects that need a large, high-resolution portrait screen.

## Which Guition JC8012P4A1C version should you buy?

The two purchase options below are the AliExpress affiliate listings supplied for this page. The main difference to check is whether the package includes the battery and speaker hardware.

- **With battery and speaker (Y1 / V3 offer):** choose this listing if you want the bundle that includes the battery-related hardware and speaker components. The seller's selected package contents should still be checked before checkout.
- **Without battery and speaker (Y offer):** the lower-accessory configuration. Do not assume that a battery or speaker is included just because the board has the corresponding connectors or circuitry.

The manufacturer documentation distinguishes **JC8012P4A1C_I_W_Y** and **JC8012P4A1C_I_W_Y1**, with Y1 identified as the battery-equipped version. The exact seller SKU and package contents matter: check the rear label, selected option and listing photos rather than relying only on the broad JC8012P4A1C name.

## Main hardware specifications

| Feature | Specification |
|---|---|
| Main MCU | ESP32-P4, dual-core RISC-V |
| Wireless MCU | ESP32-C6 |
| Display | 10.1-inch IPS TFT |
| Resolution | 800 × 1280 pixels |
| Display interface | MIPI-DSI, two lanes |
| Display controller | JD9365 |
| Touch | Capacitive |
| Touch controller | GSL3680 (reported in the project implementation) |
| PSRAM | 32MB |
| Flash | 16MB |
| Wireless | Wi-Fi 6 and Bluetooth 5.4 via ESP32-C6 |
| Power input | 5V USB-C |
| Expansion | TF card, GPIO, UART and board-level connectors |

The manufacturer lists a 216.58 × 135.36mm effective display area and a 242.80 × 158.70mm module outline. Confirm the mechanical drawing for your exact board and enclosure before designing a mounting system.

## ESP32-P4 and ESP32-C6 architecture

The ESP32-P4 is the main application processor. It handles the display and application workload, while the ESP32-C6 provides wireless connectivity. This split is important: Wi-Fi and Bluetooth are supplied by the companion C6 rather than being integrated into the P4 itself.

The board is therefore a more capable platform than a typical small ESP32 touchscreen, but it also has a more involved hardware and software stack. Check the manufacturer's examples and the community support available for the exact board revision before committing to a project.

## MIPI-DSI display and touch

The 10.1-inch panel uses an 800×1280 portrait resolution and the JD9365 display controller over a two-lane MIPI-DSI connection. MIPI-DSI is different from the RGB interface used by many ESP32-S3 display modules, so firmware configuration and display initialization are not interchangeable.

The touch controller reported for this board is the GSL3680. This is worth checking before choosing a framework: support for the display panel does not automatically mean that the touch controller is supported by the same driver or configuration.

## Hardware revisions: V1, V2 and V3

Do not treat the Y/Y1 suffix and V1/V2/V3 labels as interchangeable:

- **Y / Y1** identify the manufacturer model variants; the manufacturer documentation identifies Y1 as the version with battery.
- **V1 / V2** can refer to hardware/display revisions. ESPHome's MIPI-DSI documentation notes that JC8012P4A1 units from batch 2624 onward should use the `JC8012P4A1-V2` display model, while earlier batches use `JC8012P4A1`. Choosing the wrong panel model can result in horizontal lines.
- **V3** appears in seller SKU/revision labels. Confirm the exact model and batch printed on the rear sticker; do not assume that every listing using V3 has identical accessories or firmware requirements.

For ESPHome, use the batch information on the rear label and follow the current MIPI-DSI component documentation. A correct board selection is important because the display initialization parameters differ between revisions.

## ESPHome, LVGL and project examples

The JC8012P4A1C is suitable for projects based on ESP-IDF and LVGL, and the manufacturer also lists Arduino IDE and MicroPython support. However, the display's MIPI-DSI interface and the GSL3680 touch controller make it important to start from a configuration intended for this board.

One practical example is the **ESP32-P4 Weather Station 3.0**, which has been adapted to use the Guition 10.1-inch display as an alternative to the Waveshare panel. The project demonstrates that this display can be used in a real LVGL-based embedded interface, while also documenting board-specific display timing, backlight control and touch-driver work.

Read the [Embedded Nerd ESP32-P4 Weather Station architecture article](/esp32-p4-weather-station/) for a broader explanation of the project's multi-controller design. For the Guition-specific implementation and its engineering trade-offs, see [Harald Kreuzer's display notes](https://www.haraldkreuzer.net/en/news/guition-jc8012p4a1c-display-weather-station-30).

## What can you build with it?

- **Home Assistant wall panels:** a large portrait dashboard for room controls, climate, lighting and energy data.
- **Weather stations:** detailed forecasts, sensor readings, charts and status information.
- **Industrial HMIs:** control and monitoring interfaces with room for multiple data panels.
- **Smart-home controllers:** a central touchscreen for automation and connected devices.
- **LVGL projects:** custom graphical interfaces that benefit from a high-resolution 10.1-inch screen.

## Buying considerations

Before ordering, check the following:

1. Select the correct package: with battery and speaker, or without those accessories.
2. Check the exact model suffix (Y or Y1) and the full SKU shown by the seller.
3. Check the rear label and hardware batch if you need to select an ESPHome display revision.
4. Confirm what is included in the box: display, mainboard, battery, speaker, cables and any enclosure parts.
5. Check the final price, VAT, shipping and delivery terms for your destination.

The two purchase buttons in the product box open the affiliate listings supplied for the corresponding configurations. AliExpress may change the selected variant or package options, so verify the final selection at checkout.

## FAQ

### Does the Guition JC8012P4A1C use an ESP32-P4?

Yes. The ESP32-P4 is the main processor. An ESP32-C6 companion provides wireless connectivity.

### Does it have Wi-Fi and Bluetooth?

Yes. The ESP32-C6 provides Wi-Fi 6 and Bluetooth 5.4 connectivity.

### What is the display resolution?

The 10.1-inch IPS panel has an 800×1280 pixel resolution and is normally used in portrait orientation.

### Does it use MIPI-DSI?

Yes. The display uses a two-lane MIPI-DSI connection and the JD9365 display controller.

### What is the difference between Y and Y1?

The manufacturer's documentation identifies Y1 as the battery-equipped variant. Check the seller's exact package contents, particularly whether the battery and speaker are included.

### Can it run ESPHome?

ESPHome documents MIPI-DSI display support and identifies the JC8012P4A1 display revision distinction. You must select the correct model for the hardware batch, and separately confirm touch-controller support for your intended configuration.

### Is it suitable for Home Assistant?

It can be used as the hardware basis for a custom Home Assistant interface, typically with LVGL and an appropriate firmware implementation. It is not a Linux tablet and does not simply run a browser-based Home Assistant dashboard.

## Compare other ESP32 touchscreen displays

| Board | Display | Main platform | Best suited to |
|---|---|---|---|
| **Guition JC8012P4A1C** | 10.1-inch, 800×1280, MIPI-DSI | ESP32-P4 + ESP32-C6 | Large portrait HMI and advanced LVGL projects |
| [Guition JC8048W550](/products/guition-jc8048w550/) | 5-inch, 800×480 | ESP32-S3 | Smaller landscape dashboards |
| [Waveshare ESP32-P4 7-inch display](/products/waveshare-esp32-p4-wifi6-touch-lcd-7b/) | 7-inch, 1024×600 | ESP32-P4 | Alternative P4 touchscreen format |

