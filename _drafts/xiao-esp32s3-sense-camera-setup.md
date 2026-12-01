---
title: "XIAO ESP32S3 Sense Camera Setup: Arduino, Live Streaming & Troubleshooting"
seo_title: "XIAO ESP32S3 Sense Camera Setup: Arduino & Streaming"
seo_description: "Set up the XIAO ESP32S3 Sense camera with Arduino IDE, enable PSRAM, run CameraWebServer, stream over Wi-Fi and fix common camera errors."
layout: single
lang: en
permalink: /xiao-esp32s3-sense-camera-setup/
page_id: article-xiao-esp32s3-sense-camera-setup
excerpt: "A practical guide to setting up the Seeed Studio XIAO ESP32S3 Sense camera with Arduino IDE, testing image capture, viewing a live Wi-Fi stream and troubleshooting common problems."
show_date: false
read_time: false
toc: true
toc_sticky: true
toc_label: "Contents"
categories:
  - ESP32
  - ESP32-S3
  - Tutorials
tags:
  - XIAO ESP32S3 Sense
  - Seeed Studio
  - ESP32 Camera
  - CameraWebServer
  - OV5640
  - OV3660
  - Arduino IDE
  - PSRAM
  - Wi-Fi Streaming
related: true
related_posts:
  - /products/seeed-xiao-esp32s3-sense/
  - /products/seeed-xiao-esp32s3/
share: true
---

The **Seeed Studio XIAO ESP32S3 Sense** combines a small ESP32-S3 board with a camera, digital microphone and microSD expansion board. Getting the camera running is straightforward once the correct board, camera model and PSRAM settings are selected. Most first-time problems come from one of those three details.

This guide walks through the setup with the **Arduino IDE**, checks the camera, and uses the ESP32 **CameraWebServer** example to view a live stream from a browser on the same Wi-Fi network.

If you are still checking which version to buy, see the [XIAO ESP32S3 Sense specifications and pinout guide](/products/seeed-xiao-esp32s3-sense/). This tutorial focuses on getting the camera working rather than repeating the board's full specifications.

## Before you start

You will need:

- Seeed Studio XIAO ESP32S3 Sense.
- The Sense expansion board and compatible camera module.
- A USB-C data cable (some USB-C cables provide power only).
- A computer with Arduino IDE installed.
- A 2.4 GHz Wi-Fi network for the live-streaming test.

### Check which camera module you have

The camera supplied with the XIAO ESP32S3 Sense can vary by production batch. Current boards may include an **OV3660** or **OV5640** sensor. The older OV2640 has been discontinued by Seeed for this product line.

The standard camera examples are designed to work with the supported Sense camera modules, but do not assume every listing or older tutorial shows the same sensor. Check the module label or the seller's current product description if you need to identify it before starting.

One more detail matters if you are comparing modules: the OV5640 supplied with the Sense kit is a **fixed-focus** camera. It is not the same as the separate longer OV5640 module with autofocus that Seeed sells for some applications.

## 1. Assemble the camera board

1. Disconnect the XIAO from USB.
2. Fit the XIAO ESP32S3 onto the Sense expansion board, aligning the connectors carefully.
3. Check that the camera ribbon cable is fully seated and correctly oriented in its connector. Do not force the latch or pull the ribbon at an angle.
4. Attach the small Wi-Fi antenna to the board's antenna connector if your version includes the external antenna. Hold the connector itself in line; avoid pulling on the thin coaxial cable.
5. Connect the board to your computer with a USB-C data cable.

The camera uses a large number of ESP32-S3 GPIOs internally. Avoid connecting extra hardware to the camera pins while following this guide.

## 2. Install and configure Arduino IDE

Install a recent Arduino IDE 2.x release, then install the **esp32 by Espressif Systems** board package through Boards Manager.

1. Open **Tools → Board → Boards Manager**.
2. Search for **esp32**.
3. Install or update **esp32 by Espressif Systems**.
4. Connect the XIAO and select the serial port that appears under **Tools → Port**.
5. Select the **XIAO_ESP32S3** board profile if it is available in your installed ESP32 board package.

Board-package versions can change the names and locations of menu options. If the exact board profile is not listed, check Seeed's current XIAO ESP32S3 getting-started instructions rather than selecting a random ESP32-S3 board.

### Enable PSRAM

The Sense board includes 8 MB of PSRAM, which is important for camera frame buffers and larger image resolutions.

In the Arduino IDE, open the board options under **Tools** and enable the PSRAM mode supported by the selected XIAO profile. On ESP32-S3 configurations this is normally shown as **OPI PSRAM**.

For the current Espressif Arduino-ESP32 3.x CameraWebServer example, select **OPI PSRAM** for the XIAO ESP32S3. Also select a partition scheme that provides at least **3 MB of application space**; the example's current board configuration explicitly requires this. Menu labels and available partition schemes can vary with the installed board-package version.

You can verify that PSRAM is detected before debugging the camera. Upload this short diagnostic sketch with the XIAO ESP32S3 board selected:

```cpp
void setup() {
  Serial.begin(115200);
  delay(1000);

  Serial.printf("Flash: %u bytes\\n", ESP.getFlashChipSize());
  Serial.printf("PSRAM found: %s\\n", psramFound() ? "yes" : "no");
  Serial.printf("PSRAM size: %u bytes\\n", ESP.getPsramSize());
}

void loop() {}
```

Open Serial Monitor at **115200 baud**. The XIAO ESP32S3 Sense has 8 MB of PSRAM; if the sketch reports that PSRAM was not found, revisit the board profile and PSRAM setting before moving on.

Also select the correct serial port and a suitable upload speed. If uploading fails, try a lower upload speed and put the XIAO into download mode using its BOOT and RESET controls as described in Seeed's getting-started guide.

## 3. Run the CameraWebServer example

The fastest way to test the camera is the example maintained for the ESP32 camera driver.

1. In Arduino IDE, open **File → Examples → ESP32 → Camera → CameraWebServer**.
2. Keep the example's tabs together in the IDE; the sketch depends on its companion configuration and server files.
3. Open **board_config.h** and find the camera-model list.
4. Comment out any other active camera model and enable only this definition:

```cpp
#define CAMERA_MODEL_XIAO_ESP32S3 // Has PSRAM
```

5. Confirm that the file includes `camera_pins.h` near the bottom. That file supplies the GPIO mapping for the selected camera model; do not copy a pin map from a different ESP32 camera board.
6. In **CameraWebServer.ino**, enter your own Wi-Fi network name and password:

```cpp
const char* ssid = "YOUR_WIFI_NAME";
const char* password = "YOUR_WIFI_PASSWORD";
```

7. Select **XIAO_ESP32S3** under the ESP32 board list, choose the correct port, and click **Upload**.

**Version note:** the current Espressif Arduino-ESP32 3.x example uses `board_config.h` and `camera_pins.h`. Older ESP32 core releases and older Seeed example packages may organise the camera selection differently. If your installed example does not have `board_config.h`, follow the README and file structure supplied with that exact example version rather than creating a new configuration file or pasting the macro into an unrelated tab.

For security, use your own Wi-Fi credentials and do not publish them in screenshots, source code or a public repository.

## 4. Open the live camera stream

After uploading:

1. Open **Tools → Serial Monitor**.
2. Set the baud rate to the value used by the sketch (the standard CameraWebServer example commonly uses **115200**).
3. Press RESET on the XIAO if the sketch does not start automatically.
4. Wait for the board to connect to Wi-Fi.
5. Copy the IP address printed in the Serial Monitor.
6. Open that IP address in a browser on a phone or computer connected to the **same local network**.
7. Use the page's **Start Stream** control to view the live camera feed.

The IP address is assigned by your router, so it will not necessarily match the address shown in another tutorial. If the page does not load, first check that the computer or phone is on the same network and that the serial output says the Wi-Fi connection succeeded.

The CameraWebServer page is intended for local testing. Do not expose it directly to the public internet or forward its port on your router. For a real deployment, add an appropriate authentication and network-security design. The standard example is a development/demo server, not a hardened internet-facing camera service.

## 5. Take a still photograph

The CameraWebServer interface may provide a capture control depending on the example version. You can use it to check image quality before building a larger application.

For repeatable image capture or saving photos to a microSD card, use Seeed's camera and SD-card examples as a starting point. The microSD slot is on the Sense expansion board; check the current pin-sharing documentation before adding other peripherals.

Start with a modest frame size and confirm that the image is stable. Increase resolution only after the basic capture works reliably.

## 6. Camera pin mapping

The camera interface is connected internally to the following XIAO ESP32S3 GPIOs. These are not free pins while the camera is in use.

| Camera signal | ESP32-S3 GPIO |
|---|---:|
| XMCLK | GPIO10 |
| DVP_Y8 | GPIO11 |
| DVP_Y7 | GPIO12 |
| PCLK | GPIO13 |
| DVP_Y6 | GPIO14 |
| DVP_Y2 | GPIO15 |
| DVP_Y5 | GPIO16 |
| DVP_Y3 | GPIO17 |
| DVP_Y4 | GPIO18 |
| VSYNC | GPIO38 |
| CAM_SCL | GPIO39 |
| CAM_SDA | GPIO40 |
| HREF | GPIO47 |
| DVP_Y9 | GPIO48 |

This mapping is useful when checking a camera configuration or diagnosing a custom sketch. For normal use, prefer the board definition supplied with the official example rather than manually redefining the pins.

## 7. Troubleshooting

### The camera is not detected

- Disconnect USB before reseating the camera ribbon cable.
- Check that the ribbon is fully inserted and the connector latch is closed.
- Confirm that the XIAO is seated correctly on the Sense expansion board.
- Make sure the sketch selects `CAMERA_MODEL_XIAO_ESP32S3` (or the equivalent setting in the version you are using).
- Check the serial output for sensor-detection or camera-initialization errors.

If the sensor is still not detected, test with the matching official Seeed camera example before changing individual GPIO definitions.

### PSRAM allocation or frame-buffer errors

- Confirm that PSRAM is enabled in the board menu.
- Check that the selected board profile is the XIAO ESP32S3.
- Start with a lower frame size.
- Avoid allocating multiple large frame buffers until the basic example works.
- Close other applications using the serial port and reset the board after changing configuration.

A camera can fail to initialise even when the sketch compiles if the PSRAM setting or camera configuration is wrong.

### The board uploads but no IP address appears

- Confirm the SSID and password are correct, including capital letters.
- Use a 2.4 GHz Wi-Fi network; the ESP32-S3 does not connect to 5 GHz Wi-Fi.
- Check that the router allows the board to join the network.
- Open Serial Monitor at the sketch's configured baud rate and reset the board.
- Try the board closer to the access point and make sure the antenna connection is secure.

### The web page opens but the stream does not start

- Reload the page and press **Start Stream** again.
- Try a current version of Chrome or Edge.
- Reduce the frame size and JPEG quality.
- Make sure another client is not already using the camera stream.
- Reset the board and check the serial log for camera or memory errors.

### The stream becomes unstable or the board gets hot

Continuous camera capture and Wi-Fi streaming are demanding workloads. Start with a lower resolution, avoid unnecessary frame buffers and provide airflow around the board.

The OV5640 can become noticeably warm during extended streaming. If the application needs to run continuously, test it for the full expected operating period in its final enclosure and environment. Do not assume that a short bench test proves long-term thermal reliability.

### What does `MFN: Partition Not found` mean?

This message can appear in some versions of the camera example and is not necessarily a fatal camera error. Check what happens next in the serial log. If the camera initialises and the web server starts, the message may be unrelated to the streaming failure. If startup stops, investigate the complete log and the partition settings for the selected board profile.

## 8. OV3660 vs OV5640: does the setup change?

For the standard XIAO ESP32S3 Sense camera workflow, the supported OV3660 and OV5640 modules use the same general CameraWebServer setup. The exact image characteristics differ, but you should not need to choose a different XIAO board profile just because the sensor is OV3660 rather than OV5640.

Remember these points:

- **OV3660:** supplied with some production batches.
- **OV5640:** supplied with newer batches; the included Sense version is fixed-focus.
- **OV2640:** an older sensor shown in many legacy tutorials; Seeed has discontinued it for this product line.
- **Autofocus:** do not assume the standard OV5640 supplied with the Sense kit has autofocus. Check the exact module variant.

If you are following an older guide that explicitly names OV2640, verify that its wiring and camera configuration match your actual hardware.

## 9. Next steps

Once the live stream works, you can build on the same camera setup:

- Capture JPEG images and save them to microSD.
- Create a simple local camera dashboard.
- Send snapshots to another device on your network.
- Combine image capture with sensors or a motion trigger.
- Explore ESPHome if your goal is integration with Home Assistant rather than an Arduino application.

For the board's full specifications, shared GPIOs and buying information, continue to the [Seeed Studio XIAO ESP32S3 Sense product guide](/products/seeed-xiao-esp32s3-sense/).

## Frequently asked questions

### Does the XIAO ESP32S3 Sense need PSRAM enabled for the camera?

Yes. Enable the PSRAM mode supported by the XIAO ESP32S3 board profile. The camera uses memory for image buffers, and incorrect PSRAM settings can cause initialisation or frame-buffer allocation failures.

### Can I view the camera from my phone?

Yes. Connect the XIAO and your phone to the same local Wi-Fi network, then open the IP address printed in the Serial Monitor. The CameraWebServer page provides the stream controls.

### Does the XIAO ESP32S3 Sense support 5 GHz Wi-Fi?

No. The ESP32-S3 uses 2.4 GHz Wi-Fi. Connect it to a 2.4 GHz network or a router that provides a compatible 2.4 GHz band.

### Is the included OV5640 camera autofocus?

The standard OV5640 module supplied with the XIAO ESP32S3 Sense is fixed-focus. A separate longer OV5640 module sold by Seeed may offer autofocus; check the exact product variant.

### Can I use the camera and microSD card at the same time?

The Sense expansion board is designed to provide both, and Seeed publishes examples for camera and SD-card use. However, the peripherals share board resources and GPIOs. Start from the official example for your intended combination and check the current pin-multiplexing documentation before wiring additional devices.

## Official documentation and source code

- [Seeed Studio: XIAO ESP32S3 Sense camera usage](https://wiki.seeedstudio.com/xiao_esp32s3_camera_usage/)
- [Seeed Studio: XIAO ESP32S3 getting started](https://wiki.seeedstudio.com/xiao_esp32s3_getting_started/)
- [Seeed Studio: XIAO ESP32S3 pin multiplexing](https://wiki.seeedstudio.com/xiao_esp32s3_pin_multiplexing/)
- [Seeed Studio camera example repository](https://github.com/limengdu/SeeedStudio-XIAO-ESP32S3-Sense-camera)
- [Espressif: esp32-camera driver](https://github.com/espressif/esp32-camera)

*This guide is based on the manufacturer's documentation and example code. The exact Arduino menu labels and example file structure may vary by ESP32 board-package version. Hardware behaviour should be verified with the specific board and camera module before deployment.*
