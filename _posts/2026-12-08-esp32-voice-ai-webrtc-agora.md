---
title: "ESP32 Voice Assistant: WebRTC, Agora Architecture & Costs"
title_tag: "ESP32 Voice Assistant: WebRTC, Agora Architecture & Costs"
description: "ESP32 voice assistant guide: understand WebRTC and Agora architecture, device vs cloud processing, Korvo demo limits, security, latency and costs."
excerpt: "A practical architecture guide to ESP32 conversational voice AI, explaining what runs on the device and in the cloud, how the Agora demo works, and what it costs."
hide_post_pagination: true
layout: single
lang: en
permalink: /esp32-voice-ai-webrtc-agora/
id: "https://embeddednerd.com/esp32-voice-ai-webrtc-agora/"
sidebar:
  nav: "embedded"
  related: true
  share: true
show_date: false
last_modified_at: 2026-12-08
author: "Embedded Nerd"
read_time: false
categories:
  - ESP32
  - ESP32-S31
  - AI
tags:
  - esp32-voice-ai
  - esp-mosaico
  - webrtc
  - agora
  - conversational-ai
  - mcp
toc: true
toc_label: "Contents"
toc_sticky: true
related: true
related_posts:
  - /products/esp-mosaico/
share: true
header:
  teaser: /assets/images/esp-mosaico-vision-combo.webp
  og_image: /assets/images/esp-mosaico-vision-combo.webp
  og_image_alt: "ESP-Mosaico Vision Combo Kit with the ESP32-S31 touchscreen board and expansion modules"
seo_title: "ESP32 Voice Assistant: WebRTC, Agora Architecture & Costs"
seo_description: "ESP32 voice assistant guide: understand WebRTC and Agora architecture, device vs cloud processing, Korvo demo limits, security, latency and costs."
---


An ESP32 device with a microphone, speaker and network connection can do more than play recorded prompts. Espressif's integration between its **ESP WebRTC Solution** and **Agora Conversational AI** opens a route to real-time voice interfaces, where an embedded device streams audio to a remote conversational agent and receives spoken responses.

Espressif's November 25, 2026 announcement describes an integration of its ESP WebRTC Solution with Agora's real-time network and Conversational AI Engine. It lists ESP32-S3, ESP32-S31 and ESP32-P4 chips, together with development boards including ESP-Mosaico, ESP32-S31-Korvo-1 and ESP32-S3-Korvo-2. The announcement presents use cases such as a voice-driven coding workflow, a pocket interpreter and a voice home hub.

This guide explains the system architecture and practical engineering considerations. It is based on vendor documentation and the current public repository README checked on December 8, 2026, not a hands-on test by Embedded Nerd.

![ESP-Mosaico Vision Combo Kit with the ESP32-S31 core unit, camera module and interaction module](/assets/images/esp-mosaico-vision-combo.webp)

*The ESP-Mosaico hardware platform. See the [ESP-Mosaico ESP32-S31 product page](/products/esp-mosaico/) for specifications, bundle details and purchase options.*

The [XiaoZhi AI Robot Ball ESP32-S3](/products/xiaozhi-ai-robot-ball-esp32-s3-1-28/) is one compact product marketed for the open-source XiaoZhi voice-assistant ecosystem. Check the exact PCB model and supported-board list before choosing firmware; the seller name alone does not confirm compatibility.

## The architecture at a glance

A typical interaction has four logical parts:

1. **Embedded device:** microphone capture, audio playback, user controls, display and network connection.
2. **Real-time transport:** WebRTC carries bidirectional audio between the device and the remote service. Agora's SDRTN infrastructure provides the real-time communications layer.
3. **Conversational agent:** a cloud service manages the conversation and coordinates speech and language processing.
4. **External tools:** MCP can expose services and actions to the agent, such as APIs, home automation or other integrations.

Agent creation and session management are handled separately from the device's media connection: the developer backend uses Agora's Agent SDK or REST APIs. The Conversational AI Engine coordinates the agent and its selected models. The diagram below is conceptual, not a packet-level reference implementation.

![Conceptual ESP32 voice AI architecture showing device-side audio capture and playback, WebRTC transport, Agora cloud services, conversational AI models, optional MCP tools and developer backend](/assets/images/esp32-voice-ai-agora-architecture.svg)

*Conceptual architecture based on Espressif and Agora documentation. It does not represent a firmware build or an implementation tested on ESP-Mosaico.*

## How an ESP32 voice assistant works: device vs cloud

The ESP32 is responsible for the embedded endpoint: acquiring microphone samples, preparing and sending audio, receiving the remote audio stream, driving the speaker and presenting local UI state. It also manages Wi-Fi, session state and device-side controls.

The language-model and conversational-agent workload is remote in this architecture. Speech recognition (ASR), language-model inference (LLM) and speech synthesis (TTS) may be separate services, or the provider may offer a voice-to-voice model. Do not assume that a full conversational LLM is running locally on the microcontroller.

| Function | ESP32 device | Cloud services |
|---|---|---|
| Audio input | Captures microphone audio and prepares the stream | Receives the remote audio stream |
| Audio output | Plays the returned voice through the codec and speaker | Generates or streams the assistant response |
| Connectivity | Manages Wi-Fi and the WebRTC media session | Agora SDRTN carries real-time media |
| Conversation | Handles local controls, display and session state | Conversational AI Engine manages dialogue and model orchestration |
| AI models | Does not run the full cloud conversational pipeline in this architecture | ASR, LLM and TTS, or a voice-to-voice model |
| External actions | Provides the device interface and local safeguards | Optional MCP-connected services and APIs, subject to authorization |

This split is the key design point: the ESP32 is the audio/UI endpoint, while the conversational intelligence is hosted remotely. It keeps the embedded workload practical, but makes the experience dependent on connectivity, cloud availability, credentials and usage-based billing.



## Why WebRTC?

WebRTC is designed for real-time communication and provides the media-session mechanisms needed for interactive audio. In this application it is the transport for audio moving in both directions.

A voice assistant is sensitive to latency and interruptions. A long request/response cycle over ordinary HTTP can feel less natural than a continuously managed real-time audio session. Actual quality still depends on network conditions, codec configuration, buffering, cloud region and the response time of the conversational agent.

Agora's real-time network is the communications infrastructure in the announced integration. It should not be confused with the AI model itself: transport and inference are different parts of the system.

## Where MCP fits

MCP (Model Context Protocol) is a tool-integration layer that can let an AI agent discover or call external capabilities. For example, an agent might query a weather service, read a sensor dashboard or trigger an authorized smart-home action.

MCP does not transport microphone audio and is not a replacement for WebRTC. A useful way to think about the architecture is:

- WebRTC: carries the real-time audio session.
- Conversational agent: manages dialogue and model interaction.
- MCP: connects the agent to tools and services.

Tool access should be limited to explicit permissions. Actions that affect physical devices, access accounts or expose private data need authentication, authorization and clear confirmation rules.

## ESP-Mosaico as a voice interface

ESP-Mosaico includes an ESP32-S31, onboard microphone, ES8311 audio codec, NS4150B mono amplifier, speaker and a 2.16-inch AMOLED touchscreen. This combination makes it an interesting physical interface for voice AI: audio can be captured and played on the board while the display provides captions, status or touch controls. If you are comparing display hardware for another project, see the [ESP32 Board & Display Selector](/tools/esp32-touchscreen-selector/) and the [ESP32 touchscreen displays guide](/esp32-touchscreen-displays-guide/).

Espressif's announcement lists ESP-Mosaico and ESP32-S31 among the integration's supported platforms. It also presents three example scenarios:

### Speak to Build

A user describes an application by voice and an AI-assisted workflow helps turn the request into software. This is related to, but distinct from, a conventional always-on voice assistant.

### Pocket Interpreter

The device acts as a speech translation endpoint, with translated captions shown on the display. The screen is useful because a voice-only translation can be difficult to review in noisy environments.

### Voice Home Hub

The user speaks naturally to control connected services. This scenario benefits from MCP or equivalent tool interfaces, but must be designed with careful authorization for actions such as unlocking doors, changing heating settings or controlling appliances.

These are vendor-presented examples, not demonstrations reproduced by Embedded Nerd.

## What the public Espressif demo currently supports

The public [ESP WebRTC Solution repository](https://github.com/espressif/esp-webrtc-solution) includes `solutions/agora_demo`, currently documented as an **Agora Bot Station duplex-audio demo for the ESP32-S3-Korvo V2**.

The README specifies ESP-IDF 5.4.4 or newer, the official Korvo V2 board, two USB connections (POWER and UART), a 2.4 GHz Wi-Fi network, an Agora project and Bot Station deployment. Developers configure the App ID, App Certificate, WHIP endpoint, Bot Station API endpoint, hardware model and Wi-Fi credentials. On first boot, the board requests a six-digit pairing code; the developer pairs it with an Agent in the Bot Station console. The service then assigns a channel and device/agent UIDs for each conversation.

The demo uses Opus audio at 16 kHz, mono in both directions. Playback is stereo so acoustic echo cancellation can use the speaker reference. After pairing, the firmware stores a device token in NVS and uses a short-lived WHIP JWT to join the assigned session. The README explicitly warns not to commit credentials, App Certificates, device tokens or generated JWTs; production firmware should protect persistent credentials with NVS encryption or equivalent secure storage.

**Important ESP-Mosaico caveat:** the currently inspected public README specifies the Korvo V2 board profile (`esp32_s3_korvo_2_3`) and its audio hardware. It does not provide a ready-to-flash ESP-Mosaico build profile or Mosaico-specific audio configuration. Do not copy its board profile, pin assignments, codec setup or audio configuration to ESP-Mosaico.

Espressif's announcement lists ESP-Mosaico among the platforms for the integration, but the public demo README remains a Korvo V2-specific implementation. A reproducible Mosaico tutorial still needs a Mosaico-specific example or verified adaptation, including its BSP, codec/audio path, board revision, memory configuration and compatible ESP-IDF version.

## Network and latency considerations

Voice quality depends on more than a successful WebRTC connection. Evaluate Wi-Fi coverage, packet loss and jitter, end-to-end response latency, audio buffering and interruption handling, reconnection after temporary outages, cloud region and remote-agent availability.

A useful test plan should measure the time between the end of a user utterance and the start of the response, as well as audio dropouts, false turn endings and the ability to interrupt the agent. Embedded Nerd has not collected such measurements for ESP-Mosaico.

## Privacy and security

A cloud conversational assistant generally sends microphone audio to a remote provider for processing. Before deployment, identify which provider receives audio, where the service processes it, what is retained, and whether audio or transcripts can be used for service improvement.

Never commit `sdkconfig`, Wi-Fi credentials, App Certificates, device tokens or generated JWTs. A production design should use secure provisioning and NVS encryption or equivalent protection for persistent credentials.

For a real product, use secure provisioning, short-lived tokens where supported, encrypted transport, least-privilege tool access and a clear way to mute or disable the microphone. Do not place long-lived signing secrets in public firmware or source control. For smart-home actions, require authorization appropriate to the risk.

## Agora trial and operating costs

**Pricing checked: December 8, 2026.** Agora's published pricing for the Conversational AI Engine lists **US$0.10 per audio-task minute**, with the **first 300 minutes free**. The published price includes selected ASR, LLM and TTS models when using Agora-managed model keys; the pricing documentation says the same audio-task fee applies when bringing your own model-provider key (BYOK). Contracted pricing or other model arrangements may differ.

Do not assume that the AI audio-task fee is the only cost. Agora's pricing documentation illustrates a separate RTC audio charge: a 10-minute example totals **US$1.0099**, comprising US$1.00 for the Conversational AI Engine audio task and US$0.0099 for the user's RTC audio. That is an example under the documented pricing configuration, not a universal quote for every deployment.

Before estimating a project, confirm the current billing definition, free-quota eligibility, selected model providers, RTC usage, region and any additional services. Also account for hosting and any external APIs connected through MCP. The 300-minute allowance is an introductory quota, not a permanent unlimited free tier.

Sources: [Agora Conversational AI pricing](https://www.agora.io/en/pricing/) and [Agora preview pricing documentation](https://docs.agora.io/en/ai/platform/reference/pricing).

## A practical evaluation checklist

Before committing to a voice-enabled ESP32 product, confirm:

1. The specific board and revision have a supported audio example.
2. Microphone and speaker paths are initialized with the correct BSP and codec settings.
3. The example's ESP-IDF version and dependencies match the development environment.
4. Agora project credentials and device identity are provisioned securely.
5. The device can reconnect after Wi-Fi or service interruption.
6. Audio latency, interruptions and dropouts are measured on the target network.
7. Cloud processing, retention, privacy and billing terms are acceptable.
8. Any MCP tools have explicit authorization and safe failure behaviour.

## Conclusion

The Espressif and Agora integration gives ESP32 developers a practical route toward conversational devices that use a cloud agent while retaining local audio, display and control hardware. ESP-Mosaico is particularly interesting because it combines the ESP32-S31 with an onboard microphone, speaker and AMOLED interface.

For ESP-Mosaico, treat this as an announced integration direction rather than a ready-to-flash, verified setup until board-specific audio support is documented.

## ESP32 voice assistant FAQ

### Can an ESP32 run a voice assistant?

Yes. An ESP32 can act as the audio and user-interface endpoint for a cloud-based voice assistant. In this WebRTC and Agora architecture, the device captures and plays audio while the cloud runs the conversational agent and AI models.

### Does the ESP32 run the LLM locally?

Not in the architecture covered here. ASR, LLM and TTS are handled by cloud services, or by a cloud voice-to-voice model. The ESP32 manages audio I/O, connectivity and local controls.

### Can I flash the public Agora demo to an ESP-Mosaico?

Not as-is. The currently documented public demo targets the ESP32-S3-Korvo V2. ESP-Mosaico needs a verified board-specific audio and BSP configuration before that example can be treated as a reproducible build.

### Does an ESP32 voice assistant need an internet connection?

This cloud-based design does. Audio is streamed to remote services, so network quality, service availability, latency, privacy terms and recurring costs all affect the user experience.

## Official sources

- [Espressif Developer Portal — Conversational AI on ESP32 with Agora (November 25, 2026)](https://developer.espressif.com/blog/2026/11/conversational-ai-esp32-agora/)
- [Espressif ESP WebRTC Solution repository](https://github.com/espressif/esp-webrtc-solution)
- [Agora — Conversational AI on ESP32 with Espressif](https://www.agora.io/en/blog/conversational-ai-on-esp32-agora-espressif/)
- [Agora Conversational AI pricing](https://www.agora.io/en/pricing/)
- [Agora preview pricing documentation](https://docs.agora.io/en/ai/platform/reference/pricing/)
- [ESP-WebRTC Solution technical documentation](https://docs.espressif.com/projects/esp-adf/en/latest/solution-center/esp-webrtc-solution.html)
- [ESP-Mosaico product page on Embedded Nerd](/products/esp-mosaico/)
