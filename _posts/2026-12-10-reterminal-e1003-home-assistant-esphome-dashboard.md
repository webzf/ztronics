---
title: "Build a Home Assistant Touchscreen Dashboard with Seeed reTerminal E1003 (ESPHome)"
title_tag: "reTerminal E1003 + Home Assistant: ESPHome Touch Dashboard"
layout: single
permalink: /reterminal-e1003-home-assistant-esphome-dashboard/
lang: en
page_id: article-reterminal-e1003-home-assistant-esphome-dashboard
translation_id: reterminal-e1003-home-assistant-esphome-dashboard
internal_links: true
excerpt: "Build a Home Assistant touchscreen dashboard with the Seeed reTerminal E1003, ESPHome, its IT8951 ePaper display and GT911 touch controller."
show_date: false
read_time: false
last_modified_at: 2026-12-10
header:
  overlay_image: /assets/images/header3.webp
  overlay_filter: 0.5
categories: [Home Assistant, ESP32, ESPHome, ePaper, Projects]
tags: [Seeed Studio, reTerminal E1003, ESP32-S3, IT8951, GT911, Home Assistant dashboard, ESPHome]
sidebar:
  nav: "embedded"
toc_label: "Contents"
related: true
related_posts:
  - /products/seeed-reterminal-e1003/
  - /seeed-reterminal-e-series-comparison/
seo_title: "reTerminal E1003 + Home Assistant: ESPHome Touch Dashboard"
seo_description: "Build a wall-mounted Home Assistant dashboard on the Seeed reTerminal E1003 with ESPHome: ePaper display, GT911 touch button and live sensor data."
---

<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@graph": [
    {
      "@type": "TechArticle",
      "@id": {{ page.url | absolute_url | append: "#article" | jsonify }},
      "headline": {{ page.seo_title | default: page.title | jsonify }},
      "description": {{ page.seo_description | default: page.excerpt | strip_html | strip_newlines | jsonify }},
      "mainEntityOfPage": {"@type": "WebPage", "@id": {{ page.url | absolute_url | jsonify }}},
      "datePublished": {{ page.date | date_to_xmlschema | jsonify }},
      "dateModified": {{ page.last_modified_at | date_to_xmlschema | jsonify }},
      "image": ["https://embeddednerd.com/assets/images/reterminal-e1003-ha-dashboard-layout.svg"],
      "author": {"@type": "Organization", "name": "Embedded Nerd", "url": "https://embeddednerd.com/"},
      "publisher": {"@type": "Organization", "name": "Embedded Nerd", "url": "https://embeddednerd.com/"}
    },
    {
      "@type": "BreadcrumbList",
      "@id": {{ page.url | absolute_url | append: "#breadcrumb" | jsonify }},
      "itemListElement": [
        {"@type": "ListItem", "position": 1, "name": "Home", "item": "https://embeddednerd.com/"},
        {"@type": "ListItem", "position": 2, "name": {{ page.title | jsonify }}, "item": {{ page.url | absolute_url | jsonify }}}
      ]
    }
  ]
}
</script>

The **Seeed Studio reTerminal E1003** combines a 10.3-inch monochrome ePaper panel with 16-level grayscale, partial refresh and a capacitive touchscreen. That makes it an interesting platform for a Home Assistant room dashboard: sensor values can remain visible with low visual clutter, while a touch target provides a simple control.

In this guide, we build a living-room interface showing temperature, humidity and occupancy, plus a touchscreen button that toggles a Home Assistant light. ESPHome renders the interface locally using the IT8951 display component and reads touch input from the GT911 controller.

<figure>
  <img src="/assets/images/reterminal-e1003-ha-dashboard-layout.svg" alt="Illustrative 4:3 layout mock-up of a reTerminal E1003 Home Assistant dashboard showing temperature, humidity, occupancy and a light control button" loading="lazy" decoding="async" style="width: 100%; max-width: 900px; height: auto;">
  <figcaption>Illustrative dashboard layout based on the ESPHome drawing lambda in the example YAML. This is an SVG mock-up, not a photograph or a screenshot from a physical E1003.</figcaption>
</figure>

> **Validation and testing:** The configuration supplied with this guide passed ESPHome 2026.11.2 validation and compiled successfully for the ESP32-S3 with ESP-IDF 5.5.6. Embedded Nerd has not installed it on a physical reTerminal E1003. Display rendering, touch coordinates, Home Assistant runtime behavior and power consumption have not been verified on hardware. This is a compiled reference configuration, not a physically tested project.

## What the dashboard does

- Shows living-room temperature and relative humidity from Home Assistant.
- Displays motion state as `DETECTED` or `CLEAR`.
- Provides a large touchscreen region to toggle `light.living_room`.
- Reflects the reported light state with `LIGHT: ON` or `LIGHT: OFF`.
- Debounces redraw requests to avoid unnecessary ePaper updates.

An ePaper display is best for information that changes occasionally. It is not intended to behave like a continuously animated LCD dashboard.

## Hardware and software requirements

You need a Seeed reTerminal E1003, Home Assistant with the ESPHome integration, a 2.4 GHz Wi-Fi network and existing Home Assistant entities for temperature, humidity, motion and the light. Use ESPHome **2026.7.0 or later**, as required by Seeed's current E1003 display cookbook. The configuration was compiled with ESPHome 2026.11.2.

The E1003 is based on the ESP32-S3, with 8 MB PSRAM and 32 MB flash. Its monochrome ePaper panel can render 16 grayscale levels; it is not a full-colour display. The capacitive touchscreen uses a GT911 controller. The display's logical dimensions in this configuration are 1872 × 1404 in landscape orientation.

See the [reTerminal E1003 product page](/products/seeed-reterminal-e1003/) for hardware details and purchase information, or the [reTerminal E Series comparison](/seeed-reterminal-e-series-comparison/) to compare all four models. The product page may contain affiliate links; Embedded Nerd may earn a commission from qualifying purchases at no extra cost to you.

## How the hardware and Home Assistant connect

The ESP32-S3 communicates with the IT8951 display controller over SPI: GPIO7 is clock, GPIO9 is MOSI and GPIO8 is MISO. The GT911 touchscreen uses I²C on GPIO19 (SDA) and GPIO20 (SCL), with GPIO2 as interrupt and GPIO48 as reset.

Home Assistant supplies the sensor and light states through the ESPHome Native API. The ESP32 draws the dashboard itself; this is not a browser-based Lovelace view. When the touchscreen region is pressed, ESPHome sends a `light.toggle` action to Home Assistant.

## Prepare your Home Assistant entities

The example configuration uses the following entity IDs. Replace them with the IDs in your own installation:

| Purpose | Example entity ID |
|---|---|
| Temperature | `sensor.living_room_temperature` |
| Humidity | `sensor.living_room_humidity` |
| Motion / occupancy | `binary_sensor.living_room_motion` |
| Light to control | `light.living_room` |

Temperature redraws are filtered to changes of at least 0.5 °C; humidity redraws require a change of at least 2 percentage points. Occupancy uses a two-minute delayed-off filter to prevent a brief gap in motion detection from immediately showing `CLEAR`.

If you do not have a motion sensor, replace the occupancy entity with another binary sensor or remove the occupancy block from the YAML and display lambda.

## Configure ESPHome and secrets

Create a new ESPHome device for the E1003 and use the [complete YAML configuration](/assets/downloads/reterminal-e1003-home-assistant-dashboard.yaml). Keep credentials in `secrets.yaml`, not in the published file. The configuration expects these secret names:

```yaml
wifi_ssid: "YOUR_WIFI_NAME"
wifi_password: "YOUR_WIFI_PASSWORD"
fallback_ap_password: "A_STRONG_FALLBACK_PASSWORD"
reterminal_e1003__key: "YOUR_32_BYTE_BASE64_API_KEY"
ota_password: "YOUR_OTA_PASSWORD"
```

Generate a fresh 32-byte random API encryption key and encode it as Base64. The double underscore in `reterminal_e1003__key` is intentional in this configuration: the YAML references this exact secret name. Keep it identical in the device YAML and `secrets.yaml`. Never publish your Wi-Fi credentials, fallback access-point password or API key.

## Display, touchscreen and refresh behavior

The display uses ESPHome's `it8951` platform with model `seeed-reterminal-e1003`. The panel is monochrome, but the driver can render 16 grayscale levels. `GC16` selects the higher-quality grayscale waveform, while `full_update_every: 30` schedules a full refresh after the configured number of partial updates.

The relevant display block is:

```yaml
display:
  - platform: it8951
    id: epaper_display
    model: seeed-reterminal-e1003
    spi_id: epaper_spi_bus
    update_interval: never
    full_update_every: 30
    grayscale: true
    dithering: true
    update_mode: GC16
    transform:
      mirror_x: true
      mirror_y: false
```

Because `update_interval: never` disables periodic redraws, the full configuration explicitly redraws the display during startup. Its `on_boot` sequence waits for the board peripherals to initialize, then calls `it8951.update` with `mode: GC16`. Later redraws are requested by the shared refresh script after Home Assistant state changes. Check that this startup action remains in place if you adapt the YAML.

### Test GT911 touch input before creating the button

Start by confirming that the touchscreen reports coordinates. The complete configuration logs each touch event:

```yaml
touchscreen:
  - platform: gt911
    id: e1003_touch
    display: epaper_display
    interrupt_pin: GPIO2
    reset_pin: GPIO48
    transform:
      mirror_x: true
    on_touch:
      - logger.log:
          format: "Touch: x=%d, y=%d"
          args:
            - touch.x
            - touch.y
```

Flash a temporary build with this logging enabled, open the device logs and tap several known positions on the panel. Record the reported X/Y values and check their orientation before defining any touch region. Once the coordinates make sense, add the virtual touchscreen binary sensor for the button. The example uses X=80–1792 and Y=1080–1300:

```yaml
binary_sensor:
  - platform: touchscreen
    id: living_room_light_button
    touchscreen_id: e1003_touch
    x_min: 80
    x_max: 1792
    y_min: 1080
    y_max: 1300
    on_press:
      then:
        - homeassistant.action:
            action: light.toggle
            data:
              entity_id: light.living_room
```

The display draws the button in the same area and uses the reported light state to show `LIGHT: ON` or `LIGHT: OFF`. This gives the user visual feedback after Home Assistant reports the new state.

The coordinates, transform and physical touch response still need to be checked on an actual E1003. The configuration has compiled, but the touchscreen behavior has not been verified on hardware.

## Connect Home Assistant actions

After the ESPHome device is added to Home Assistant, open its ESPHome integration settings and enable **Allow the device to perform Home Assistant actions**. The touchscreen handler uses the current `homeassistant.action` syntax to call `light.toggle`. Use this current action form rather than older `homeassistant.service` examples. The `api:` section enables Native API encryption.

## Avoid unnecessary ePaper redraws

The configuration combines three measures:

- A 0.5 °C temperature delta filter.
- A 2-percentage-point humidity delta filter.
- A shared `refresh_display` script with a five-second delay and `mode: restart`.

When several changes arrive close together, restarting the script's delay coalesces them into a later redraw instead of refreshing the panel for every event. The light state is imported as a text sensor, allowing the button label to reflect Home Assistant's reported state. Occupancy displays `--` until its first state arrives, avoiding a false `CLEAR` during startup.

## Download the complete YAML

[Download the complete reTerminal E1003 Home Assistant dashboard YAML](/assets/downloads/reterminal-e1003-home-assistant-dashboard.yaml)

The file contains the board setup, PSRAM, SPI display, GT911 touchscreen, Home Assistant entity imports, touch action, refresh debounce script and complete display layout. Change the example entity IDs and provide your own secrets before compiling. The file is a single complete configuration, not a set of fragments to combine.

The successful build generated `firmware.ota.bin`. A successful compile checks the configuration and builds the firmware; it does not prove runtime behavior on a specific device.

## Understand the compile warnings

The compile completed successfully but reported hardware warnings:

- **GPIO19 and GPIO20:** required here for the GT911 I²C connection, but these pins are also associated with the ESP32-S3 USB-Serial-JTAG interface. This overlap can interfere with USB serial/JTAG logging or debugging while the touchscreen bus is active. After the device joins Wi-Fi, prefer ESPHome's wireless logs for routine debugging; keep in mind that initial USB flashing and recovery may still depend on the board's USB behavior.
- **GPIO45:** a strapping pin used for the buzzer output in the Seeed-derived configuration. External circuitry on strapping pins can affect boot behavior.
- **GPIO3:** a strapping pin used by the KEY0 button. Treat it with care when connecting or modifying external circuitry.
- **OTA password:** this validated YAML still uses a password for compatibility with the current build. For a new installation on ESPHome 2026.9.0 or later, ESPHome recommends encrypted OTA using the same API key: replace `password: !secret ota_password` with `encryption:` under the ESPHome OTA platform, and remove the password secret. Do not configure both options together. See the [ESPHome OTA encryption instructions](https://esphome.io/components/ota/esphome/).

The build report showed approximately 33.3% of the reported RAM region and 58.6% of the application flash partition used. These are compile-time size figures, not measurements of runtime memory headroom or power consumption.

## Power expectations: this is not a battery profile

This configuration keeps Wi-Fi and the ESPHome Native API available so Home Assistant can deliver entity updates and receive touch-triggered actions. It is an always-connected dashboard configuration, intended for external power, not a battery-optimized profile.

Do not apply Seeed's headline battery-life estimate to this setup. Manufacturer runtime estimates depend on a much less active usage pattern and refresh schedule. A battery-powered version would need a separate design for wake intervals, synchronization, touch behavior and update frequency, with corresponding changes to responsiveness.

## Troubleshooting

**The display stays blank or does not update**

- Check that the installed ESPHome version meets Seeed's 2026.7.0 minimum for the E1003 display driver.
- Recheck the SPI pins and `model: seeed-reterminal-e1003` setting.
- Check the ESPHome logs for display initialization errors.
- Remember that `update_interval: never` disables periodic redraws; an update must be triggered at startup or by the refresh script.

**Touch presses do not toggle the light**

- Check that GT911 initializes and that touch events appear in the logs.
- Verify the `mirror_x` transform and button X/Y boundaries against the physical screen orientation.
- Enable permission for the ESPHome device to perform Home Assistant actions.
- Confirm that `light.living_room` exists and is available.

**Temperature or humidity displays `--`**

- Confirm the entity IDs exist and have numeric states.
- Check that the device is connected to Home Assistant through the Native API.
- These display values come from the imported Home Assistant entities, not the local SHT4x sensor IDs.

**Occupancy stays at `--`**

- This is expected until the first state is received.
- Confirm that `binary_sensor.living_room_motion` exists and reports `on` or `off`.

## Further reading

- [Seeed Studio reTerminal E1003 product page](/products/seeed-reterminal-e1003/)
- [Seeed reTerminal E Series comparison](/seeed-reterminal-e-series-comparison/)
- [Seeed Studio E Series ESPHome display cookbook](https://wiki.seeedstudio.com/reterminal_e10xx_with_esphome/)
- [Seeed Studio advanced ESPHome cookbook: touch and peripherals](https://wiki.seeedstudio.com/reterminal_e10xx_with_esphome_advanced/)
- [ESPHome IT8951 display component](https://next.esphome.io/components/display/it8951/)
- [ESPHome GT911 touchscreen component](https://esphome.io/components/touchscreen/gt911/)
- [ESPHome Home Assistant sensor integration](https://esphome.io/components/sensor/homeassistant/)
- [ESPHome Native API](https://esphome.io/components/api/)

For model selection, start with the [reTerminal E Series comparison](/seeed-reterminal-e-series-comparison/). For specifications, purchase options and the E1003's strengths and limitations, see the [E1003 product page](/products/seeed-reterminal-e1003/).