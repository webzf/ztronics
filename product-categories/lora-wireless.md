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

Explore dedicated LoRa hardware and wireless devices for off-grid communication, location sharing, remote monitoring and embedded projects. This category brings together ready-to-use mesh devices and communication hardware that can connect projects beyond conventional Wi-Fi and mobile networks.



For a compact keyboard-based ESP32-S3 platform, see the [M5Stack Cardputer-Adv](/products/m5stack-cardputer-adv/). The standalone handheld has no LoRa radio; add a compatible Cap or choose the [Cardputer Mesh Kit](/products/m5stack-cardputer-mesh-kit/) for a matched Meshtastic bundle.

{% include products-list.html category=page.category %}

## Meshtastic and MeshCore devices

Meshtastic and MeshCore are independent LoRa mesh networking ecosystems. Devices must run compatible firmware to communicate within the same network. Before choosing a product, check which ecosystem is used by your contacts and local repeaters.

The [Seeed Wio Tracker L1 Pro](/products/seeed-wio-tracker-l1-pro/) is available in separate Seeed listings for Meshtastic and MeshCore Companion firmware. It is the more tracker-oriented handheld in this group, with an integrated battery, GNSS receiver and OLED.

For a keyboard-based Meshtastic device, compare the [M5Stack Cardputer Mesh Kit](/products/m5stack-cardputer-mesh-kit/), which bundles the Cardputer-Adv with an SX1262 LoRa/GNSS expansion and factory-installed Meshtastic. If you want the handheld ESP32-S3 computer but prefer to choose expansion hardware separately, see the [M5Stack Cardputer-Adv](/products/m5stack-cardputer-adv/) guide; the standalone unit does not include LoRa.

## What to check before buying LoRa hardware

- **Regional frequency plan:** confirm the correct regional band and local radio regulations. Do not assume that a radio's hardware frequency range makes every setting legal.
- **Firmware ecosystem:** check whether the device is supplied for Meshtastic, MeshCore or another protocol.
- **Radio hardware:** compare the transceiver, supported bands, antenna connector and antenna included.
- **Power and battery:** check battery capacity, charging method, solar input and expected operating conditions.
- **GNSS and controls:** for handheld trackers, consider positioning support, display, buttons and phone connectivity.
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

### Which LoRa frequency should I choose?

Choose the regional configuration permitted where you will operate the device. Confirm local regulations and the firmware's regional settings before transmitting.

### Do all LoRa devices include GPS?

No. GNSS is a separate feature. Check the specifications if location sharing or tracking is important.

### Is a handheld LoRa tracker the same as a LoRa module?

No. A handheld tracker is usually a complete device with a battery, enclosure and user interface. A LoRa module is typically a radio component that must be integrated into a larger project.
