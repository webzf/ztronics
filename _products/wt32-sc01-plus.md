---
layout: product
internal_links: true
title: "WT32-SC01 PLUS: ESP32-S3 3.5-inch Touchscreen"
product_verdict: "A compact ESP32-S3 smart panel with a 3.5-inch 480×320 capacitive touchscreen, microSD, audio and expansion connectors. A promising all-in-one HMI, but check the exact board revision and software path before buying."
editorial_review:
  author: "Embedded Nerd"
  summary: "The WT32-SC01 PLUS (also sold as the Smart Panlee SC01 Plus) combines an ESP32-S3, a 3.5-inch 480×320 IPS touchscreen, capacitive touch, microSD storage and audio hardware in a framed panel. Its native USB connection and exposed expansion headers make it useful for custom interfaces, control panels and embedded projects. The main buying consideration is software compatibility: display, touch and peripheral configuration must match the exact board revision."
  methodology: "This editorial assessment is based on the board photographs supplied for this listing, the WT32-SC01 PLUS datasheet and publicly available development documentation. Embedded Nerd has not physically tested this specific unit."
  pros:
    - "Integrated 3.5-inch 480×320 capacitive touchscreen and ESP32-S3"
    - "16MB Flash and 2MB PSRAM on the documented N16R2 configuration"
    - "microSD slot, speaker connection and exposed expansion/debug connectors"
    - "Native USB connection for programming and serial/JTAG access"
  cons:
    - "The 8-bit parallel display bus uses many GPIOs, limiting spare pins"
    - "ESPHome configuration depends on a compatible display driver and version"
    - "Connector labels and peripheral support should be checked against the exact PCB revision"
seo_title: "WT32-SC01 PLUS: ESP32-S3 Touchscreen Specs & Review"
seo_description: "Explore the WT32-SC01 PLUS / Smart Panlee SC01 Plus: 3.5-inch 480×320 touch display, ESP32-S3, pinout, microSD, audio and ESPHome support."
product_id: wt32-sc01-plus
category: Displays
manufacturer: "Wireless-Tag / Smart Panlee"

image: "/assets/images/products/wt32-sc01-plus-board.webp"
header:
  teaser: "/assets/images/products/wt32-sc01-plus-board.webp"
  og_image: "/assets/images/products/wt32-sc01-plus-board.webp"
  og_image_alt: "WT32-SC01 PLUS Smart Panlee ESP32-S3 touchscreen board and included cables"
alt: "WT32-SC01 PLUS Smart Panlee ESP32-S3 touchscreen development board"

excerpt: "WT32-SC01 PLUS smart panel with ESP32-S3, 3.5-inch 480×320 IPS capacitive touchscreen, 16MB Flash, 2MB PSRAM, microSD and audio."
description: "The WT32-SC01 PLUS, also known as the Smart Panlee SC01 Plus, is an ESP32-S3 smart panel with a 3.5-inch 480×320 IPS touchscreen, FT6336U capacitive touch, 16MB Flash, 2MB PSRAM, microSD storage, audio output and expansion connectors."

categories:
  - Displays
  - ESP32
  - ESP32-S3
  - Smart Home
tags:
  - WT32-SC01 PLUS
  - Smart Panlee SC01 Plus
  - ESP32-S3
  - Touchscreen
  - 3.5-inch
  - 480x320
  - ST7796UI
  - FT6336U
  - ESPHome
  - Home Assistant
  - LVGL
  - microSD
  - HMI

permalink: /products/wt32-sc01-plus/

specifications:
  - name: Processor
    value: "ESP32-S3 / WT32-S3-WROVER-N16R2 module (documented configuration)"
  - name: Flash
    value: "16 MB"
  - name: PSRAM
    value: "2 MB QSPI"
  - name: Display Size
    value: "3.5 inches"
  - name: Display Type
    value: "IPS TFT LCD"
  - name: Resolution
    value: "480 × 320 pixels"
  - name: Display Controller
    value: "ST7796UI"
  - name: Display Interface
    value: "8-bit 8080 parallel"
  - name: Touch
    value: "Capacitive, FT6336U over I²C"
  - name: Wireless
    value: "2.4 GHz Wi-Fi and Bluetooth LE"
  - name: Storage
    value: "microSD card, SPI interface"
  - name: Audio
    value: "I²S audio amplifier; speaker connection"
  - name: USB
    value: "USB Type-C, native ESP32-S3 USB"
  - name: Power
    value: "5V input; use a suitable regulated USB supply"
  - name: Dimensions
    value: "Approximately 92 × 60 × 10.8 mm; confirm the enclosure/revision"

links:
  - title: "WT32-SC01 PLUS datasheet"
    icon: "fas fa-book"
    description: "Hardware specifications, connectors and GPIO assignments."
    url: "https://img01.71360.com/w3/77q677/20241031/bf724a7a164740edb1896e09c5ea50d5.pdf"
  - title: "RIOT OS board documentation"
    icon: "fas fa-microchip"
    description: "Board overview, pin assignments and native USB flashing notes."
    url: "https://doc.riot-os.org/boards/esp32s3-wt32-sc01-plus/"
  - title: "ESPHome WT32-SC01 Plus configuration reference"
    icon: "fas fa-code"
    description: "Community configuration notes for the display and touch hardware."
    url: "https://lvgl.espboards.dev/help/buying-guide"

related:
  - guition-esp32-s3-4848s040
  - sunton-esp32-8048s043c
  - waveshare-esp32-s3-touch-lcd-4-3
  - esp32-2432s028-2-8-cyd
---

The **WT32-SC01 PLUS** is an ESP32-S3 smart panel with an integrated 3.5-inch capacitive touchscreen. It is also sold under the **Smart Panlee SC01 Plus** name. Do not confuse it with the original WT32-SC01: the PLUS uses a different ESP32 platform and has its own display, touch and GPIO configuration.

![WT32-SC01 PLUS board and screen assembly](/assets/images/products/wt32-sc01-plus-board.webp)

## Is the WT32-SC01 PLUS worth buying?

The WT32-SC01 PLUS is worth considering when you want a ready-made touchscreen front end rather than wiring a separate display, touch controller and ESP32 board. It is a good fit for custom HMIs, smart-home control panels, printer interfaces and compact IoT dashboards.

The important trade-off is GPIO availability. The LCD uses an 8-bit 8080 parallel bus, and the touch controller, SD card and audio circuitry also occupy ESP32-S3 pins. Check the pinout before planning additional sensors or peripherals.

## Specifications at a glance

| Specification | Details |
|---|---|
| MCU | ESP32-S3 |
| Module configuration | WT32-S3-WROVER-N16R2 |
| Flash / PSRAM | 16MB / 2MB |
| Display | 3.5-inch IPS TFT |
| Resolution | 480 × 320 |
| Display controller | ST7796UI |
| Display interface | 8-bit 8080 parallel |
| Touch | Capacitive FT6336U, I²C |
| Storage | SPI microSD card slot |
| Audio | I²S amplifier and speaker connector |
| USB | USB Type-C, native USB |
| Wireless | Wi-Fi and Bluetooth LE |

The values above describe the documented N16R2 hardware configuration. Seller listings and board revisions can vary, so compare the PCB marking and module label with the documentation before ordering.

## Board, connectors and included cables

The supplied photographs show the rear of the panel, the ESP32-S3 module, microSD slot, USB-C connector and several board-to-board expansion connectors. The pictured package also includes USB and multi-wire connection cables; check the selected AliExpress bundle to confirm what is included.

![WT32-SC01 PLUS rear PCB, connectors and supplied cables](/assets/images/products/wt32-sc01-plus-connections.webp)

The board exposes several connector groups:

- **EXT expansion:** six GPIO signals are documented on the extension connector: GPIO10, GPIO11, GPIO12, GPIO13, GPIO14 and GPIO21, alongside 5V and GND.
- **DEBUG:** provides power, UART0 TX/RX, reset/enable and boot signals for development and recovery.
- **microSD:** SPI-connected card slot for local data, assets or application files.
- **Speaker:** audio output connection driven by the onboard I²S audio amplifier.
- **USB-C:** connected to the ESP32-S3 native USB interface on the documented design.

The PCB in the supplied photograph has a connector area marked **485**. However, documentation differs on whether an RS485 transceiver/interface is actually supported on every board revision. Do not connect an RS485 bus based on the silkscreen alone; verify the schematic and components fitted to your exact PCB first.

## Display and capacitive touch

The 3.5-inch IPS panel has a 480 × 320 resolution and uses the ST7796UI display controller. The LCD is connected through an 8-bit 8080-style parallel bus, not SPI. This provides a practical interface for graphical applications but consumes a substantial number of GPIOs.

Touch input is handled by the FT6336U capacitive controller over I²C. The touch bus and reset/interrupt signals must be configured for this board rather than copied from the original WT32-SC01 or another ESP32 display.

For a wider comparison of ESP32 touchscreen hardware, see the [ESP32 touchscreen displays guide](/esp32-touchscreen-displays-guide/). If you prefer a square 4-inch interface, compare the [Guition ESP32-S3-4848S040](/products/guition-esp32-s3-4848s040/), which has a different display format and capacitive touch.

## ESPHome, Home Assistant and LVGL

The WT32-SC01 PLUS can be used as a Home Assistant control panel, but the display driver and configuration are the critical part. ESPHome's display support has evolved, and recent community configuration references describe a supported path for the WT32-SC01-PLUS model on newer ESPHome releases.

Before flashing:

1. Confirm that your board is the **WT32-SC01 PLUS**, not the original WT32-SC01.
2. Check the ESPHome version required by the selected display model/configuration.
3. Enable PSRAM with the mode appropriate to the module fitted to your board.
4. Match the display bus, ST7796 controller, FT6336U touch pins and backlight configuration to the PLUS pinout.
5. Compile and test display and touch separately before adding Home Assistant entities or a full LVGL interface.

A community ESPHome/LVGL configuration is a useful starting point, not a guarantee that every firmware version or board revision will work unchanged. Check the current component documentation and configuration notes before building on it.

## Arduino, ESP-IDF and other development options

The ESP32-S3 can be developed with Arduino IDE and ESP-IDF. RIOT OS also publishes a board definition for the WT32-SC01 PLUS, including its GPIO assignments and native USB flashing method. The Smart Panlee board-support package in the Espressif Component Registry provides another ESP-IDF-oriented route for display, touch, backlight, audio and microSD integration.

For a new project, start with a known-good example for the exact board revision. The parallel LCD bus and touch controller make a generic ESP32-S3 display example an unreliable drop-in replacement.

## Example application: 3D printer touchscreen

The supplied usage photograph shows the panel running a 3D-printer interface with material and spool controls. This is a useful example of the kind of dedicated interface the board can host: status information, touch targets and workflow controls can all fit on the integrated 480 × 320 screen.

![WT32-SC01 PLUS used as a 3D printer touchscreen interface](/assets/images/products/wt32-sc01-plus-3d-printer-interface.webp)

## WT32-SC01 PLUS vs other ESP32 touchscreen boards

| Board | Display | Best suited to |
|---|---|---|
| **WT32-SC01 PLUS** | 3.5-inch, 480 × 320 | Integrated smart panel with capacitive touch, SD and audio |
| [Guition ESP32-S3-4848S040](/products/guition-esp32-s3-4848s040/) | 4-inch, 480 × 480 | Square Home Assistant dashboards and LVGL interfaces |
| [Sunton ESP32-8048S043C](/products/sunton-esp32-8048s043c/) | 4.3-inch, 800 × 480 | Wider dashboard and HMI layouts |
| [Waveshare ESP32-S3-Touch-LCD-4.3](/products/waveshare-esp32-s3-touch-lcd-4-3/) | 4.3-inch, 800 × 480 | Larger ESP32-S3 touchscreen projects |

Choose the WT32-SC01 PLUS when its 3.5-inch format and integrated connectors suit the project. Choose a larger display when you need more room for dashboards or detailed controls.

## Where to buy the WT32-SC01 PLUS

Use the AliExpress offer below and check the exact model name, PCB revision, package contents and final delivered price before checkout. Do not select a listing for the original WT32-SC01 by mistake.

Embedded Nerd may earn a commission from qualifying purchases at no extra cost to you.

## Frequently asked questions

### Is the WT32-SC01 PLUS the same as the original WT32-SC01?

No. The PLUS version is based on the ESP32-S3 and has a different display and hardware configuration. Check the model name and board revision before using a pinout or firmware intended for the original WT32-SC01.

### What resolution does the WT32-SC01 PLUS display have?

It uses a 3.5-inch IPS touchscreen with a 480 × 320 pixel resolution and an ST7796UI display controller.

### Does it have capacitive touch?

Yes. The documented PLUS configuration uses an FT6336U capacitive touch controller connected over I²C.

### Does it support ESPHome and Home Assistant?

Community configurations are available for ESPHome and LVGL. Check the required ESPHome version and use the exact PLUS display, touch and PSRAM settings for your board revision.

### Can I use Arduino IDE or ESP-IDF?

Yes. The ESP32-S3 platform supports Arduino and ESP-IDF development. The Espressif Component Registry also lists a Smart Panlee SC01 Plus board-support package for ESP-IDF.

### Does it include RS485?

Do not assume that it does. Some board revisions have a connector marked 485, but available documentation does not consistently confirm a working onboard RS485 interface. Check the exact schematic and fitted components before connecting an RS485 network.

### Can I connect extra sensors and modules?

Yes, through the exposed expansion connectors, but the display, touch, SD card and audio hardware already use many GPIOs. Check the complete pinout and avoid using pins assigned to onboard functions.

## Documentation and development resources

- [WT32-SC01 PLUS datasheet (PDF)](https://img01.71360.com/w3/77q677/20241031/bf724a7a164740edb1896e09c5ea50d5.pdf)
- [RIOT OS WT32-SC01 PLUS board documentation](https://doc.riot-os.org/boards/esp32s3-wt32-sc01-plus/)
- [ESPHome/LVGL configuration notes](https://lvgl.espboards.dev/help/buying-guide)
- [Smart Panlee SC01 Plus ESP-IDF board support package](https://components.espressif.com/components/espp/smartpanlee-sc01-plus)

*Specifications and compatibility notes are based on the cited documentation. Verify the exact PCB revision and seller bundle before ordering.*
