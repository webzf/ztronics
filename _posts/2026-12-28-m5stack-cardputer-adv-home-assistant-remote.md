---
sitemap:
  priority: 0.8
  changefreq: monthly
title: "M5Stack Cardputer-Adv Home Assistant Remote: MQTT Setup Guide"
title_tag: "Cardputer-Adv Home Assistant Remote & MQTT Setup"
excerpt: "Turn the M5Stack Cardputer-Adv into a portable Home Assistant remote over MQTT: rooms setup, PlatformIO upload and security tips."
seo_description: "Turn the M5Stack Cardputer-Adv into a portable Home Assistant remote over MQTT: rooms setup, PlatformIO upload and security tips."
layout: single
permalink: /m5stack-cardputer-adv-home-assistant-remote/
lang: en
page_id: article-m5stack-cardputer-adv-home-assistant-remote
translation_id: m5stack-cardputer-adv-home-assistant-remote
internal_links: true
show_date: false
read_time: false
last_modified_at: 2026-12-28
toc: true
toc_label: "Contents"
toc_sticky: true
toc_levels: 2
header:
  teaser: /assets/images/products/cardputer-adv-front.webp
  overlay_image: /assets/images/header3.webp
  overlay_filter: 0.5
  image: /assets/images/products/cardputer-adv-front.webp
  og_image: /assets/images/products/cardputer-adv-front.webp
  og_image_alt: "M5Stack Cardputer-Adv handheld ESP32-S3 computer with keyboard and colour display"
categories:
  - ESP32
  - Home Automation
  - IoT
internal_link_keywords:
  - "M5Stack Cardputer-Adv"
  - "Cardputer Home Assistant remote"
  - "ESP32 Home Assistant"
  - "MQTT"
  - "ESP32-S3"
  - "Home Assistant remote"
tags:
  - M5Stack
  - Cardputer-Adv
  - ESP32-S3
  - Home Assistant
  - MQTT
  - PlatformIO
  - Smart Home
  - IoT
sidebar:
  nav: "embedded"
related: true
related_posts:
  - /products/m5stack-cardputer-adv/
  - /products/m5stack-cardputer-mesh-kit/
share: true
seo_title: "Cardputer-Adv Home Assistant Remote & MQTT Setup"
---

<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@graph": [
    {
      "@type": "TechArticle",
      "@id": {{ page.url | absolute_url | append: "#article" | jsonify }},
      "headline": {{ page.title | jsonify }},
      "description": {{ page.seo_description | default: page.excerpt | strip_html | strip_newlines | jsonify }},
      "mainEntityOfPage": {
        "@type": "WebPage",
        "@id": {{ page.url | absolute_url | jsonify }}
      },
      "image": {{ page.header.og_image | default: page.header.image | absolute_url | jsonify }},
      "dateModified": {{ page.last_modified_at | date_to_xmlschema | jsonify }},
      "author": {
        "@type": "Organization",
        "name": "Embedded Nerd",
        "url": "https://embeddednerd.com/"
      },
      "publisher": {
        "@type": "Organization",
        "name": "Embedded Nerd",
        "url": "https://embeddednerd.com/"
      }
    },
    {
      "@type": "BreadcrumbList",
      "@id": {{ page.url | absolute_url | append: "#breadcrumb" | jsonify }},
      "itemListElement": [
        {
          "@type": "ListItem",
          "position": 1,
          "name": "Home",
          "item": "https://embeddednerd.com/"
        },
        {
          "@type": "ListItem",
          "position": 2,
          "name": {{ page.title | jsonify }},
          "item": {{ page.url | absolute_url | jsonify }}
        }
      ]
    }
  ]
}
</script>

The **M5Stack Cardputer-Adv** is a compact ESP32-S3 computer with a physical keyboard and colour display. Those features make it a natural fit for small standalone interfaces, and one particularly useful example is a handheld remote for **Home Assistant**.

A public GitHub project by [MajsterTukan](https://github.com/MajsterTukan/Cardputer-HA-Remote) turns the Cardputer-Adv into a room-based smart-home controller. It can display live entity states and operate lights, switches, covers, scenes, scripts and buttons through MQTT.

This guide examines how the project is organised, what you need to run it, how its configuration workflow fits together and which security details deserve attention before connecting it to a real home.

> **Editorial and testing note:** This is a technical walkthrough based on the project's public README, configuration files and firmware source, together with M5Stack's official documentation. Embedded Nerd does not own this Cardputer-Adv and has not physically built, compiled, uploaded or tested the project against a live Home Assistant installation. Follow the upstream repository for the latest files and report any version-specific problems to its maintainer.

![M5Stack Cardputer-Adv handheld ESP32-S3 computer with keyboard and colour display](/assets/images/products/cardputer-adv-front.webp)

## What the project does

The Cardputer becomes a small, portable control surface for a Home Assistant installation. Instead of opening a phone app, you can navigate between configured rooms with the keyboard and select a device or action on the built-in screen.

The current project documentation describes these functions:

- Navigate between rooms and their configured entities.
- Display live states received from Home Assistant.
- Switch supported lights and switches on or off.
- Open, stop and close supported covers.
- Activate scenes and scripts, and press Home Assistant button entities.
- Display sensors and binary sensors without controlling them.
- Show room temperature and humidity when those sensor roles are configured.
- Cache the latest known entity states in non-volatile storage.
- Reconnect to Wi-Fi and MQTT after a connection is interrupted.
- Put the display to sleep without intentionally disconnecting the remote.

This is more than a generic MQTT terminal. The firmware presents a compact room-and-device interface, while a generated Home Assistant package handles the communication between MQTT messages and Home Assistant entities.

The upstream README identifies the current release as **Cardputer ADV Smart Home Remote v0.2.0**. Check the repository before following the steps below because configuration formats and dependencies can change.

## Using the Cardputer as a Home Assistant remote

The project organises the display around rooms and the entities assigned to each room. The README documents the following keyboard controls:

| Key | Action |
|---|---|
| `Fn` + Left / Right | Previous or next room |
| `Fn` + Up / Down | Previous or next entity |
| `A` / `D` | Alternative room navigation |
| `W` / `S` | Alternative entity navigation |
| `Enter` | Toggle a light or switch; activate a scene, script or button; stop a cover |
| `1` / `2` / `3` | Open, stop or close a cover |
| `R` | Request a full state refresh |

The first key press after the display has gone to sleep wakes the screen rather than executing an action. This is a useful safeguard against an accidental key press triggering a light or moving a cover while the display is asleep.

The interface can show a cached state while waiting for a fresh MQTT update. The project marks a cached value with a `~` prefix. Treat that marker as a reminder that the value is the last known state, not confirmation of the entity's current state.

The project is designed specifically for the **M5Stack Cardputer-Adv**. The product card below links to its full specifications and current buying options.

<div class="en-hardware-grid">
  {% assign cardputer_product = site.products | where: "product_id", "m5stack-cardputer-adv" | first %}
  {% if cardputer_product %}
    {% include product-card.html product=cardputer_product %}
  {% endif %}
</div>

## Cardputer-Adv hardware and software requirements

### Hardware

| Component | Purpose |
|---|---|
| M5Stack Cardputer-Adv | Handheld controller and display |
| USB-C data cable | Firmware upload and serial diagnostics |
| Wi-Fi network (2.4 GHz) | Connects the Cardputer to the MQTT broker |
| Home Assistant host | Runs the automations and publishes entity states |
| MQTT broker | Carries commands and state updates |

The project is designed for the **Cardputer-Adv**, not automatically for the original Cardputer or every ESP32-S3 board. The Adv uses the Stamp-S3A/ESP32-S3FN8 platform and has a 240 × 135 ST7789V2 display, 56-key keyboard, microSD slot, BMI270 motion sensor, audio hardware and expansion connectors. The remote mainly uses the display, keyboard, Wi-Fi and battery-powered handheld form factor.

Read the [M5Stack Cardputer-Adv product page](/products/m5stack-cardputer-adv/) for the buying guide and the [official Cardputer-Adv documentation](https://docs.m5stack.com/en/core/Cardputer-Adv) for the latest specifications, download-mode instructions and hardware details.

![M5Stack Cardputer-Adv showing its built-in display and keyboard in a product-use photo](/assets/images/products/cardputer-adv-real-use.webp)

*Hardware reference image of the Cardputer-Adv. This is not a screenshot of the Home Assistant remote firmware.*

### Software

You will need:

- A working Home Assistant installation.
- The Home Assistant MQTT integration.
- An MQTT broker, such as the Mosquitto broker add-on.
- Visual Studio Code with PlatformIO, or PlatformIO Core.
- Python 3 to run the project's configuration generator.
- The [Cardputer-HA-Remote repository](https://github.com/MajsterTukan/Cardputer-HA-Remote).

The repository's PlatformIO environment is named `cardputer-adv`. Its current dependency list includes M5Stack's Cardputer library, PubSubClient for MQTT, ArduinoJson and IRremote. PlatformIO resolves the pinned versions declared in `platformio.ini`.

## How the system is organised

The most important design decision is that the Cardputer does **not** call the Home Assistant REST API directly and does not need a Home Assistant administrator token. Instead, it exchanges messages with an MQTT broker. Home Assistant automations translate approved commands into entity actions and publish state changes back to MQTT.

![System architecture of the M5Stack Cardputer-Adv Home Assistant remote, showing the handheld, MQTT broker and Home Assistant](/assets/images/articles/cardputer-adv-home-assistant-remote/cardputer-ha-architecture.svg)

*The MQTT broker routes messages; Home Assistant remains responsible for authorising and executing entity actions.*

This separation has practical advantages. The Cardputer only needs MQTT credentials, a broker address and the entity information compiled into its firmware. Home Assistant remains responsible for interpreting commands and interacting with lights, covers, scenes and other entities.

It also means that the controller depends on a working local network, broker and Home Assistant automation package. If one of those services is unavailable, the device cannot perform a new action through the system.

### MQTT topics

The project uses a configurable base topic. The supplied configuration uses `home/cardputer`.

| Topic | Direction | Purpose |
|---|---|---|
| `home/cardputer/command` | Cardputer → Home Assistant | Sends an entity command |
| `home/cardputer/state/<entity_id>` | Home Assistant → Cardputer | Publishes an entity state |
| `home/cardputer/request_state` | Cardputer → Home Assistant | Requests a complete state refresh |
| `home/cardputer/status` | Cardputer → broker | Reports the remote's online/offline status |

State messages are published as retained MQTT messages. Retained messages allow a newly connected remote to receive the latest published state without waiting for the next physical change in every entity.

The project also uses an MQTT Last Will and Testament (LWT) status. The broker can publish the configured offline status if the client disconnects unexpectedly. This is useful for distinguishing a connected remote from one that has disappeared from the network.

![MQTT command and state lifecycle for the Cardputer Home Assistant remote, including the Home Assistant entity allowlist](/assets/images/articles/cardputer-adv-home-assistant-remote/cardputer-ha-command-flow.svg)

*Command path: the entity allowlist is checked before Home Assistant selects a service action. The resulting state is then published back to the Cardputer.*

## Configure the rooms and devices

The main device list lives in `config/devices.json`. This file describes the rooms, the entities shown in each room, their display names and their entity types.

The supplied configuration is an example, not a ready-made configuration for your home. Replace its example entity IDs with IDs that actually exist in your Home Assistant installation.

A simplified room entry looks like this:

```json
{
  "name": "Living Room",
  "devices": [
    {
      "name": "Main Light",
      "entity_id": "light.living_room_main",
      "type": "light"
    },
    {
      "name": "Temperature",
      "entity_id": "sensor.living_room_temperature",
      "type": "sensor",
      "climate_role": "temperature"
    }
  ]
}
```

The example shows the structure only. It does not create those entities in Home Assistant. Use the exact entity IDs shown in **Settings → Devices & services → Entities** in your own installation. The upstream repository's sample `devices.json` uses Polish room and device display names (for example, `Salon` and `Swiatlo glowne`). The example above uses English display names for readability; these labels can be changed freely, but the entity IDs must match your own Home Assistant entities.

### Supported entity types

The current generator recognises these entity domains:

| Type in the JSON file | Home Assistant domain | Function in the remote |
|---|---|---|
| `light` | `light.*` | Turn on or off |
| `switch` | `switch.*` | Turn on or off |
| `cover` | `cover.*` | Open, stop or close |
| `scene` | `scene.*` | Activate |
| `script` | `script.*` | Activate |
| `button` | `button.*` | Press |
| `sensor` | `sensor.*` | Read-only state |
| `binary_sensor` | `binary_sensor.*` | Read-only state |

The generator validates entity IDs and checks that the declared type matches the entity domain. It also rejects duplicate entities, unsupported types, empty room definitions and configurations that exceed the project's documented limits of 24 rooms, 64 devices, 24 characters per room name and 32 characters per device name.

For the room climate bar, a sensor can optionally use `climate_role` with either `temperature` or `humidity`. Assign no more than one sensor of each role in a room. If the role is not configured, the interface can show an empty placeholder instead of inventing a value.

**Display-name tip:** use short names and prefer basic ASCII characters. The project README warns that the compact display font may not render every international character correctly. This is especially relevant if you use accented room names or non-Latin alphabets.

### A configuration detail to check upstream

The README's `project_url` example is longer than the generator's 36-character limit, so keep the value in `devices.json` within that limit.

## Configure Wi-Fi and MQTT credentials

The repository includes `include/secrets.example.h` as a template. Create your private `include/secrets.h` file from it and enter:

- Your Wi-Fi network name and password.
- The IP address or hostname of the MQTT broker.
- The MQTT port.
- A dedicated MQTT username and password.
- The Cardputer client name, if you want to customise it.

The default MQTT port shown in the example is `1883`. Use the address that the Cardputer can reach on your local network; do not enter `localhost` unless the broker is actually running on the Cardputer, which is not the architecture used here.

The project README states that `secrets.h` is excluded from version control. Verify that this remains true in the version you download before committing or sharing your configuration. Never publish your Wi-Fi or MQTT password in a public repository, screenshot or support post.

## Generate the firmware and Home Assistant package

One useful feature of this project is its configuration generator. Rather than maintaining the room list independently in the firmware and Home Assistant YAML, the script reads `config/devices.json` and generates both sides.

From the root of the cloned repository, run:

```bash
python scripts/generate_config.py
```

The generator creates or updates:

- `include/generated_config.h`, which provides the room and entity definitions used by the firmware.
- `home_assistant/cardputer_remote.yaml`, which contains the Home Assistant automations for handling commands and publishing states.

PlatformIO also runs the generator before a build, according to the project's current configuration. Running it manually first is useful because validation errors are easier to inspect before you start compiling.

![Cardputer remote configuration workflow showing devices.json, the generator, generated firmware header and Home Assistant package](/assets/images/articles/cardputer-adv-home-assistant-remote/cardputer-ha-config-workflow.svg)

*The JSON file is the source of truth for both generated outputs. Update it first, then regenerate and deploy both sides.*

If validation fails, check the JSON syntax, room names, entity IDs, device types and climate roles. Correct the source `devices.json` file and run the generator again; do not hand-edit the generated header as a substitute for fixing the source configuration. One detail may surprise English-speaking users: the current upstream generator prints validation errors in Polish (for example, `Maksymalna liczba pomieszczen to 24` means “The maximum number of rooms is 24”, and `Nazwa urzadzenia ... jest za dluga` means “The device name ... is too long”). These are messages from the generator, not Home Assistant or PlatformIO errors. The generated Home Assistant automation aliases are also Polish: `Cardputer - wykonaj polecenie` means “Cardputer - execute command”, `Cardputer - publikuj zmiany stanow` means “Cardputer - publish state changes”, and `Cardputer - publikuj pelny stan` means “Cardputer - publish full state”. The aliases are display labels and do not affect automation behaviour.

## Add the package to Home Assistant

The generated YAML must be loaded by Home Assistant as a package. The upstream README documents two ways to do this. The packages-directory approach is usually easier to maintain when you have more than one package.

1. Open your Home Assistant `configuration.yaml`.
2. Add the package include under the existing `homeassistant:` key.
3. Create the `packages` directory if it does not already exist.
4. Copy the generated `cardputer_remote.yaml` into that directory.
5. Validate the Home Assistant configuration.
6. Restart Home Assistant after the configuration check succeeds.

The include is:

```yaml
homeassistant:
  packages: !include_dir_named packages
```

Do not add a second top-level `homeassistant:` key if one already exists. Merge the `packages` setting into the existing section and preserve any other settings already configured there.

The alternative is to include the generated YAML file directly under a named package. Follow the exact structure in the upstream README if you choose that approach; the `packages` option expects a mapping of package names, not an arbitrary automation file at the wrong YAML level.

After changing rooms or entities in `devices.json`, run the generator again and copy the newly generated Home Assistant package to the Home Assistant configuration directory. The firmware and Home Assistant package must describe the same entity list.

For the current package mechanism and syntax, consult the official [Home Assistant packages documentation](https://www.home-assistant.io/docs/configuration/packages/) and [MQTT integration documentation](https://www.home-assistant.io/integrations/mqtt/).

## Build and upload with PlatformIO

Open the cloned repository in Visual Studio Code with the PlatformIO extension installed, or use a PlatformIO Core terminal.

The project declares the `cardputer-adv` environment. From the project root, build the firmware with:

```bash
pio run
```

If the build completes successfully and the Cardputer is connected over USB-C with a data-capable cable, upload it with:

```bash
pio run --target upload
```

The project README also documents the PlatformIO serial monitor:

```bash
pio device monitor
```

The configured serial speed is 115200 baud. Use the monitor to inspect connection and configuration messages when diagnosing a problem.

### Enter download mode

If the Cardputer is not detected for upload, the official M5Stack documentation describes this procedure:

1. Set the side power switch to **OFF**.
2. Press and hold the **G0** button.
3. Connect or reconnect the Cardputer to the computer using a USB-C data cable.
4. Release G0 after the device is detected.
5. Upload the firmware, then return the side switch to the normal operating position.

Use the [official download-mode instructions](https://docs.m5stack.com/en/core/Cardputer-Adv) if the procedure changes with a hardware or firmware revision.

![M5Stack Cardputer-Adv dimensions and enclosure outline](/assets/images/products/cardputer-adv-dimensions.webp)

*Manufacturer dimension reference for the handheld enclosure.*

## Security: important checks before connecting it

A handheld remote that can operate lights, covers and scripts should be treated as a control device, not as a harmless display.

The project uses several useful safeguards, but the network configuration still matters.

### Use a dedicated MQTT account

Do not reuse a Home Assistant administrator password as the MQTT password. Create a separate broker account for the Cardputer and grant it only the permissions it needs.

Where your broker supports access-control lists, restrict the account to the project's topic namespace. The exact read/write permissions should match the direction of each topic: the Cardputer publishes commands and refresh requests, receives entity states, and publishes its own status.

### Restrict the Cardputer's MQTT topics with an ACL

If your Mosquitto broker uses an access-control list, give the Cardputer a dedicated username and limit it to the topics the firmware actually uses. With the example base topic `home/cardputer`, a minimal Mosquitto ACL entry is:

```text
user cardputer_remote
topic write home/cardputer/command
topic write home/cardputer/request_state
topic write home/cardputer/status
topic read home/cardputer/state/+
```

Set `MQTT_USER` in the Cardputer's private `secrets.h` to `cardputer_remote` (or use your own ACL username). This allows the remote to publish commands, request a state refresh and publish its online/offline status, while only subscribing to individual entity-state topics. It does not grant access to every topic under the broker. If you change `mqtt_base_topic` in `devices.json`, update the ACL to match. Home Assistant needs its own broker permissions to publish states and receive commands; do not reuse the Cardputer's restricted account for Home Assistant.

### Keep MQTT on the trusted local network

The current project documentation describes plain MQTT on the local network and explicitly says it is not intended for public internet access. Do not expose port `1883` directly to the internet or forward it from your router.

If you need remote access to Home Assistant, use a properly secured remote-access method for Home Assistant rather than exposing the broker used by this handheld.

### Understand the entity allowlist

The generated Home Assistant package includes an explicit list of entities that can be acted on. The automation checks the requested entity against that list before selecting an action. This is an important boundary: a message should not be able to choose an arbitrary Home Assistant entity simply by changing its `entity_id` field.

Review the generated allowlist whenever you change `devices.json`. Only include entities that you are comfortable controlling from a physical remote.

### Remember that MQTT credentials still matter

The Cardputer does not need a Home Assistant administrator token, but it does need MQTT credentials. Those credentials are stored in the device's firmware configuration. Use a dedicated account with restricted permissions and rotate its password if the device is lost or the credentials are exposed.

## Troubleshooting

| Symptom | What to check |
|---|---|
| The display reports `NO CONFIGURATION` | Check that no `CHANGE_ME` placeholders remain in the private credentials file. |
| Wi-Fi connects but MQTT does not | Verify the broker hostname/IP, port, username, password and broker availability. |
| Entities show `UNKNOWN` | Confirm the entity IDs, generated Home Assistant package, MQTT integration and retained state messages. |
| A state begins with `~` | The displayed value is cached and has not yet been confirmed by a fresh MQTT update. |
| A command is sent but nothing happens | Check that the entity exists, its domain matches the configured type and it is present in the generated allowlist. |
| The Home Assistant configuration fails validation | Check the package include, YAML indentation and whether you accidentally created a duplicate `homeassistant:` key. |
| PlatformIO cannot find the board during upload | Use a USB-C data cable and follow the G0 download-mode procedure. |
| The generator rejects the device list | Validate JSON syntax, duplicate IDs, entity domains, name lengths and the room/device limits. |

When troubleshooting, change one thing at a time. First confirm that the Cardputer joins Wi-Fi, then confirm that it connects to MQTT, and only then investigate entity state messages and Home Assistant actions. This order helps separate network problems from configuration and automation problems.

## Project limitations and licensing

This project is a useful example of a compact MQTT control surface, but it has practical limits:

- It depends on Home Assistant and an MQTT broker being available on the network.
- The display is small, so room names and entity labels should be concise.
- The firmware configuration and Home Assistant package must stay synchronised.
- Plain MQTT on port 1883 should remain inside a trusted network.
- The current project documentation does not describe a cloud or internet-facing control path.

**Licensing note:** At the time this article was prepared, the public repository did not contain a visible `LICENSE` file. A public GitHub repository is not automatically licensed for reuse or redistribution. This article therefore links to the author's repository and describes its documented architecture; it does not republish the firmware, copy its source files or offer a modified firmware download. Contact the maintainer for permission before redistributing or incorporating the project's code into another product.

## Frequently asked questions

### What is the difference between the Cardputer and Cardputer-Adv?

The Cardputer-Adv is an updated version of the original Cardputer. It uses the Stamp-S3A and adds a BMI270 motion sensor, an updated audio subsystem, a 3.5 mm headphone jack and a 14-pin expansion bus. The original Cardputer has a different audio and expansion arrangement. See the [Cardputer-Adv product guide](/products/m5stack-cardputer-adv/) for a side-by-side comparison.

### Does this Home Assistant remote work with ESPHome?

No. This project does not use ESPHome. It runs custom firmware built with PlatformIO on the Cardputer-Adv and communicates with Home Assistant through MQTT. Home Assistant automations handle the commands and publish entity states; ESPHome is not part of this architecture.

### What can I use a Cardputer-Adv for?

The Cardputer-Adv can be used for portable ESP32 tools, compact control interfaces, IoT prototypes, data logging, audio and motion-sensing experiments, and projects with compatible expansion modules. This Home Assistant remote is one example of using its built-in keyboard and display. See the [M5Stack Cardputer-Adv product guide](/products/m5stack-cardputer-adv/) for specifications, accessories and buying options.

### Can I use the original M5Stack Cardputer instead of the Cardputer-Adv?

The project identifies the Cardputer-Adv as its target. The original Cardputer has hardware differences, so do not assume that the same firmware will work without changes. Check the repository's supported board and dependency versions before trying another model.

### Does the Cardputer need a Home Assistant API token?

No Home Assistant administrator token is used in the documented architecture. The Cardputer communicates with the MQTT broker, while Home Assistant automations process the commands and publish states.

### Does it work without an MQTT broker?

No. MQTT is the communication layer between the handheld and Home Assistant in this project. A working broker and Home Assistant MQTT integration are required.

### Can it control covers and scenes as well as lights?

Yes. The documented firmware and generated package support lights, switches, covers, scenes, scripts and button entities. Sensors and binary sensors are displayed as read-only values.

### Can I add my own rooms and devices?

Yes. The intended workflow is to edit `config/devices.json` and run the generator. It creates the firmware configuration and the Home Assistant package from the same entity list. Respect the validation limits and keep the generated package synchronised with the firmware.

### Is the project tested by Embedded Nerd?

No. This article is a source-based technical walkthrough. We have not physically tested the Cardputer-Adv, compiled the firmware on a local device or connected it to a live Home Assistant installation.

### Can I redistribute or modify the original firmware?

The repository did not show an explicit license when reviewed, so ask the maintainer for permission before redistributing or modifying the firmware.

## Where to go next

To explore the hardware and the upstream implementation, start with the [M5Stack Cardputer-Adv product guide](/products/m5stack-cardputer-adv/) and the [Cardputer-HA-Remote project on GitHub](https://github.com/MajsterTukan/Cardputer-HA-Remote). For a different Home Assistant display approach, see the [Seeed reTerminal E1003 Home Assistant and ESPHome guide](/reterminal-e1003-home-assistant-esphome-dashboard/).

The key lesson from this project is architectural: a small ESP32-S3 device can become a useful smart-home controller when its local interface, MQTT messaging and Home Assistant automation responsibilities are kept separate. The Cardputer-Adv supplies the physical controls; MQTT transports the messages; and Home Assistant remains in charge of the actual devices.
