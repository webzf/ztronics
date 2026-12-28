---
title: "Build a Home Assistant Touchscreen Dashboard with Seeed reTerminal E1003 (ESPHome)"
layout: single
permalink: /reterminal-e1003-home-assistant-esphome-dashboard/
lang: en
page_id: article-reterminal-e1003-home-assistant-esphome-dashboard
translation_id: reterminal-e1003-home-assistant-esphome-dashboard
internal_links: true
excerpt: "Build a Home Assistant touchscreen dashboard with the Seeed reTerminal E1003, ESPHome, its IT8951 ePaper display and GT911 touch controller."
show_date: false
date: 2026-12-10
read_time: false
last_modified_at: 2026-12-10
header:
  overlay_image: /assets/images/header3.webp
  overlay_filter: 0.5
og_image: /assets/images/reterminal-e1003-home-assistant-social-1200x630.png
og_image_alt: "Illustrative Seeed reTerminal E1003 Home Assistant touchscreen dashboard showing room temperature, humidity, occupancy and a light control"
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
seo_description: "Build a Home Assistant ePaper wall display with the Seeed reTerminal E1003 and ESPHome, using its touchscreen to control a light and show live sensor data."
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
      "image": ["https://embeddednerd.com/assets/images/reterminal-e1003-ha-dashboard-layout.webp"],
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
  <img src="/assets/images/reterminal-e1003-home-assistant-social-1200x630.png" alt="Illustrative Seeed reTerminal E1003 Home Assistant touchscreen dashboard showing room temperature, humidity, occupancy and a light control" width="1200" height="630" fetchpriority="high" decoding="async" style="width: 100%; max-width: 900px; height: auto;">
  <figcaption>Illustrative overview of the Home Assistant touchscreen dashboard built in this guide.</figcaption>
</figure>

<figure>
  <img src="/assets/images/reterminal-e1003-ha-dashboard-layout.svg" alt="Illustrative 4:3 layout mock-up of a reTerminal E1003 Home Assistant dashboard showing temperature, humidity, occupancy and a light control button" width="1872" height="1404" fetchpriority="high" decoding="async" style="width: 100%; max-width: 900px; height: auto;">
  <figcaption>Illustrative dashboard layout based on the ESPHome drawing lambda in the example YAML. This is an SVG mock-up, not a photograph or a screenshot from a physical E1003.</figcaption>
</figure>

> **Validation and testing:** The configuration supplied with this guide passed ESPHome 2026.11.2 validation and compiled successfully for the ESP32-S3 with ESP-IDF 5.5.6. Embedded Nerd has not installed it on a physical reTerminal E1003. Display rendering, touch coordinates, Home Assistant runtime behavior and power consumption have not been verified on hardware. This is a compiled reference configuration, not a physically tested project.

If you are comparing different Home Assistant interfaces, the [M5Stack Cardputer-Adv Home Assistant remote guide](/m5stack-cardputer-adv-home-assistant-remote/) covers a pocket-sized keyboard-and-display controller. It takes a different approach: custom PlatformIO firmware communicates through MQTT rather than using ESPHome's Native API.

## What the dashboard does

- Shows living-room temperature and relative humidity from Home Assistant.
- Displays motion state as `DETECTED` or `CLEAR`.
- Provides a large touchscreen region to toggle `light.living_room`.
- Shows `LIGHT: WAITING` until Home Assistant sends the first light state, then reflects `LIGHT: ON`, `LIGHT: OFF` or `LIGHT: ?` when the state is unknown or unavailable.
- Debounces redraw requests to avoid unnecessary ePaper updates.

An ePaper display is best for information that changes occasionally. It is not intended to behave like a continuously animated LCD dashboard.

## Hardware and software requirements

You need a Seeed reTerminal E1003, Home Assistant with the ESPHome integration, a 2.4 GHz Wi-Fi network and existing Home Assistant entities for temperature, humidity, motion and the light. The E1003 IT8951 display driver itself is supported from ESPHome 2026.7.0, but this complete YAML requires **ESPHome 2026.9.0 or later** because it uses encrypted OTA (`ota: ... encryption:`), introduced in ESPHome 2026.9.0. The configuration was compiled with ESPHome 2026.11.2. If you must stay on ESPHome 2026.7.x or 2026.8.x, use the password-based OTA fallback described in the migration notes below.

The E1003 is based on the ESP32-S3, with 8 MB PSRAM and 32 MB flash. The example keeps the onboard SHT4x sensor enabled as additional ESPHome entities, updated every 60 seconds, but the dashboard itself displays the separate temperature and humidity entities imported from Home Assistant. Its monochrome ePaper panel can render 16 grayscale levels; it is not a full-colour display. The capacitive touchscreen uses a GT911 controller. The display's logical dimensions in this configuration are 1872 × 1404 in landscape orientation.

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

The imported temperature and humidity sensor values themselves are filtered: the displayed temperature only changes after a delta of at least 0.5 °C, and humidity after a delta of at least 2 percentage points. This reduces redraws, but it also means the displayed readings can lag the latest Home Assistant values by up to those thresholds. Occupancy uses a two-minute delayed-off filter to prevent a brief gap in motion detection from immediately showing `CLEAR`.

If you do not have a motion sensor, replace the occupancy entity with another binary sensor or remove the occupancy block from the YAML and display lambda.

## Configure ESPHome and secrets

Create a new ESPHome device for the E1003 and use the [complete YAML configuration](/assets/downloads/reterminal-e1003-home-assistant-dashboard.yaml). Keep credentials in `secrets.yaml`, not in the published file. The configuration expects these secret names:

```yaml
wifi_ssid: "YOUR_WIFI_NAME"
wifi_password: "YOUR_WIFI_PASSWORD"
fallback_ap_password: "A_STRONG_FALLBACK_PASSWORD"
reterminal_e1003_api_key: "YOUR_32_BYTE_BASE64_API_KEY"
```

Generate a fresh 32-byte random API encryption key and encode it as Base64. The API encryption key is also used to encrypt OTA updates. The YAML enables this by adding a bare `encryption:` block under the ESPHome OTA platform; ESPHome reuses the API key, so no second key or OTA password is needed. Never publish your Wi-Fi credentials, fallback access-point password or API key.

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

Because `update_interval: never` disables periodic redraws, the configuration must explicitly refresh the panel during startup. The `on_boot` sequence runs at priority `-100`, waits two seconds for the display controller and touch bus to settle, then calls `it8951.update` with `mode: GC16`:

```yaml
esphome:
  on_boot:
    priority: -100
    then:
      - delay: 2s
      - it8951.update:
          id: epaper_display
          mode: GC16
```

Keep this startup update in place when adapting the YAML. Later redraws are requested by the shared refresh script after Home Assistant state changes.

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

The YAML routes the logger to `UART0`, not the ESP32-S3 USB-Serial/JTAG interface. For this test, open the device logs wirelessly in the ESPHome Dashboard after the device joins Wi-Fi; alternatively, use a suitable external UART adapter. A USB cable alone may not show these logs. Tap several known positions on the panel, record the reported X/Y values and check their orientation before defining any touch region. Once the coordinates make sense, add the virtual touchscreen binary sensor for the button. The example uses X=80–1792 and Y=1080–1300. The virtual button is marked `internal: true`, so it is not exposed as a separate entity in Home Assistant:

```yaml
binary_sensor:
  - platform: touchscreen
    id: living_room_light_button
    internal: true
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

The display draws the button in the same area and uses the reported light state to show `LIGHT: ON`, `LIGHT: OFF` or `LIGHT: ?` when the state is unknown or unavailable. A dedicated script schedules the light-state redraw after one second; the actual visible response also depends on the ePaper `GC16` refresh time, so it is not instantaneous.

The coordinates, transform and physical touch response still need to be checked on an actual E1003. The configuration has compiled, but the touchscreen behavior has not been verified on hardware.

## Connect Home Assistant actions

After the ESPHome device is added to Home Assistant, open its ESPHome integration settings and enable **Allow the device to perform Home Assistant actions**. The touchscreen handler uses the current `homeassistant.action` syntax to call `light.toggle`. Use this current action form rather than older `homeassistant.service` examples. The `api:` section enables Native API encryption.

## Avoid unnecessary ePaper redraws

The configuration combines:

- A 0.5 °C temperature delta filter.
- A 2-percentage-point humidity delta filter.
- A shared `refresh_display` script with a five-second delay and `mode: restart` for sensor and occupancy changes.
- A separate `refresh_light_display` script with a one-second delay for the light text sensor.
- An hourly fallback redraw to refresh the panel even when Home Assistant values do not change and to provide periodic cleanup against ghosting. `full_update_every: 30` still controls when the driver performs a full refresh.

When several sensor changes arrive close together, restarting the five-second script delay coalesces them into a later redraw instead of refreshing the panel for every event. The light state is imported as a text sensor and handled explicitly as `on`, `off` or unknown/unavailable. Occupancy displays `--` until its first state arrives, avoiding a false `CLEAR` during startup.

## Download the complete YAML

[Download the complete reTerminal E1003 Home Assistant dashboard YAML](/assets/downloads/reterminal-e1003-home-assistant-dashboard.yaml)

The download is a focused dashboard configuration: ESP32-S3 and PSRAM setup, SPI display, GT911 touchscreen, Home Assistant entity imports, touch action, local SHT4x sensor entities, redraw scripts and the display layout. Unused Seeed peripherals from the broader board example—battery monitoring, physical buttons, SD-card detection, RTC, microphone, buzzer and onboard LED—have been removed. Change the example entity IDs and provide your own secrets before compiling. The file is a single complete configuration, not a set of fragments to combine.

The successful build generated `firmware.ota.bin`. A successful compile checks the configuration and builds the firmware; it does not prove runtime behavior on a specific device.

## Known limitations and migration notes

The compile completed successfully. The remaining points are hardware-specific limitations and OTA migration guidance, not compile failures:

- **GPIO19 and GPIO20:** required here for the GT911 I²C connection, but these pins are also associated with the ESP32-S3 USB-Serial-JTAG interface. This overlap can interfere with USB serial/JTAG logging or debugging while the touchscreen bus is active. After the device joins Wi-Fi, prefer ESPHome's wireless logs for routine debugging; keep in mind that initial USB flashing and recovery may still depend on the board's USB behavior.

### OTA encryption and older ESPHome versions

This YAML uses the `encryption:` option under the ESPHome OTA platform, which was introduced in ESPHome 2026.9.0. Use **ESPHome 2026.9.0 or later** for the complete configuration. The E1003 display driver has a lower 2026.7.0 minimum; that earlier driver requirement does not cover the encrypted OTA option used here.

If you intentionally need to run ESPHome 2026.7.x or 2026.8.x, replace the OTA `encryption:` line with `password: !secret reterminal_e1003_ota_password` and add a strong, unique `reterminal_e1003_ota_password` entry to `secrets.yaml`. Password-based OTA authenticates the uploader but does **not** encrypt the firmware image in transit. Prefer upgrading to 2026.9.0 or later and using the encrypted configuration in this guide.

For an existing device already running password-protected OTA firmware, do not simply replace the password with `encryption:` and attempt an OTA upload in one step. Follow ESPHome's [staged migration instructions](https://esphome.io/components/ota/esphome/) so the device first runs firmware that offers encryption before encryption is made mandatory.

The build report showed approximately 33.3% of the reported RAM region and 58.6% of the application flash partition used. These are compile-time size figures, not measurements of runtime memory headroom or power consumption.

## Power expectations: this is not a battery profile

This configuration keeps Wi-Fi and the ESPHome Native API available so Home Assistant can deliver entity updates and receive touch-triggered actions. Wi-Fi power saving is disabled with `power_save_mode: none` to favor responsiveness for touchscreen-triggered actions over minimum radio power consumption. It is an always-connected dashboard configuration, intended for external power, not a battery-optimized profile.

Do not apply Seeed's headline battery-life estimate to this setup. Manufacturer runtime estimates depend on a much less active usage pattern and refresh schedule. A battery-powered version would need a separate design for wake intervals, synchronization, touch behavior and update frequency, with corresponding changes to responsiveness.

## Troubleshooting

**The display stays blank or does not update**

- Check that the complete YAML is running on ESPHome 2026.9.0 or later for encrypted OTA; the E1003 display driver itself has a lower 2026.7.0 minimum.
- Recheck the SPI pins and `model: seeed-reterminal-e1003` setting.
- Check the ESPHome logs for display initialization errors.
- Remember that `update_interval: never` disables periodic redraws; an update must be triggered at startup or by the refresh script.

**Touch presses do not toggle the light**

- Check that GT911 initializes and that touch events appear in the logs.
- Verify the `mirror_x` transform and button X/Y boundaries against the physical screen orientation.
- Enable permission for the ESPHome device to perform Home Assistant actions.
- Confirm that `light.living_room` exists and is available.

**Temperature or humidity displays `--`**

- Confirm the Home Assistant entity IDs exist and have numeric states.
- Check that the device is connected to Home Assistant through the Native API.
- The YAML also exposes the E1003's onboard SHT4x temperature and humidity readings as local ESPHome entities. They are separate from the `living_room_temperature` and `living_room_humidity` imports; the dashboard draws the Home Assistant-imported values, not the local `temp_sensor` and `hum_sensor` readings.

**Occupancy stays at `--`**

- This is expected until the first state is received.
- Confirm that `binary_sensor.living_room_motion` exists and reports `on` or `off`.

## Further reading

- [Seeed Studio reTerminal E1003 product page](/products/seeed-reterminal-e1003/)
- [Seeed reTerminal E Series comparison](/seeed-reterminal-e-series-comparison/)
- [Seeed Studio E Series ESPHome display cookbook](https://wiki.seeedstudio.com/reterminal_e10xx_with_esphome/)
- [Seeed Studio advanced ESPHome cookbook: touch and peripherals](https://wiki.seeedstudio.com/reterminal_e10xx_with_esphome_advanced/)
- [ESP32 touchscreen displays guide](/esp32-touchscreen-displays-guide/)
- [ESPHome IT8951 display component](https://next.esphome.io/components/display/it8951/)
- [ESPHome GT911 touchscreen component](https://esphome.io/components/touchscreen/gt911/)
- [ESPHome Home Assistant sensor integration](https://esphome.io/components/sensor/homeassistant/)
- [ESPHome Native API](https://esphome.io/components/api/)

