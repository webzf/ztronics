---
layout: product-category
title: "LoRa & Wireless Devices for Meshtastic, MeshCore and IoT"
permalink: /products/lora-wireless/
author_profile: false
category: LoRa & Wireless Devices
excerpt: "Explore LoRa and wireless devices for Meshtastic, MeshCore, off-grid communication, GPS tracking and connected embedded projects."
description: "Compare LoRa devices, handheld mesh trackers and wireless communication hardware for Meshtastic, MeshCore and IoT projects. Explore practical devices, regional frequency considerations and compatible ecosystems."
toc: true
toc_sticky: true
sidebar:
  nav: "embedded"
---

## LoRa and wireless devices

Explore LoRa hardware and wireless devices for off-grid communication, location sharing, remote monitoring and embedded projects. This category brings together ready-to-use mesh devices and development platforms for projects that need communication beyond conventional Wi-Fi and mobile networks.

Browse the products below, then use the comparison to decide whether you need a tracker-focused handheld or a keyboard-based ESP32-S3 platform.

{% include products-list.html category=page.category %}

## Compare LoRa handheld devices

| Feature | Seeed Wio Tracker L1 Pro | M5Stack Cardputer Mesh Kit |
|---|---|---|
| Main controller | Nordic nRF52840 | ESP32-S3 |
| LoRa radio | SX1262-based Wio-SX1262 | Semtech SX1262 in Cap LoRa-1262 |
| GNSS | L76K multi-GNSS | GNSS receiver in LoRa-1262 Cap |
| Display and controls | 1.3-inch OLED, four-way controls | 1.14-inch LCD, 56-key keyboard |
| Battery | Integrated 2,000 mAh | 1,500 mAh in latest documentation; store listing may still show 1,750 mAh |
| Factory firmware | Separate Meshtastic and MeshCore Companion editions | Meshtastic pre-installed |
| Best suited to | Compact tracking and mesh messaging | Keyboard-based messaging and ESP32-S3 experimentation |
| Product guide | [Seeed Wio Tracker L1 Pro](/products/seeed-wio-tracker-l1-pro/) | [M5Stack Cardputer Mesh Kit](/products/m5stack-cardputer-mesh-kit/) |

**Important:** Meshtastic and MeshCore are separate, incompatible mesh networking ecosystems. Choose the Wio Tracker firmware edition that matches your local network. The Cardputer Mesh Kit is documented and supplied for Meshtastic; do not assume it is a plug-and-play MeshCore device.

## Meshtastic and MeshCore: choose the right ecosystem

Meshtastic and MeshCore are independent LoRa mesh networking systems. Devices must run compatible firmware to communicate within the same network. Before choosing hardware, check which ecosystem is used by your contacts and local repeaters.

The [Seeed Wio Tracker L1 Pro](/products/seeed-wio-tracker-l1-pro/) is available in separate Seeed listings for Meshtastic and MeshCore Companion firmware. It is the more tracker-oriented handheld in this category, with an integrated battery, GNSS receiver and OLED.

For a keyboard-based Meshtastic device, compare the [M5Stack Cardputer Mesh Kit](/products/m5stack-cardputer-mesh-kit/). It bundles the Cardputer-Adv with an SX1262 LoRa/GNSS expansion and factory-installed Meshtastic. If you want the handheld ESP32-S3 computer but prefer to choose expansion hardware separately, see the [M5Stack Cardputer-Adv](/products/m5stack-cardputer-adv/) guide; the standalone unit does not include a LoRa radio.

## LoRa hardware for ESP32 and DIY projects

A complete handheld tracker is not the same as a development board or a standalone LoRa module. The Cardputer Mesh Kit provides an ESP32-S3 platform with its LoRa and GNSS expansion already matched to the handheld. The standard [Cardputer-Adv](/products/m5stack-cardputer-adv/) is sold separately and does not include LoRa hardware.

For custom projects, compare the radio chipset, supported regional bands, antenna connector, host MCU, power requirements and available firmware or libraries before choosing a module. We will add standalone LoRa boards and radio modules here as dedicated product guides become available.

## What to check before buying LoRa hardware

- **Regional frequency plan:** confirm the correct regional band and local radio regulations. A radio's broad hardware frequency range does not make every setting legal.
- **Firmware ecosystem:** check whether the device is supplied for Meshtastic, MeshCore or another protocol.
- **Radio hardware:** compare the transceiver, supported bands, antenna connector and antenna included.
- **Power and battery:** check battery capacity, charging method, solar input and expected operating conditions.
- **GNSS and controls:** for handheld trackers, consider positioning support, display, buttons and phone connectivity.
- **Development support:** for DIY boards and modules, check documentation, libraries, pinout and host-MCU compatibility.
- **Community support:** check firmware documentation, supported device lists and activity in your local mesh network.

## Common applications

- Off-grid messaging and emergency communication
- Hiking, outdoor activities and location sharing
- Event and community mesh networks
- Remote telemetry and sensor links
- LoRa experimentation and embedded wireless projects

## Frequently asked questions

### Are Meshtastic and MeshCore compatible?

No. They are separate mesh networking systems. A device generally needs compatible firmware to participate in the network you intend to use.

### Which LoRa frequency should I choose in Portugal?

For many EU Meshtastic deployments, EU_868 is the relevant regional setting. Confirm current Portuguese and EU radio requirements and the device's permitted frequency and transmit-power settings before transmitting.

### Do all LoRa devices include GPS?

No. GNSS is a separate feature. Check the specifications if location sharing or tracking is important.

### Is a handheld LoRa tracker the same as a LoRa module?

No. A handheld tracker is usually a complete device with a battery, enclosure and user interface. A LoRa module is typically a radio component that must be integrated into a larger project.

### Does the M5Stack Cardputer-Adv include LoRa?

No. The standalone Cardputer-Adv does not include a LoRa radio. Choose the [Cardputer Mesh Kit](/products/m5stack-cardputer-mesh-kit/) for the matched SX1262 LoRa/GNSS expansion and factory-installed Meshtastic.

### Which device should I choose: Wio Tracker L1 Pro or Cardputer Mesh Kit?

Choose the Wio Tracker L1 Pro if you want a compact tracker-style handheld and need the option of Meshtastic or MeshCore firmware. Choose the Cardputer Mesh Kit if you prefer a physical keyboard, an ESP32-S3 development platform and a complete Meshtastic bundle.
