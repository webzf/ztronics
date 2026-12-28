---
layout: single
lang: en
locale: en-US
title: "Nextion with ESP32: UART Wiring, Arduino Code and ESPHome"
seo_title: "Nextion with ESP32: Wiring, UART Code and ESPHome Setup"
seo_description: "Connect a Nextion HMI display to an ESP32 using UART. Learn the wiring, send commands with Arduino code, use Nextion Editor and configure ESPHome."
excerpt: "A practical guide to connecting a classic Nextion serial HMI to an ESP32, including UART wiring, Arduino code, command formatting and ESPHome."
permalink: /nextion-esp32/
page_id: nextion-esp32
translation_id: nextion-esp32
available_languages: [en]
last_modified_at: 2026-12-27
toc: true
toc_label: "Contents"
sidebar:
  nav: embedded
categories:
  - ESP32
  - Displays
  - Tutorials
tags:
  - Nextion
  - ESP32
  - UART
  - Arduino
  - ESPHome
  - HMI
  - Serial Display
related: true
---

A **Nextion display can work with an ESP32 without requiring the ESP32 to render the graphical interface**. The Nextion has its own processor and runs the interface created in Nextion Editor. The ESP32 communicates with it over a UART serial connection, sending values and commands and receiving touch events.

This approach is useful for control panels, instrument displays, Home Assistant interfaces and embedded projects where you want to build the screen layout separately from the main firmware.

This guide covers the wiring, a minimal Arduino example, the Nextion command format, common problems and an ESPHome configuration.

If you are still choosing a screen, first compare the [Nextion display families and models](/products/nextion-displays/).

## 1. How the connection works

The ESP32 and Nextion exchange serial data:

- The ESP32 sends commands to update text, numbers, gauges and other components.
- The Nextion sends events such as button touches back to the ESP32.
- The Nextion display's own MCU handles the graphical interface.

This is a UART connection, not SPI or I²C. Use a hardware UART on the ESP32 where possible.

## 2. Wiring a Nextion display to an ESP32

The UART lines must be crossed: the ESP32 TX connects to the Nextion RX, and the ESP32 RX connects to the Nextion TX. The two devices must also share ground.

| Nextion pin | ESP32 connection | Purpose |
|---|---|---|
| VCC | Regulated 5 V supply | Display power; use the current rating specified for the exact model |
| GND | GND | Common ground |
| TX | ESP32 RX (example: GPIO16) | Data from Nextion to ESP32 |
| RX | ESP32 TX (example: GPIO17) | Data from ESP32 to Nextion |

**Important electrical notes:**

- Do not power a Nextion screen from the ESP32's 3.3 V pin. The example NX4832F035 is specified for 5 V / 500 mA; the 4.3-inch Intelligent and Edge examples are specified for 5 V / 1 A. Check the datasheet for your exact model.
- Use a stable 5 V supply with enough current for the display and its backlight. Do not assume every Nextion model has the same current requirement.
- Connect the grounds together.
- Nextion uses TTL serial signalling. Confirm the RX/TX logic-level specifications in the exact model's documentation before connecting it. Never apply 5 V logic to an ESP32 GPIO; ESP32 pins are 3.3 V logic.
- Check the pin order on the supplied cable and display connector. Do not rely on wire colours alone.

## 3. Create the interface in Nextion Editor

Before writing the ESP32 code, create and upload a small HMI project:

1. Install [Nextion Editor](https://nextion.tech/nextion-editor/).
2. Create a project for the exact display model and resolution.
3. Add a Text component to the first page.
4. Set its component name to `t0`.
5. Compile the project and upload the generated display file using a supported method for your model, such as a compatible USB-to-serial adapter or the documented SD-card workflow.
6. Confirm that the screen starts and displays the page before connecting the ESP32.

The component name matters: the example code below updates a component named `t0`. If you use another name in the Editor, change the code to match it.

## 4. Send a command from the ESP32 using Arduino

Nextion commands are sent as text. A command must be followed by three `0xFF` bytes to mark the end of the instruction.

The following minimal example updates the text of a component named `t0`. It uses the ESP32's hardware UART2 through Arduino's `Serial2`.

```cpp
#include <Arduino.h>

static const int NEXTION_RX_PIN = 16; // ESP32 RX  <- Nextion TX
static const int NEXTION_TX_PIN = 17; // ESP32 TX  -> Nextion RX
static const uint32_t NEXTION_BAUD = 9600;

void sendNextionCommand(const String &command) {
  Serial2.print(command);
  Serial2.write(0xFF);
  Serial2.write(0xFF);
  Serial2.write(0xFF);
}

void setup() {
  Serial.begin(115200);

  // Nextion displays use 9600 baud by default.
  Serial2.begin(
    NEXTION_BAUD,
    SERIAL_8N1,
    NEXTION_RX_PIN,
    NEXTION_TX_PIN
  );

  delay(500);
  sendNextionCommand("t0.txt=\"Hello from ESP32\"");
}

void loop() {
  // Forward any bytes returned by the Nextion to the USB serial monitor.
  while (Serial2.available()) {
    Serial.write(Serial2.read());
  }
}
```

Open the Arduino Serial Monitor at 115200 baud. If the HMI project contains a text component named `t0`, its text should change to **Hello from ESP32**.

This example demonstrates a one-way update. To handle button presses, read and parse the event packets returned by the display according to the [Nextion instruction set](https://nextion.tech/instruction-set/). A production project should also handle message boundaries, timeouts and unexpected responses rather than treating every received byte as a complete event.

### Why are three 0xFF bytes required?

The Nextion instruction protocol uses three consecutive `0xFF` bytes as the command terminator. Sending the text without this terminator can leave the display waiting for the rest of the instruction.

## 5. Baud rate and hardware UART

Nextion displays use **9600 baud by default**. You can configure a different supported rate in the HMI project, but the ESP32 and display must use the same value.

For ESP32 projects, prefer a hardware UART such as `Serial2`. Avoid relying on software serial for a permanent installation, especially at higher baud rates. The ESPHome documentation also recommends hardware UARTs because software UART behaviour can be inconsistent.

If you change the baud rate in Nextion Editor, update the ESP32 code or ESPHome UART configuration to match.

## 6. Use a Nextion display with ESPHome

ESPHome includes a Nextion display platform. It uses a configured UART bus and can update named display components from an ESPHome lambda.

A minimal configuration looks like this:

```yaml
uart:
  id: nextion_uart
  tx_pin: GPIO17
  rx_pin: GPIO16
  baud_rate: 9600

display:
  - platform: nextion
    id: nextion_display
    uart_id: nextion_uart
    lambda: |-
      it.set_component_text("t0", "Hello from ESPHome");
```

The example assumes the same wiring as the Arduino section and a Text component named `t0` in the Nextion project. Adjust the GPIOs, component names and baud rate to match your hardware.

See the [ESPHome Nextion display documentation](https://esphome.io/components/display/nextion/) for supported configuration options, component methods, upload behaviour and current limitations. Use a hardware UART where possible.

## 7. Common problems and how to fix them

| Symptom | What to check |
|---|---|
| Display stays blank or keeps restarting | Check the 5 V supply, current capacity, ground and connector polarity. |
| ESP32 sends commands but nothing changes | Cross TX/RX correctly, confirm the baud rate and check the component name. |
| Text appears corrupted | Confirm both devices use the same baud rate and serial settings. |
| Commands seem incomplete | Add all three `0xFF` terminator bytes after each command. |
| ESP32 does not receive touch events | Connect Nextion TX to ESP32 RX and parse the returned event packet using the instruction set. |
| Display works over USB but not with the ESP32 | Check the UART pin assignment, shared ground, voltage levels and whether another peripheral is using the same UART. |
| ESPHome updates do not appear | Check the UART ID, pin mapping, component name and ESPHome logs; confirm the display project is already uploaded. |

## 8. When should you choose Nextion instead of an ESP32 touchscreen board?

Choose a classic Nextion HMI when you want the display to run a separately designed interface and the ESP32 only needs to exchange values and events. This can simplify the host firmware for a fixed control panel.

Choose an ESP32 touchscreen board when you need the ESP32 to control the display driver and graphics directly, use a framework such as LVGL, or integrate more custom graphics and peripherals into one application.

For a wider comparison of integrated screens, see the [ESP32 touchscreen displays guide](/esp32-touchscreen-displays-guide/) and the [ESP32 touchscreen selector](/tools/esp32-touchscreen-selector/).

## Frequently asked questions

### Can I connect a Nextion display directly to an ESP32?

Yes. Connect the UART TX and RX lines crossed, share ground and provide the display with the power specified in its datasheet. Check the serial logic levels before connecting the pins.

### Which baud rate does Nextion use?

The default baud rate is 9600. It can be changed in the Nextion project, but both the ESP32 and display must use the same rate.

### Do I need LVGL to use a Nextion display?

No. A classic Nextion HMI runs its own interface and uses Nextion Editor. The ESP32 sends commands and receives events over UART. LVGL is more relevant to displays where the ESP32 itself renders the interface.

### Can ESPHome control a Nextion screen?

Yes. ESPHome provides a Nextion display platform that communicates through UART. See the official ESPHome documentation for current configuration and component support.

### Can I use any ESP32 GPIO for UART?

ESP32 UART signals can generally be routed to suitable GPIOs, but pin availability depends on the board and any peripherals already connected. Use a hardware UART and check your board's pin restrictions.

## Official documentation

- [Nextion Editor](https://nextion.tech/nextion-editor/)
- [Nextion instruction set](https://nextion.tech/instruction-set/)
- [Nextion datasheets](https://nextion.tech/datasheets/)
- [ESPHome Nextion display component](https://esphome.io/components/display/nextion/)
- [Nextion display series and models](/products/nextion-displays/)
