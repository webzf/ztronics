---
layout: product
internal_links: true
title: "M5Stack CoreP4X: ESP32-P4 Touchscreen Controller"
product_verdict: "A compact, unusually complete ESP32-P4 controller for touch HMIs, voice interfaces and wired smart-home or industrial projects. Its strongest advantages are Ethernet, dual microphones with AEC, USB host ports and a square multi-touch display; remember that Wi-Fi requires a separate Stamp-AddOn C6 module."
editorial_review:
  rating: 9.3
  best_rating: 10
  worst_rating: 1
  author: "Embedded Nerd"
  summary: "The M5Stack CoreP4X combines an ESP32-P4NRW32X Stamp-P4X module, a 2.64-inch 480 × 480 multi-touch LCD, Ethernet, dual MEMS microphones with acoustic echo cancellation, a 1 W speaker, motion sensing, RTC, infrared, microSD and multiple USB ports in a compact enclosure. It is particularly interesting for wired smart-home panels, voice terminals and advanced embedded HMIs. The key limitation is that wireless networking is not built in: Wi-Fi requires the optional Stamp-AddOn C6 For P4."
  methodology: "This editorial assessment is based on M5Stack's published product documentation and specifications. Embedded Nerd has not physically tested this unit or the supplied marketplace listing. The score reflects the documented hardware and intended applications, not hands-on performance or long-term reliability."
  pros:
    - "ESP32-P4 dual-core RISC-V processor at up to 400 MHz, with 16 MB Flash and 32 MB PSRAM"
    - "2.64-inch 480 × 480 multi-touch LCD in a CNC-machined aluminium frame"
    - "10/100 Mbps Ethernet, two USB Host ports and a dedicated USB-C debug/device port"
    - "Dual MEMS microphones with acoustic echo cancellation and a 1 W speaker"
    - "Built-in six-axis IMU, RTC, infrared, microSD and MIPI-CSI expansion"
  cons:
    - "Wi-Fi is not built in; the Stamp-AddOn C6 For P4 module is an additional purchase"
    - "The 2.64-inch display is compact and uses MIPI-DSI rather than a simple SPI display interface"
    - "PoE requires a compatible Base PwrCom expansion/base; it is not supplied as an integrated Ethernet PoE input"
    - "ESP32-P4 software and peripheral integration may be more involved than a conventional ESP32-S3 board"
seo_title: "M5Stack CoreP4X: Specs, ESP32-P4 & Buying Guide"
seo_description: "M5Stack CoreP4X specifications: ESP32-P4, 2.64-inch 480×480 multi-touch, Ethernet, dual microphones, USB Host, IMU and optional Wi-Fi expansion."
page_id: product-m5stack-corep4x
product_id: m5stack-corep4x
category: Development Boards
manufacturer: "M5Stack"
alt: "M5Stack CoreP4X compact ESP32-P4 touchscreen IoT controller"
image: "/assets/images/products/m5stack-corep4x.webp"
header:
  teaser: "/assets/images/products/m5stack-corep4x.webp"
  og_image: "/assets/images/products/m5stack-corep4x.webp"
  og_image_alt: "M5Stack CoreP4X ESP32-P4 touchscreen controller with Ethernet and audio"
excerpt: "M5Stack CoreP4X is a compact ESP32-P4 controller with a 2.64-inch 480×480 multi-touch display, Ethernet, dual microphones, speaker, USB Host and expansion interfaces."
description: "A compact ESP32-P4NRW32X controller with a 2.64-inch square touchscreen, Ethernet, voice I/O, USB Host, motion sensing and modular expansion."
date: 2026-12-14
categories:
  - ESP32
  - ESP32-P4
  - Development Boards
  - Displays
  - Smart Home
tags:
  - M5Stack
  - CoreP4X
  - ESP32-P4
  - Stamp-P4X
  - Touchscreen
  - 480x480
  - Ethernet
  - USB Host
  - Voice Assistant
  - Dual Microphone
  - AEC
  - MIPI-DSI
  - MIPI-CSI
  - Arduino
  - ESP-IDF
  - UiFlow2
permalink: /products/m5stack-corep4x/
specifications:
  - name: Product SKU
    value: "C157"
  - name: Core module
    value: "M5Stack Stamp-P4X"
  - name: Main SoC
    value: "ESP32-P4NRW32X, dual-core 32-bit RISC-V up to 400 MHz"
  - name: Low-power processor
    value: "Single-core processor up to 40 MHz"
  - name: Flash
    value: "16 MB"
  - name: PSRAM
    value: "32 MB"
  - name: Display
    value: "2.64-inch LCD touchscreen, 480 × 480"
  - name: Display interface
    value: "2-lane MIPI-DSI, ST7102 driver"
  - name: Touch
    value: "CST3530 capacitive multi-touch, up to 5 touch points"
  - name: Ethernet
    value: "10/100 Mbps, IP101GRI PHY"
  - name: Wi-Fi
    value: "Optional 2.4 GHz Wi-Fi via Stamp-AddOn C6 For P4 (not included)"
  - name: Audio codec
    value: "ES8311, 24-bit I²S"
  - name: Microphones
    value: "Dual MEMS microphones via ES7210, with AEC support"
  - name: Speaker
    value: "1 W at 8 Ω, AW8737A amplifier"
  - name: IMU
    value: "LSM6DS3TR-C, 6-axis"
  - name: RTC
    value: "RX8130CE"
  - name: Infrared
    value: "Integrated IR transmitter and receiver"
  - name: Storage
    value: "microSD card slot"
  - name: USB
    value: "1 × USB-C debug/device and power input; 1 × USB-C Host; 1 × USB-A Host"
  - name: Expansion
    value: "M5-Bus, HY2.0-4P PORT.A, Base PwrCom PoE connector, Wi-Fi expansion and 2-lane MIPI-CSI"
  - name: Power input
    value: "USB-C 5 V, M5-Bus 5 V or 3.7 V battery input"
  - name: Dimensions
    value: "54.0 × 54.0 × 23.5 mm"
  - name: Weight
    value: "51.7 g"
links:
  - title: "M5Stack CoreP4X Official Documentation"
    icon: "fas fa-book"
    description: "Official hardware specifications, pin map, connectors, schematics and setup instructions."
    url: "https://docs.m5stack.com/en/core/CoreP4X"
  - title: "CoreP4X Arduino Quick Start"
    icon: "fas fa-code"
    description: "Official Arduino setup and board support for CoreP4X."
    url: "https://docs.m5stack.com/en/arduino/corep4x/arduino"
  - title: "CoreP4X Wi-Fi Expansion Guide"
    icon: "fas fa-wifi"
    description: "How to add Wi-Fi using the optional Stamp-AddOn C6 For P4."
    url: "https://docs.m5stack.com/en/arduino/corep4x/wifi"
related:
  - m5stack-stamp-addon-c6-for-p4
  - waveshare-esp32-p4-wifi6-touch-lcd-3-4c
  - waveshare-esp32-p4-wifi6-touch-lcd-7b
  - m5stack-cardputer-adv
---

The **M5Stack CoreP4X** is a compact touchscreen IoT controller built around M5Stack's **Stamp-P4X** module and the **ESP32-P4NRW32X** processor. It combines a square 2.64-inch touch display with wired Ethernet, audio input and output, USB Host, motion sensing and several expansion interfaces.

It is designed for projects that need more than a bare microcontroller: smart-home control panels, voice interaction terminals, remote monitoring devices and industrial human-machine interfaces (HMIs).

*Review basis: This assessment is based on M5Stack's published documentation and specifications. Embedded Nerd has not physically tested the CoreP4X.*

![M5Stack CoreP4X ESP32-P4 touchscreen IoT controller](/assets/images/products/m5stack-corep4x.webp)

## Is the M5Stack CoreP4X worth buying?

The CoreP4X is worth considering when you want a ready-made embedded controller with a display, wired networking, voice hardware and USB host connectivity in a small enclosure. Its combination of Ethernet, dual microphones with acoustic echo cancellation (AEC), speaker and multi-touch display is especially useful for fixed smart-home panels and voice-enabled interfaces.

The most important buying caveat is wireless connectivity. **The CoreP4X does not include Wi-Fi by itself.** Wi-Fi is provided by the optional Stamp-AddOn C6 For P4 module, which is not included with the standard CoreP4X package. For an installation where Ethernet is available, the built-in 10/100 Mbps connection is already present.

## Important: Wi-Fi is an optional expansion

The ESP32-P4 in the CoreP4X does not provide integrated Wi-Fi or Bluetooth radio connectivity. M5Stack provides a dedicated expansion interface for the **Stamp-AddOn C6 For P4**, which adds 2.4 GHz Wi-Fi using an ESP32-C6 module and the ESP-Hosted SDIO interface.

Before ordering, decide which configuration your project needs:

| Requirement | What you need |
|---|---|
| Wired network | CoreP4X alone; 10/100 Mbps Ethernet is integrated |
| 2.4 GHz Wi-Fi | CoreP4X plus Stamp-AddOn C6 For P4 |
| Bluetooth | Check the capabilities and software support of the optional C6 expansion and intended firmware |
| Power over Ethernet | A compatible Base PwrCom PoE expansion/base; do not assume PoE is included in the standard package |

The official [CoreP4X Wi-Fi guide](https://docs.m5stack.com/en/arduino/corep4x/wifi) confirms that the C6 module is required and is not included. See the dedicated [M5Stack Stamp-AddOn C6 For P4 product page](/products/m5stack-stamp-addon-c6-for-p4/) for its specifications, installation notes and buying link.

## Key features

- **ESP32-P4 processing:** dual-core 32-bit RISC-V main processor up to 400 MHz, plus a low-power single-core processor.
- **Memory:** 16 MB Flash and 32 MB PSRAM.
- **Square touchscreen:** 2.64-inch LCD with 480 × 480 resolution and up to five touch points.
- **Wired networking:** integrated 10/100 Mbps Ethernet.
- **Voice input and output:** dual MEMS microphones with AEC, ES8311 audio codec and a 1 W speaker.
- **USB Host:** one USB-C Host port and one USB-A Host port, both providing 5 V output.
- **Motion and time:** six-axis LSM6DS3TR-C IMU and RX8130CE real-time clock.
- **Infrared:** integrated IR transmitter and receiver.
- **Expansion:** M5-Bus, Grove PORT.A, microSD, MIPI-CSI and a Base PwrCom PoE expansion connector.

## Display and touch

The front panel uses a **2.64-inch LCD with 480 × 480 pixels**. Its square aspect ratio is suitable for compact dashboards, status cards, control interfaces and animated UI elements.

The display is driven by the ST7102 controller over a 2-lane MIPI-DSI connection. Capacitive touch is handled by the CST3530 controller and supports up to five simultaneous touch points. The front is finished with a CNC-machined aluminium alloy frame.

MIPI-DSI is more specialised than the SPI interface found on many small TFT modules. For development, start with M5Stack's CoreP4X examples and supported graphics libraries rather than assuming a generic display driver will work unchanged. If your project needs a much larger, wall-mounted interface rather than a compact 2.64-inch controller, compare the [Guition JC8012P4A1C 10.1-inch ESP32-P4 display](/products/guition-jc8012p4a1c/).

## ESP32-P4 performance and memory

At the centre of the board is the Stamp-P4X module, using the ESP32-P4NRW32X. The main processor is a dual-core 32-bit RISC-V CPU running at up to 400 MHz, complemented by a low-power single-core processor running at up to 40 MHz.

The board includes:

| Memory | Capacity |
|---|---:|
| Flash | 16 MB |
| PSRAM | 32 MB |

This memory configuration gives graphical applications more room for frame buffers, fonts, assets and application data than many entry-level ESP32 boards. Actual performance depends on the display pipeline, firmware, peripheral workload and memory allocation.

## Ethernet, USB and connectivity

One of the CoreP4X's distinguishing features is its integrated **10/100 Mbps Ethernet** interface using the IP101GRI PHY. This makes it a practical option for fixed installations where a wired network is preferred for reliability or where Wi-Fi is undesirable.

The USB connections have different roles:

| Port | Function |
|---|---|
| USB-C (Debug / Device) | Firmware download, debugging, USB device operation and 5 V power input |
| USB-C (Host) | USB host connection with 5 V output |
| USB-A (Host) | USB host connection with 5 V output |

The two Host ports can support peripherals such as compatible USB cameras, storage devices or other USB equipment, subject to firmware and driver support. Do not assume every USB peripheral is supported automatically.

The board also provides M5-Bus and a HY2.0-4P PORT.A connector for compatible M5Stack modules and sensors.

## Audio and voice interaction

The CoreP4X integrates a complete audio path rather than just a basic buzzer:

![Close-up of the M5Stack CoreP4X microphone area](/assets/images/products/m5stack-corep4x-mics.webp)

- **ES7210 audio ADC** for the dual MEMS microphone inputs.
- **Acoustic echo cancellation (AEC)** support for voice capture in applications where the speaker is also playing audio.
- **ES8311 audio codec** with 24-bit resolution and I²S audio.
- **AW8737A amplifier** driving the onboard 1 W, 8 Ω speaker.

This combination makes the board interesting for local voice interfaces, intercom-style prototypes, spoken notifications and voice-enabled smart-home controls. AEC support is a hardware capability; the final voice experience still depends on firmware, audio routing, acoustic design and software processing.

## Motion sensor, RTC and infrared

The integrated **LSM6DS3TR-C** is a six-axis inertial measurement unit (IMU) combining accelerometer and gyroscope functions. It can provide orientation and motion information for interactive interfaces, movement detection and wake-up-oriented applications.

The **RX8130CE RTC** provides real-time clock functionality for time-aware applications and scheduled wake-up workflows.

Infrared transmission and reception are also integrated. M5Stack documents approximate IR performance as follows:

| IR function | 0° | 45° | 90° |
|---|---:|---:|---:|
| Transmission | 7.1 m | 4.5 m | 1.8 m |
| Reception | 5.0 m | 3.8 m | 1.2 m |

These are manufacturer reference figures, not guaranteed ranges. Results depend on the target, ambient light, orientation and installation.

## Expansion and PoE

The CoreP4X has several expansion options:

| Interface | Purpose |
|---|---|
| HY2.0-4P PORT.A | Compatible Grove sensors and modules |
| M5-Bus | M5Stack ecosystem and GPIO expansion |
| microSD | Removable storage and data logging |
| MIPI-CSI (2-lane) | Camera expansion interface |
| [Stamp-AddOn C6 For P4](/products/m5stack-stamp-addon-c6-for-p4/) interface | Optional Wi-Fi expansion |
| Base PwrCom (MX1.25-6P) | PoE power expansion connection |

**PoE clarification:** the CoreP4X includes a Base PwrCom connector intended for a compatible PoE power expansion/base. This should not be confused with a standard RJ45 PoE input built into the controller. Check the compatible base and its contents separately before planning a single-cable Ethernet and power installation.

The MIPI-CSI connector is an expansion interface; a camera module is not listed as included with the standard CoreP4X package.

## Power and dimensions

The CoreP4X can be powered through USB-C at 5 V, through the M5-Bus 5 V input or from a 3.7 V battery input. Its power-management design uses the Stamp Timer Power2 (M5PM1) module and supports low-power wake-up functions.

M5Stack publishes the following physical measurements:

| Parameter | Value |
|---|---|
| Dimensions | 54.0 × 54.0 × 23.5 mm |
| Weight | 51.7 g |
| Package dimensions | 70.0 × 68.0 × 27.0 mm |
| Package gross weight | 67.3 g |

The small square footprint makes it suitable for compact enclosures and desktop control units. Allow extra space for Ethernet, USB cables, expansion modules and airflow when designing a mounting solution.

## Programming and software support

M5Stack documents CoreP4X support for several development paths:

- **Arduino IDE:** a familiar environment for sketches and supported M5Stack libraries.
- **UiFlow2:** M5Stack's graphical programming platform.
- **ESP-IDF:** suitable for lower-level ESP32-P4 development and custom firmware.
- **PocketJS reference firmware:** a JavaScript-oriented reference project for dynamic interfaces and application experiments.

For Arduino development, use the M5Stack board package and libraries specified by the current official quick-start documentation. The official Wi-Fi example also specifies a minimum Board Manager and library version; check those requirements when using the optional C6 module.

Useful starting points:

- [Official CoreP4X documentation](https://docs.m5stack.com/en/core/CoreP4X)
- [CoreP4X Arduino quick start](https://docs.m5stack.com/en/arduino/corep4x/arduino)
- [CoreP4X Wi-Fi expansion guide](https://docs.m5stack.com/en/arduino/corep4x/wifi)

## M5Stack CoreP4X vs other ESP32-P4 touchscreen boards

The CoreP4X and larger Waveshare ESP32-P4 boards target different projects. CoreP4X is a compact, integrated controller with Ethernet and audio; Waveshare's boards focus more on larger display formats and separate expansion interfaces.

| Board | Display | Networking | Best suited to |
|---|---|---|---|
| **M5Stack CoreP4X** | 2.64-inch, 480 × 480 | Ethernet; optional Wi-Fi module | Compact voice-enabled control panels and wired HMIs |
| [Waveshare ESP32-P4 3.4C](/products/waveshare-esp32-p4-wifi6-touch-lcd-3-4c/) | 3.4-inch round, 800 × 800 | ESP32-C6 wireless connectivity | High-resolution circular dashboards |
| [Waveshare ESP32-P4 7B](/products/waveshare-esp32-p4-wifi6-touch-lcd-7b/) | 7-inch, 1024 × 600 | ESP32-C6 wireless connectivity | Larger wall panels and widescreen HMIs |

Choose CoreP4X when wired Ethernet, compact size, integrated voice audio and USB Host matter more than display area. Choose a larger Waveshare board when screen size and resolution are the main priorities.

## Where to buy the M5Stack CoreP4X

Check the selected option before checkout and make sure the listing is for **M5Stack CoreP4X (SKU C157)**, not another M5Stack controller or an accessory.

[Check the M5Stack CoreP4X offer on AliExpress](/go/hardware/m5stack-corep4x/)

M5Stack's official store lists the CoreP4X at **US$59**. This is an indicative manufacturer-store price; shipping, taxes, currency conversion and the final checkout total may vary. [See the official product listing](https://shop.m5stack.com/products/m5stack-corep4x-dev-kit-with-2-64-inch-display-esp32-p4).

The standard CoreP4X package is documented as including one CoreP4X unit. Do not assume the optional Stamp-AddOn C6 For P4 Wi-Fi module, PoE base, camera or other expansion hardware is included unless the seller's selected bundle explicitly lists it.

*Affiliate disclosure: Embedded Nerd may earn a commission from qualifying purchases through the AliExpress link, at no additional cost to you.*

## Limitations to consider

- **No built-in Wi-Fi:** the optional Stamp-AddOn C6 For P4 is required for Wi-Fi.
- **Small display:** the 2.64-inch panel is suited to compact interfaces, not information-dense dashboards.
- **MIPI-DSI complexity:** display setup is more specialised than a typical SPI TFT.
- **PoE needs extra hardware:** a compatible Base PwrCom expansion/base is required.
- **Peripheral support is firmware-dependent:** USB Host and MIPI-CSI connectors do not guarantee plug-and-play support for every device.
- **Not a battery-first handheld:** the product is primarily an integrated controller; battery operation requires a suitable 3.7 V battery and power design.

## Frequently asked questions

### Does the M5Stack CoreP4X have Wi-Fi?

Not by itself. Wi-Fi requires the optional Stamp-AddOn C6 For P4 expansion module, which is not included with the standard CoreP4X package. The board does include 10/100 Mbps Ethernet.

### Does the CoreP4X use the ESP32-P4?

Yes. It uses the ESP32-P4NRW32X in the Stamp-P4X core module, with a dual-core RISC-V main processor running up to 400 MHz.

### What is the CoreP4X display resolution?

The integrated 2.64-inch LCD has a resolution of 480 × 480 pixels and supports up to five touch points through the CST3530 touch controller.

### Does the CoreP4X include a microphone and speaker?

Yes. It has dual MEMS microphone inputs with an ES7210 audio ADC and AEC support, plus an ES8311 audio codec and a 1 W, 8 Ω speaker.

### Does the CoreP4X support Power over Ethernet?

It has a Base PwrCom connector for a compatible PoE power expansion/base. The standard controller should not be treated as having a complete built-in PoE input; verify the required base and accessories separately.

### Can I connect a camera to the CoreP4X?

The board includes a 2-lane MIPI-CSI expansion interface and USB Host ports. A camera is not listed as part of the standard package, and actual camera compatibility depends on the module and software support.

### Which programming environments are supported?

M5Stack provides documentation for Arduino IDE and UiFlow2, alongside ESP-IDF resources and PocketJS reference firmware. Use the current CoreP4X-specific documentation for board package and library requirements.

### What is included in the standard CoreP4X package?

M5Stack lists one CoreP4X unit. Optional Wi-Fi and PoE expansion hardware, camera modules and other peripherals should be treated as separate purchases unless explicitly included by the seller.

## Related products and Wi-Fi expansion

- [M5Stack Stamp-AddOn C6 For P4](/products/m5stack-stamp-addon-c6-for-p4/) — the optional A172 module required to add 2.4 GHz Wi-Fi 6 to CoreP4X.
- [Waveshare ESP32-P4 3.4C round touchscreen](/products/waveshare-esp32-p4-wifi6-touch-lcd-3-4c/)
- [Waveshare ESP32-P4 7B touchscreen](/products/waveshare-esp32-p4-wifi6-touch-lcd-7b/)
- [M5Stack Cardputer-Adv](/products/m5stack-cardputer-adv/) — a portable ESP32-S3 handheld rather than an ESP32-P4 controller.

---
