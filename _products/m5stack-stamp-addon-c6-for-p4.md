---
layout: product
internal_links: true
title: "M5Stack Stamp-AddOn C6 For P4: CoreP4X Wi-Fi 6 Expansion"
product_verdict: "The optional Wi-Fi 6 module for M5Stack CoreP4X. It adds 2.4 GHz wireless connectivity through the Stamp-P4X SDIO expansion interface; it is not included with the CoreP4X."
seo_title: "M5Stack Stamp-AddOn C6 For P4 (A172): CoreP4X Wi-Fi"
seo_description: "M5Stack Stamp-AddOn C6 For P4 A172 adds 2.4 GHz Wi-Fi 6 to CoreP4X through ESP-Hosted SDIO. Specs, compatibility, setup and buying link."
page_id: product-m5stack-stamp-addon-c6-for-p4
product_id: m5stack-stamp-addon-c6-for-p4
category: LoRa & Wireless Devices
manufacturer: "M5Stack"
alt: "M5Stack Stamp-AddOn C6 For P4 A172 Wi-Fi expansion module"
image: "https://m5stack-doc.oss-cn-shenzhen.aliyuncs.com/1220/A172_main-pictures_01.webp"
header:
  teaser: "https://m5stack-doc.oss-cn-shenzhen.aliyuncs.com/1220/A172_main-pictures_01.webp"
  og_image: "https://m5stack-doc.oss-cn-shenzhen.aliyuncs.com/1220/A172_main-pictures_01.webp"
  og_image_alt: "M5Stack Stamp-AddOn C6 For P4 module showing ESP32-C6 and SDIO connector"
excerpt: "The M5Stack Stamp-AddOn C6 For P4 (A172) adds 2.4 GHz Wi-Fi 6 to the CoreP4X using an ESP32-C6 module and the Stamp-P4X SDIO interface."
description: "Optional ESP32-C6 Wi-Fi 6 expansion module for M5Stack CoreP4X and compatible Stamp-P4-family hardware."
date: 2026-12-15
categories:
  - ESP32
  - ESP32-C6
  - Wireless
  - M5Stack
tags:
  - M5Stack
  - Stamp-AddOn C6 For P4
  - A172
  - CoreP4X
  - ESP32-C6
  - Wi-Fi 6
  - SDIO
  - ESP-Hosted
permalink: /products/m5stack-stamp-addon-c6-for-p4/
specifications:
  - name: Product SKU
    value: "A172"
  - name: Wireless SoC
    value: "ESP32-C6FH4 / ESP32-C6-MINI-1-N4"
  - name: Flash
    value: "4 MB"
  - name: Wireless protocol
    value: "2.4 GHz Wi-Fi 6"
  - name: Host interface
    value: "SDIO over 20-pin, 0.4 mm board-to-board connector"
  - name: Host communication
    value: "ESP-Hosted SDIO"
  - name: Input voltage
    value: "5 V DC"
  - name: Dimensions
    value: "27.0 × 18.0 × 4.0 mm"
  - name: Weight
    value: "1.6 g"
  - name: Operating temperature
    value: "0–40 °C"
links:
  - title: "M5Stack Stamp-AddOn C6 For P4 Official Documentation"
    icon: "fas fa-book"
    description: "Official specifications, installation diagram, pin map and Arduino example."
    url: "https://docs.m5stack.com/en/stamp/Stamp-AddOn_C6_For_P4"
  - title: "CoreP4X Wi-Fi Guide"
    icon: "fas fa-wifi"
    description: "Official CoreP4X setup requirements and ESP-Hosted SDIO configuration."
    url: "https://docs.m5stack.com/en/arduino/corep4x/wifi"
related:
  - m5stack-corep4x
---

The **M5Stack Stamp-AddOn C6 For P4 (SKU A172)** is an optional wireless expansion module built around the ESP32-C6. It adds **2.4 GHz Wi-Fi 6** to compatible ESP32-P4 hardware through a high-speed SDIO connection.

For Embedded Nerd readers using the **[M5Stack CoreP4X](/products/m5stack-corep4x/)**, this is the dedicated add-on required to enable Wi-Fi. The CoreP4X includes wired 10/100 Mbps Ethernet, but the Wi-Fi module is a separate purchase and is not included in the standard CoreP4X package.

![M5Stack Stamp-AddOn C6 For P4 A172 module with ESP32-C6 and SDIO connector](https://m5stack-doc.oss-cn-shenzhen.aliyuncs.com/1220/A172_main-pictures_01.webp)

### Product views

![M5Stack Stamp-AddOn C6 For P4 module, component side](https://m5stack-doc.oss-cn-shenzhen.aliyuncs.com/1220/A172_main-pictures_04.webp)

![M5Stack Stamp-AddOn C6 For P4 module, connector side](https://m5stack-doc.oss-cn-shenzhen.aliyuncs.com/1220/A172_main-pictures_02.webp)

## What does the Stamp-AddOn C6 For P4 do?

The module uses an **ESP32-C6FH4** wireless controller with 4 MB of Flash. It communicates with the ESP32-P4 host through the Stamp-P4X SDIO expansion interface using the ESP-Hosted architecture.

On the CoreP4X, the module provides the wireless networking capability that the ESP32-P4 itself does not integrate. This makes the combination suitable for connected HMIs, smart-home control panels, networked gateways and edge-AI devices that need both the CoreP4X's processing and display hardware and a 2.4 GHz wireless connection.

## Compatibility with M5Stack CoreP4X

**Officially documented compatibility.** The CoreP4X is based on the Stamp-P4X and has a dedicated expansion interface for the Stamp-AddOn C6 For P4. M5Stack's official [CoreP4X Wi-Fi guide](https://docs.m5stack.com/en/arduino/corep4x/wifi) explicitly states that Wi-Fi requires this module and that it is not included with the CoreP4X.

The module is also documented for the Stamp-P4 family. For the CoreP4X, use the CoreP4X-specific instructions and board configuration rather than assuming that a generic Stamp-P4 example is identical.

**Important:** this is a hardware add-on, not a standalone Wi-Fi development board. It must be installed on a compatible host with the correct board-to-board connection.

## How it connects

The module uses the 20-pin, 0.4 mm SDIO connector. On CoreP4X, the M5Stack board variant defines the ESP-Hosted SDIO pins.

| SDIO signal | CoreP4X ESP32-P4 pin |
|---|---:|
| CLK | GPIO 43 |
| CMD | GPIO 44 |
| D0 | GPIO 45 |
| D1 | GPIO 46 |
| D2 | GPIO 47 |
| D3 | GPIO 48 |
| RESET | GPIO 42 |

Refer to the official [CoreP4X Wi-Fi guide](https://docs.m5stack.com/en/arduino/corep4x/wifi) before installation and firmware configuration. Check the connector orientation and secure the module as shown in M5Stack's installation documentation.

## Specifications

| Parameter | Specification |
|---|---|
| Product name | Stamp-AddOn C6 For P4 |
| SKU | A172 |
| Wireless controller | ESP32-C6FH4 |
| Flash | 4 MB |
| Wi-Fi | 2.4 GHz Wi-Fi 6 |
| Host interface | SDIO |
| Connector | 20-pin, 0.4 mm board-to-board |
| Input voltage | 5 V DC |
| Dimensions | 27.0 × 18.0 × 4.0 mm |
| Weight | 1.6 g |
| Operating temperature | 0–40 °C |

## Arduino setup

M5Stack provides a dedicated CoreP4X Wi-Fi example. The current official guide lists these minimum requirements:

- M5Stack Board Manager version **3.3.10-a or later**.
- Board selection: **M5CoreP4X**.
- M5Unified library version **0.3.1 or later**.
- M5GFX library version **0.3.1 or later**.

The CoreP4X board variant already defines the ESP-Hosted SDIO pins in pins_arduino.h. Follow the official [CoreP4X Wi-Fi example](https://docs.m5stack.com/en/arduino/corep4x/wifi) for the current code and setup process.

## CoreP4X Ethernet vs optional Wi-Fi

You do not need this module if your project only uses the CoreP4X's integrated Ethernet connection.

| Network requirement | Hardware |
|---|---|
| Wired 10/100 Mbps Ethernet | CoreP4X alone |
| 2.4 GHz Wi-Fi 6 | CoreP4X + Stamp-AddOn C6 For P4 |
| Both wired and wireless networking | CoreP4X + Stamp-AddOn C6 For P4 |

The module adds Wi-Fi; it does not replace the Ethernet interface.

## Where to buy the Stamp-AddOn C6 For P4

The AliExpress affiliate link below was supplied for this product. Confirm that the listing and selected option are specifically for **M5Stack Stamp-AddOn C6 For P4 (A172)** before ordering.

[Check the Stamp-AddOn C6 For P4 on AliExpress](https://s.click.aliexpress.com/e/_c3th2nsV){: rel="nofollow sponsored noopener" target="_blank"}

*Affiliate disclosure: Embedded Nerd may earn a commission from qualifying purchases through this link, at no additional cost to you.*

## Frequently asked questions

### Does the M5Stack CoreP4X include Wi-Fi?

No. The CoreP4X includes Ethernet, while Wi-Fi requires the optional Stamp-AddOn C6 For P4 module (A172).

### Is the Stamp-AddOn C6 For P4 compatible with CoreP4X?

Yes. M5Stack's CoreP4X Wi-Fi documentation identifies this exact module as the required Wi-Fi expansion for the CoreP4X.

### Does the module provide 5 GHz Wi-Fi?

No. The published specification is 2.4 GHz Wi-Fi 6.

### Can I use the module by itself?

No. It is an SDIO expansion module and requires a compatible Stamp-P4-family host. It is not a standalone USB or SPI Wi-Fi adapter.

### Do I need the module if I use Ethernet?

No. The CoreP4X has integrated 10/100 Mbps Ethernet. The A172 is only required when you need Wi-Fi.

## Related product

- [M5Stack CoreP4X](/products/m5stack-corep4x/) — the ESP32-P4 touchscreen controller this module adds Wi-Fi to.

