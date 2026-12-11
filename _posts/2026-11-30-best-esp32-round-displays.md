---
title: "Best ESP32 Round Displays: Sizes, Specs & Which to Buy"
title_tag: "Best ESP32 Round Displays: Compare LCD and AMOLED Boards"
description: "Compare ESP32 round display boards by size, resolution, LCD vs AMOLED, memory, sensors and use case. Find the right round touchscreen for your project."
excerpt: "A practical comparison of ESP32 round touchscreen boards, from compact 1.28-inch LCD modules to an 800×800 ESP32-P4 display."
date: 2026-11-30
layout: single
permalink: /best-esp32-round-displays/
hide_post_pagination: true
show_date: false
read_time: false
toc: true
toc_label: "Contents"
header:
  overlay_image: /assets/images/header3.webp
  overlay_filter: 0.5
categories:
  - Displays
  - ESP32
tags:
  - ESP32
  - ESP32-S3
  - ESP32-P4
  - Round Display
  - AMOLED
  - LCD
  - LVGL
sidebar:
  nav: "embedded"
related: true
related_posts:
  - /esp32-touchscreen-displays-guide/
  - /esp32-p4-round-touchscreen-display-projects/
share: true
---

Round ESP32 displays are no longer limited to tiny experimental modules. You can now choose between compact LCD boards, high-contrast AMOLED devices and much larger round touchscreens built around the ESP32-P4.

The difficult part is choosing the right board. Screen size is only one factor: resolution, display technology, memory, sensors, battery support and software examples can make a significant difference to the project.

This guide compares several established round ESP32 display boards and explains where each one makes sense. Specifications below are based on the manufacturers' documentation; check the exact model and package contents before ordering.

## Quick recommendations

- **Best overall compact display:** [Waveshare ESP32-S3-Touch-AMOLED-1.75](/products/waveshare-esp32-s3-touch-amoled-1-75/) — a 1.75-inch, 466 × 466 AMOLED with 8 MB PSRAM, an IMU, RTC, microSD slot and audio hardware.
- **Best small budget-friendly starting point:** Waveshare ESP32-S3-Touch-LCD-1.28 — a 1.28-inch, 240 × 240 LCD with 2 MB PSRAM and a six-axis IMU.
- **Best smaller AMOLED:** Waveshare ESP32-S3-Touch-AMOLED-1.43 — a 1.43-inch, 466 × 466 AMOLED with 8 MB PSRAM, RTC and IMU.
- **Best mid-size LCD:** [Waveshare ESP32-S3-Touch-LCD-1.85B](/products/waveshare-esp32-s3-touch-lcd-1-85b/) — a 1.85-inch, 360 × 360 LCD with 8 MB PSRAM, RTC, microSD and audio features.
- **Best for a large round HMI:** [Waveshare ESP32-P4-WIFI6-Touch-LCD-3.4C](/products/waveshare-esp32-p4-wifi6-touch-lcd-3-4c/) — a 3.4-inch, 800 × 800 IPS display with an ESP32-P4 and 32 MB PSRAM.

These are use-case recommendations, not a universal performance ranking. The ESP32-P4 board is in a different class from the compact ESP32-S3 modules.

## ESP32 round display comparison

| Board | Size | Resolution | Panel | Processor | PSRAM |
|---|---:|---:|---|---|---:|
| Waveshare ESP32-S3-Touch-LCD-1.28 | 1.28" | 240 × 240 | IPS LCD | ESP32-S3R2 | 2 MB |
| Waveshare ESP32-S3-Touch-AMOLED-1.43 | 1.43" | 466 × 466 | AMOLED | ESP32-S3R8 | 8 MB |
| Waveshare ESP32-S3-Touch-AMOLED-1.75 | 1.75" | 466 × 466 | AMOLED | ESP32-S3R8 | 8 MB |
| Waveshare ESP32-S3-Touch-LCD-1.85B | 1.85" | 360 × 360 | LCD | ESP32-S3R8 | 8 MB |
| DFRobot DFR1221 | 1.85" | 360 × 360 | TFT LCD | ESP32-S3R8 | 8 MB |
| Waveshare ESP32-P4-WIFI6-Touch-LCD-3.4C | 3.4" | 800 × 800 | IPS LCD | ESP32-P4 + ESP32-C6 | 32 MB |

The table focuses on the main display and memory differences. Some boards also include an RTC, IMU, microphone, speaker connection, microSD slot or battery charging circuit; these extras are covered below.

## How to choose a round ESP32 display

### 1. Size and resolution

A 1.28-inch, 240 × 240 display is suitable for a clock, compact gauge or simple status interface. It has limited room for text and detailed controls.

For a more detailed interface, 360 × 360 is a useful step up. The 466 × 466 AMOLED boards provide a sharper image in a compact form, while the 800 × 800 ESP32-P4 display offers much more room for a substantial HMI.

### 2. LCD or AMOLED

AMOLED pixels emit their own light, so black areas can be genuinely black and contrast is very high. This works particularly well for watch faces, dark interfaces and high-impact graphics.

LCD boards are generally a more economical choice and can be perfectly adequate for dashboards, gauges and status screens. Do not choose by panel technology alone: compare resolution, brightness, viewing angle and the complete board specification.

### 3. Memory and interface complexity

PSRAM is useful when an LVGL interface uses large images, fonts, animations or display buffers. The 2 MB on the 1.28-inch Waveshare board is more limited than the 8 MB found on the AMOLED and 1.85-inch ESP32-S3 boards.

The ESP32-P4 3.4C moves to a much larger platform, with 32 MB PSRAM and a MIPI-DSI display connection. It is better suited to a complex HMI than a simple clock or sensor gauge.

### 4. Sensors and other hardware

An onboard IMU is useful for motion-aware interfaces, tilt controls and handheld devices. An RTC can keep time when network access is unavailable, while a microSD slot can provide local storage.

Check the battery connector and charging circuit separately from the package contents. A board can support a lithium battery without including one in the box.

### 5. Design for a circle

A round display does not behave like a rectangular dashboard with its corners cut off. Put the most important information in the centre and use rings, arcs, radial menus and compact status indicators around it.

For more complex interfaces, keep text and touch targets away from the outer edge, where the available space becomes narrow.

## The boards in detail

### Waveshare ESP32-S3-Touch-AMOLED-1.75: best overall compact display

The ESP32-S3-Touch-AMOLED-1.75 combines a 1.75-inch, 466 × 466 capacitive AMOLED with an ESP32-S3R8, 8 MB PSRAM and 16 MB Flash.

Its onboard hardware includes a six-axis QMI8658 IMU, PCF85063 RTC, microSD card slot, microphone and audio output hardware. That makes it more versatile than a display-only module: it can form the basis of a compact wearable-style device, motion-controlled interface or small standalone controller.

The AMOLED panel is the main attraction. Its resolution is high for this physical size, and the contrast suits dark interfaces and watch-style graphics.

Waveshare lists several variants, including standard, enclosure and GNSS versions. Check the suffix and package contents carefully: the GNSS version is not equivalent to the standard board.

[Read the full specifications and variants](/products/waveshare-esp32-s3-touch-amoled-1-75/) · [View the manufacturer's documentation](https://docs.waveshare.com/ESP32-S3-Touch-AMOLED-1.75)

### Waveshare ESP32-S3-Touch-LCD-1.28: compact budget option

This small board uses a 1.28-inch, 240 × 240 IPS capacitive touchscreen driven over SPI. Its ESP32-S3R2 runs at up to 240 MHz and includes 2 MB PSRAM and 16 MB Flash.

It also includes a QMI8658 six-axis IMU and a lithium-battery charging interface. The small resolution and lower PSRAM capacity make it better suited to clocks, gauges and simple interfaces than image-heavy LVGL projects.

It is a sensible entry point if size and cost matter more than display detail or memory capacity. Note that the battery is not necessarily included.

[View the official Waveshare documentation](https://docs.waveshare.com/ESP32-S3-Touch-LCD-1.28)

### Waveshare ESP32-S3-Touch-AMOLED-1.43: smaller AMOLED alternative

The 1.43-inch AMOLED board has a resolution of 466 × 466, so it packs the same pixel dimensions as the 1.75-inch AMOLED into a smaller screen.

The standard ESP32-S3-Touch-AMOLED-1.43 uses an ESP32-S3R8 with 8 MB PSRAM and 16 MB Flash. It also provides an IMU, RTC, battery connector and TF card slot.

This is worth considering when a compact physical footprint matters more than having a larger display. Do not confuse it with the separate 1.43C model: the 1.43C uses a different ESP32-S3-PICO-based design and has different hardware details.

[View the official product specifications](https://www.waveshare.com/product/esp32-s3-touch-amoled-1.43.htm)

### Waveshare ESP32-S3-Touch-LCD-1.85B: mid-size LCD

The 1.85B uses a 1.85-inch, 360 × 360 capacitive LCD and an ESP32-S3R8 with 8 MB PSRAM and 16 MB Flash.

Its onboard features include a QMI8658 six-axis sensor, PCF85063 RTC, microSD slot, dual microphones, audio codec and speaker pads. This makes it an interesting option for voice-enabled prototypes and compact HMIs, not just a basic display.

Compared with the 1.28-inch LCD, it offers more screen area and four times the pixel count. Compared with the 1.75-inch AMOLED, it uses LCD technology rather than AMOLED.

[Read the full product specifications](/products/waveshare-esp32-s3-touch-lcd-1-85b/) · [View the manufacturer's documentation](https://docs.waveshare.com/ESP32-S3-Touch-LCD-1.85B)

### DFRobot DFR1221: another 1.85-inch option

The DFRobot DFR1221 is another 1.85-inch, 360 × 360 round touchscreen board. It is based on the ESP32-S3R8 and provides 8 MB PSRAM and 16 MB Flash.

The display is a capacitive-touch TFT LCD, and the board includes microphone and audio-related hardware as well as a TF card slot. It is a useful alternative to compare with the Waveshare 1.85B if you are evaluating different board layouts and development resources.

[Read the DFRobot DFR1221 documentation](https://wiki.dfrobot.com/dfr1221/)

### Waveshare ESP32-P4-WIFI6-Touch-LCD-3.4C: large round HMI

This board is substantially larger and more powerful than the compact ESP32-S3 options. It combines a 3.4-inch, 800 × 800 IPS round touchscreen with an ESP32-P4 application processor, 32 MB PSRAM and 32 MB NOR Flash.

The ESP32-P4 provides a dual-core high-performance RISC-V processor running up to 360 MHz, alongside a low-power RISC-V core. An ESP32-C6 coprocessor provides Wi-Fi 6 and Bluetooth 5 LE connectivity. The display uses a two-lane MIPI-DSI interface and supports up to 10-point capacitive touch, depending on the software platform.

This is the most suitable option in this comparison for a larger smart-home control panel, sophisticated dashboard or other demanding HMI. It is not a direct replacement for a low-cost ESP32-S3 display: the hardware, display interface and software setup are more involved.

[Read the full product specifications](/products/waveshare-esp32-p4-wifi6-touch-lcd-3-4c/) · [View the manufacturer's documentation](https://www.waveshare.com/wiki/ESP32-P4-WIFI6-Touch-LCD-3.4C)

## Other round display options

Elecrow also sells 1.28-inch round ESP32 display boards, but the exact model matters. The original CrowPanel DIS12824D uses an ESP32-C3 with a 240 × 240 IPS touchscreen and a single-core RISC-V processor up to 160 MHz. A separate CrowPanel 1.28-inch rotary HMI uses an ESP32-S3R8 with 8 MB PSRAM, 16 MB Flash and a rotary encoder. These are different boards and should not be treated as the same specification.

- [Original CrowPanel 1.28-inch round display (DIS12824D)](https://www.elecrow.com/crowpanel-esp32-display-1-28-r-inch-240-240-round-ips-display-capacitive-touch-spi-screen.html)
- [CrowPanel 1.28-inch rotary HMI](https://www.elecrow.com/crowpanel-1-28inch-hmi-esp32-rotary-display-240-240-ips-round-touch-knob-screen.html)

## Project ideas for round displays

- Watch faces and desk clocks
- Temperature, humidity and energy gauges
- Smart-home status panels and compact controllers
- Motion-controlled games and handheld interfaces
- Voice-enabled assistants and interactive prototypes

For practical examples, see our [ESP32-P4 round touchscreen display projects guide](/esp32-p4-round-touchscreen-display-projects/). It explores three LVGL interface ideas and explains how to approach round-screen layouts.

If you are comparing round displays with rectangular options, read our [ESP32 touchscreen displays guide](/esp32-touchscreen-displays-guide/) or use the [ESP32 Touchscreen Selector](/tools/esp32-touchscreen-selector/) to filter boards by size, touch, PSRAM and LVGL support.

## FAQ

### What is the best ESP32 round display?

For a compact, high-resolution display, the Waveshare ESP32-S3-Touch-AMOLED-1.75 is a strong all-round choice. It combines a 466 × 466 AMOLED with 8 MB PSRAM, an IMU, RTC and audio hardware. For a larger smart-home HMI, the ESP32-P4 3.4C offers a much bigger 800 × 800 panel.

### Do ESP32 round displays work with LVGL?

Several boards in this guide have manufacturer examples or documentation for graphical-interface development. Check the software examples for the exact board and display controller before choosing an LVGL version or assuming that the same driver works across different models.

### Is an AMOLED round display better than an LCD?

AMOLED offers deeper blacks and higher contrast, which can suit watch faces and dark interfaces. LCD boards can be more economical and work well for gauges, dashboards and general-purpose interfaces. The best choice depends on the project and budget.

### Do ESP32 round display boards include a battery?

Not always. Some boards include a battery connector and charging circuit, but the battery may be sold separately. Check the exact variant and package list before ordering.

---

*Embedded Nerd may earn a commission from qualifying purchases at no additional cost to you. This comparison is based on manufacturers' published specifications and documentation.*
