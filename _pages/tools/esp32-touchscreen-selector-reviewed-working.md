---
title: "ESP32 Board & Display Selector: Touchscreen Boards and Modules"
layout: single
classes: wide
sidebar:
  nav: "embedded"
internal_links: false
permalink: /tools/esp32-touchscreen-selector/
redirect_from:
  - /esp32-touchscreen-selector
canonical_url: https://embeddednerd.com/tools/esp32-touchscreen-selector/
excerpt: "Compare 28 display hardware entries, including ESP32 boards, ePaper terminals and standalone display modules. Filter by screen size, resolution, touch, PSRAM, LVGL and interface."
show_date: false
read_time: false
last_modified_at: false
toc: false
toc_sticky: true
toc_label: "Contents"
related: true
share: true
header:
  teaser: /assets/images/esp32-touchscreen-selector.webp
  image: /assets/images/esp32-touchscreen-selector.webp
  og_image: /assets/images/esp32-touchscreen-selector.webp
  overlay_image: /assets/images/header3.webp
  overlay_filter: 0.25
categories:
  - Tools
  - ESP32
  - Displays
tags:
  - ESP32
  - ESP32-S3
  - ESP32 Display
  - ESP32 Touchscreen
  - Hardware Selector
  - Compatibility Checker
  - LVGL
  - PSRAM
  - SPI
  - RGB
  - I2C
  - Electronics
---
<section class="selector-seo-intro" aria-labelledby="selector-seo-title">
<h2 id="selector-seo-title">Compare ESP32 Display Boards and Touchscreens</h2>
<p>Looking for an <strong>ESP32 display</strong> or an <strong>ESP32 touchscreen</strong> for your next project? This selector compares ESP32 development boards and standalone display modules, including both touchscreen and non-touch options, by screen size, resolution, display technology, ESP32 family and hardware requirements.</p>
<p>Compare compact SPI TFT modules, <a href="/tools/esp32-touchscreen-selector/esp32-s3-lvgl/">ESP32-S3 touchscreen boards for LVGL projects</a>, AMOLED displays and larger RGB or MIPI-DSI panels. Check the display and touch interfaces separately, then narrow the options by PSRAM, Flash, available GPIO, LVGL support, USB, battery and other onboard features.</p>
<p>Start with the interactive filters below, or explore popular hardware: <a href="/products/guition-esp32-s3-4848s040/">Guition ESP32-S3 4-inch touchscreen</a>, <a href="/products/sunton-esp32-8048s043c/">Sunton 4.3-inch ESP32-S3 display</a>, <a href="/products/waveshare-esp32-s3-touch-lcd-4-3/">Waveshare 4.3-inch ESP32 touchscreen</a> and <a href="/products/esp32-2432s028-2-8-cyd/">ESP32-2432S028 CYD</a>. For help choosing a screen, read the <a href="/esp32-touchscreen-displays-guide/">ESP32 touchscreen displays guide</a>.</p>
</section>

<link rel="stylesheet" href="/assets/tools/esp32-touchscreen-selector/selector.css?v=20261227a">

<div class="selector-app-shell">
<p class="site-label">Embedded Nerd · Open Source Tool</p>
<header class="hero"><span class="eyebrow">ESP32 HARDWARE DISCOVERY</span><h2>ESP32 Board &amp; Display Selector</h2><p>Find compatible ESP32 display boards and display modules, including touchscreen options, for your project. Start with your project type or use technical requirements directly. <strong>Required</strong> filters exclude incompatible hardware; project intent and other preferences influence ranking.</p><p>Need help choosing a display first? Read our <a href="/esp32-touchscreen-displays-guide/">ESP32 touchscreen displays guide</a> for a practical comparison of screen sizes, touch technologies, SPI vs RGB, and ESP32-S3 options.</p></header>
<section class="tool" aria-labelledby="tool-title">
<h2 id="tool-title" class="sr-only">Hardware selector</h2>
<div class="mode-bar"><div class="mode-buttons"><button type="button" id="mode-requirements" class="mode-button active" data-mode="requirements">Choose &amp; filter</button><button type="button" id="browse-btn" class="mode-button" data-mode="browse">Browse all hardware</button></div><span class="catalog-status"><span id="catalog-count">28</span> hardware entries</span></div>

<section id="project-intent" class="project-intent" aria-labelledby="project-intent-title">
<div class="section-heading intent-heading"><div><span class="step">01</span><h2 id="project-intent-title">What are you building?</h2></div><p>Choose one use case to influence ranking. Change it later, clear it, or skip it and use the technical filters.</p></div>
<div id="use-case-grid" class="use-case-grid" role="group" aria-label="Project use cases"></div>
<div class="intent-actions"><button type="button" id="clear-use-case" class="text-button" hidden>Clear project choice</button></div>
</section>

<div id="platform-guidance" class="platform-guidance" hidden aria-live="polite"></div>
<div id="quick-start" class="quick-start"><div class="quick-start-heading"><div><span class="section-kicker">QUICK START</span><strong>Start with a common profile</strong></div><span>Use a starting point, then refine the hardware filters below.</span></div><div class="preset-grid" role="group" aria-label="Common hardware profiles">
<button type="button" class="preset-button" data-preset="s3-lvgl">ESP32-S3 + LVGL + PSRAM</button>
<button type="button" class="preset-button" data-preset="s3-touchscreen">ESP32-S3 Touchscreen</button>
<button type="button" class="preset-button" data-preset="amoled-touch-battery">AMOLED + Touch + Battery</button>
<button type="button" class="preset-button" data-preset="round-amoled">Round Touchscreen</button>
<button type="button" class="preset-button" data-preset="c6-display">ESP32-C6 Display</button>
<button type="button" class="preset-button" data-preset="large-800x480">ESP32 800×480 Display</button>
<button type="button" class="preset-button" data-preset="800x480-touch">800×480 Touchscreen</button>
<button type="button" class="preset-button" data-preset="4-3-touch">4.3″ Touch Display</button>
<button type="button" class="preset-button" data-preset="touch-spi">ESP32 Touchscreen + SPI</button>
<button type="button" class="preset-button" data-preset="lvgl-ready">LVGL-Ready Display</button>
<button type="button" class="preset-button" data-preset="native-usb">ESP32 Native USB</button>
</div></div>

<div class="browse-placeholder"><div id="browse-note" class="browse-panel" hidden><label for="hardware-search">Search all hardware</label><p>Search by product, manufacturer, MCU, display or tag.</p><input id="hardware-search" type="search" placeholder="e.g. ESP32-P4, ESP32-S3, Waveshare, touch"></div></div>

<form id="selector-form">
<section class="filter-section"><div class="section-heading"><div><span class="step">02</span><h2>Refine the hardware</h2></div><p>Start with the five essentials below. Selections become <strong>Required</strong> automatically; uncheck <strong>Required</strong> when you want a preference instead.</p></div>
<div class="filter-grid">
<div class="filter-card"><label for="family">ESP32 family</label><select id="family" name="family"><option value="">Any family</option><option>ESP32</option><option>ESP32-S2</option><option>ESP32-S3</option><option>ESP32-S31</option><option>ESP32-P4</option><option>ESP32-C3</option><option>ESP32-C5</option><option>ESP32-C6</option></select><label class="required-toggle"><input id="family-required" type="checkbox"> Required</label></div>
<div class="filter-card"><label for="size_min">Display size</label><select id="size_min" name="size_min"><option value="">Any size</option><option value="2">≥ 2″</option><option value="3">≥ 3″</option><option value="4">≥ 4″</option><option value="5">≥ 5″</option></select><label class="required-toggle"><input id="size_min-required" type="checkbox"> Required</label></div>
<div class="filter-card"><label for="psram_min">PSRAM</label><select id="psram_min" name="psram_min"><option value="">Any</option><option value="2">≥ 2 MB</option><option value="4">≥ 4 MB</option><option value="8">≥ 8 MB</option><option value="16">≥ 16 MB</option><option value="32">≥ 32 MB</option></select><span id="psram-note" class="field-note" hidden></span><label class="required-toggle"><input id="psram_min-required" type="checkbox"> Required</label></div>
<div class="filter-card"><label for="touch">Touch</label><select id="touch" name="touch"><option value="">Any</option><option value="yes">Touch required</option><option value="no">No touch</option></select><label class="required-toggle"><input id="touch-required" type="checkbox"> Required</label></div>
<div class="filter-card"><label for="lvgl_support">LVGL</label><select id="lvgl_support" name="lvgl_support"><option value="">Any</option><option value="yes">Supported</option><option value="no">Not supported</option></select><label class="required-toggle"><input id="lvgl_support-required" type="checkbox"> Required</label></div>
<div class="filter-card"><label for="category">Hardware type</label><select id="category" name="category"><option value="">Any hardware</option><option value="display_module">Display module</option><option value="board_with_display">Board with display</option><option value="development_board">Development board</option></select><label class="required-toggle"><input id="category-required" type="checkbox"> Required</label></div>
<div class="filter-card"><label for="display_present">Display</label><select id="display_present" name="display_present"><option value="">Any</option><option value="yes">Display required</option><option value="no">No display</option></select><label class="required-toggle"><input id="display_present-required" type="checkbox"> Required</label></div>
</div></section>

<section class="filter-section"><div class="section-heading"><div><span class="step">03</span><h2>Display</h2></div><p>Only properties that materially affect selection are exposed.</p></div>
<div class="filter-grid">
<div class="filter-card"><label for="display_technology">Technology</label><select id="display_technology" name="display_technology"><option value="">Any</option><option>OLED</option><option>LCD</option><option>TFT</option><option>AMOLED</option><option>e-paper</option><option>other</option></select><label class="required-toggle"><input id="display_technology-required" type="checkbox"> Required</label></div>
<div class="filter-card"><label for="display_shape">Shape</label><select id="display_shape" name="display_shape"><option value="">Any</option><option>rectangular</option><option>square</option><option>round</option><option>other</option></select><label class="required-toggle"><input id="display_shape-required" type="checkbox"> Required</label></div>
<div class="filter-card"><label for="resolution">Resolution</label><select id="resolution" name="resolution"><option value="">Any</option><option value="240x320">240×320</option><option value="320x240">320×240</option><option value="368x448">368×448</option><option value="480x320">480×320</option><option value="800x480">800×480</option><option value="1024x600">1024×600</option></select><label class="required-toggle"><input id="resolution-required" type="checkbox"> Required</label></div>
<div class="filter-card"><label for="display_interface">Display interface</label><select id="display_interface" name="display_interface"><option value="">Any</option><option>SPI</option><option>RGB</option><option>8080</option><option>QSPI</option><option>I2C</option><option>MIPI-DSI</option><option>other</option></select><label class="required-toggle"><input id="display_interface-required" type="checkbox"> Required</label></div>
</div></section>

<section class="filter-section"><div class="section-heading"><div><span class="step">04</span><h2>Touch &amp; buses</h2></div><p>Match touch technology and bus requirements when they matter.</p></div>
<div class="filter-grid">
<div class="filter-card"><label for="touch_type">Touch type</label><select id="touch_type" name="touch_type"><option value="">Any</option><option>capacitive</option><option>resistive</option></select><label class="required-toggle"><input id="touch_type-required" type="checkbox"> Required</label></div>
<div class="filter-card"><label for="touch_interface">Touch interface</label><select id="touch_interface" name="touch_interface"><option value="">Any</option><option>I2C</option><option>SPI</option><option>other</option></select><label class="required-toggle"><input id="touch_interface-required" type="checkbox"> Required</label></div>
</div></section>

<section class="filter-section"><div class="section-heading"><div><span class="step">05</span><h2>Connectivity &amp; hardware</h2></div><p>Use these when memory, storage, power or GPIO constraints matter.</p></div>
<div class="filter-grid">
<div class="filter-card"><label for="native_usb">USB</label><select id="native_usb" name="native_usb"><option value="">Any</option><option value="yes">Native USB</option><option value="no">No native USB</option></select><label class="required-toggle"><input id="native_usb-required" type="checkbox"> Required</label><small>UART bridges never satisfy a Native USB requirement.</small></div>
<div class="filter-card"><label for="microsd">microSD</label><select id="microsd" name="microsd"><option value="">Any</option><option value="yes">Present</option><option value="no">Not present</option></select><label class="required-toggle"><input id="microsd-required" type="checkbox"> Required</label></div>
<div class="filter-card"><label for="battery_charging">Battery charging</label><select id="battery_charging" name="battery_charging"><option value="">Any</option><option value="yes">Present</option><option value="no">Not present</option></select><label class="required-toggle"><input id="battery_charging-required" type="checkbox"> Required</label></div>
<div class="filter-card"><label for="flash_min">Minimum Flash (MB)</label><select id="flash_min" name="flash_min"><option value="">Any</option><option value="4">4 MB</option><option value="8">8 MB</option><option value="16">16 MB</option><option value="32">32 MB</option></select><label class="required-toggle"><input id="flash_min-required" type="checkbox"> Required</label></div>
<div class="filter-card"><label for="free_gpio_min">Minimum free GPIO</label><select id="free_gpio_min" name="free_gpio_min"><option value="">Any</option><option value="5">5+</option><option value="10">10+</option><option value="15">15+</option><option value="20">20+</option><option value="25">25+</option></select><label class="required-toggle"><input id="free_gpio_min-required" type="checkbox"> Required</label></div>
</div></section>

<section class="filter-section"><div class="section-heading"><div><span class="step">06</span><h2>Project features</h2></div><p>Use these when your project depends on software or onboard hardware capabilities.</p></div>
<div class="filter-grid">
<div class="filter-card"><label for="lvgl_level">LVGL support level</label><select id="lvgl_level" name="lvgl_level"><option value="">Any</option><option value="ready">LVGL-ready</option><option value="compatible">LVGL-compatible</option><option value="community">Community-supported</option></select><label class="required-toggle"><input id="lvgl_level-required" type="checkbox"> Required</label></div>
<div class="filter-card"><label for="battery">Battery</label><select id="battery" name="battery"><option value="">Any</option><option value="yes">Onboard battery support</option><option value="no">No onboard battery support</option></select><label class="required-toggle"><input id="battery-required" type="checkbox"> Required</label></div>
<div class="filter-card"><label for="imu">IMU</label><select id="imu" name="imu"><option value="">Any</option><option value="yes">Onboard IMU</option><option value="no">No onboard IMU</option></select><label class="required-toggle"><input id="imu-required" type="checkbox"> Required</label></div>
<div class="filter-card"><label for="rtc">RTC</label><select id="rtc" name="rtc"><option value="">Any</option><option value="yes">Onboard RTC</option><option value="no">No onboard RTC</option></select><label class="required-toggle"><input id="rtc-required" type="checkbox"> Required</label></div>
<div class="filter-card"><label for="audio">Audio</label><select id="audio" name="audio"><option value="">Any</option><option value="yes">Onboard audio</option><option value="no">No onboard audio</option></select><label class="required-toggle"><input id="audio-required" type="checkbox"> Required</label></div>
</div></section>

<section class="filter-section"><div class="section-heading"><div><span class="step">07</span><h2>Certification</h2></div><p>Use certification filters when regulatory status is a project requirement.</p></div>
<div class="filter-grid">
<div class="filter-card"><label for="ce">CE</label><select id="ce" name="ce"><option value="">Any</option><option value="yes">CE</option><option value="no">No CE</option></select><label class="required-toggle"><input id="ce-required" type="checkbox"> Required</label></div>
<div class="filter-card"><label for="fcc">FCC</label><select id="fcc" name="fcc"><option value="">Any</option><option value="yes">FCC</option><option value="no">No FCC</option></select><label class="required-toggle"><input id="fcc-required" type="checkbox"> Required</label></div>
</div></section>

<div id="active-filter-summary" class="active-filter-summary" hidden></div>
<div id="live-result-bar" class="live-result-bar selector-live-bar" aria-live="polite"><strong>Results</strong><span id="live-count">14 hardware entries are available: 12 display boards and 2 display modules. Choose a project or set technical filters to see recommendations.</span></div>
<div class="form-actions"><button type="submit" class="btn-primary">Find recommended hardware</button><button type="button" id="reset-btn" class="btn-secondary">Clear All Filters</button><button type="button" id="share-btn" class="btn-secondary">Share setup</button></div>
</form>
<div id="catalog-error" class="error-panel" hidden></div><div id="catalog-warning" class="warning-panel" hidden></div>
</section>
<section id="results" class="results" hidden aria-live="polite">
<div class="results-heading"><div><span class="eyebrow">RECOMMENDATIONS</span><h2><span id="result-count">0</span> recommended hardware options</h2><p id="result-summary"></p><div id="result-notice" class="result-notice" role="status" hidden></div><p class="result-meta"><span id="result-total">0</span> valid catalog entries · <span id="result-excluded">0</span> excluded</p></div></div>
<div id="empty-state" class="empty-state" hidden><h3>No hardware meets all mandatory requirements.</h3><p id="empty-state-text"></p><p>Try changing one or more technical filters from <strong>Required</strong> to a preference.</p></div>
<div id="exclusion-panel" class="exclusion-panel"><h3>Why other products were excluded</h3><p>Mandatory technical filters are evaluated before project-fit scoring.</p><ul id="exclusion-list"></ul></div>
<div id="product-grid" class="product-grid"></div></section>
</div>

<script src="/assets/tools/esp32-touchscreen-selector/compatibility-engine.js?v=20261024b" defer></script>
<script src="/assets/tools/esp32-touchscreen-selector/project-recommendations.js?v=20261012" defer></script>
<script src="/assets/tools/esp32-touchscreen-selector/selector.js?v=20261227a" defer></script>

## Popular ESP32 boards and display modules compared

The selector helps narrow the catalog, but sometimes it is easier to start by comparing a few well-known products. These examples cover different screen sizes, display technologies and project needs. They are not interchangeable: check the exact board revision and seller variant before ordering.

| Board | Display | Touch | A good fit for |
|---|---|---|---|
| [ESP32-2432S028 CYD](/products/esp32-2432s028-2-8-cyd/) | 2.8-inch TFT · 240×320 native (320×240 landscape) · SPI | Resistive (XPT2046) | Low-cost, compact dashboards and control panels |
| [Guition ESP32-S3-4848S040](/products/guition-esp32-s3-4848s040/) | 4-inch IPS · 480×480 | Capacitive (GT911) | Square interfaces, LVGL projects and documented ESPHome/Home Assistant panels |
| [Sunton ESP32-8048S043C](/products/sunton-esp32-8048s043c/) | 4.3-inch IPS · 800×480 · RGB | Capacitive (GT911) | Wider dashboards and larger graphical interfaces |
| [Guition JC8048W550](/products/guition-jc8048w550/) | 5-inch IPS · 800×480 | No touch (N), resistive touch (R) or capacitive touch (C), depending on suffix | Larger HMI and control-panel layouts |
| [ESP-Mosaico](/products/esp-mosaico/) | 2.16-inch AMOLED · 480×480 · QSPI | Touchscreen (CST9220 series) | Compact interactive projects that also need sensors, audio and modular expansion |

**Important variant checks:** the CYD family has board revisions with different display controllers; the Sunton page covers the **8048S043C capacitive-touch** version; and the JC8048W550 suffix determines whether the board has no touch (N), resistive touch (R) or capacitive touch (C). The ESP-Mosaico uses the **ESP32-S31**, not the ESP32-S3. The Guition JC8048W550 and ESP-Mosaico are examples from the wider Embedded Nerd product catalogue; they are not currently included in the interactive selector’s 14 hardware entries. Read the linked product pages before choosing a board or copying a pin configuration.

For a Home Assistant wall panel, start with the [Guition 4848S040 guide](/guition-esp32-s3-4848s040-pinout-esphome/). The [JC8048W550 product page](/products/guition-jc8048w550/) also links to a community ESPHome configuration, but you should match its pins and touch setup to the exact suffix and board revision.

## Hardware currently covered by the selector

The interactive catalog currently covers 14 ESP32 hardware entries: 12 boards with integrated displays and 2 standalone display modules. The comparison table above also includes two wider-catalogue examples (Guition JC8048W550 and ESP-Mosaico) that are not yet available as selector results. The linked product pages provide detailed specifications, documentation and available purchasing options.

<div class="selector-catalog-links">
<ul>
<li><a href="/products/ili9341-xpt2046-2-8-touchscreen/"><strong>ILI9341 2.8″ SPI TFT + XPT2046 Touch</strong></a> — 2.8″ · 240×320 · SPI · resistive touch</li>
<li><a href="/products/waveshare-esp32-s3-touch-lcd-4-3/"><strong>Waveshare ESP32-S3-Touch-LCD-4.3</strong></a> — 4.3″ · 800×480 · RGB · capacitive touch</li>
<li><a href="/products/waveshare-esp32-s3-touch-lcd-7/"><strong>Waveshare ESP32-S3-Touch-LCD-7</strong></a> — 7″ · 800×480 · RGB · capacitive touch</li>
<li><a href="/products/waveshare-esp32-s3-touch-lcd-1-85b/"><strong>Waveshare ESP32-S3-Touch-LCD-1.85B</strong></a> — 1.85″ · 360×360 · QSPI · IMU · RTC</li>
<li><a href="/products/waveshare-esp32-c6-touch-amoled-1-8/"><strong>Waveshare ESP32-C6-Touch-AMOLED-1.8</strong></a> — 1.8″ · AMOLED · touch · ESP32-C6</li>
<li><a href="/products/waveshare-esp32-s3-touch-amoled-1-75/"><strong>Waveshare ESP32-S3-Touch-AMOLED-1.75</strong></a> — 1.75″ · AMOLED · touch · ESP32-S3</li>
<li><a href="/products/waveshare-esp32-s3-touch-amoled-2-41/"><strong>Waveshare ESP32-S3-Touch-AMOLED-2.41</strong></a> — 2.41″ · AMOLED · touch · ESP32-S3</li>
<li><a href="/products/sunton-esp32-8048s043c/"><strong>Sunton ESP32-8048S043C</strong></a> — 4.3″ · 800×480 · ESP32 touchscreen</li>
<li><a href="/products/guition-esp32-s3-4848s040/"><strong>Guition ESP32-S3-4848S040</strong></a> — 4″ · 480×480 · RGB · capacitive touch · ESP32-S3</li>
<li><a href="/products/esp32-2432s028-2-8-cyd/"><strong>ESP32-2432S028 2.8″ CYD</strong></a> — 2.8″ · 240×320 native (320×240 landscape) · touchscreen</li>
<li><a href="/products/waveshare-esp32-s3-touch-amoled-2-16/"><strong>Waveshare ESP32-S3-Touch-AMOLED-2.16</strong></a> — 2.16″ · AMOLED · touch · ESP32-S3</li>
<li><a href="/products/ssd1306-oled/"><strong>SSD1306 OLED Display</strong></a> — 0.96″ · 128×64 · monochrome OLED · I²C · no touch</li>
<li><a href="/products/waveshare-esp32-p4-wifi6-touch-lcd-3-4c/"><strong>Waveshare ESP32-P4-WIFI6-Touch-LCD-3.4C</strong></a> — 3.4″ · 800×800 · round IPS · MIPI-DSI · capacitive touch</li>
<li><a href="/products/waveshare-esp32-p4-wifi6-touch-lcd-7b/"><strong>Waveshare ESP32-P4-WIFI6-Touch-LCD-7B</strong></a> — 7″ · 1024×600 · MIPI-DSI · capacitive touch</li>
</ul>
</div>

## What can this ESP32 hardware selector help you find?

Use the selector to narrow down hardware for common ESP32 display and embedded GUI projects, including:

- **ESP32-S3 touchscreen projects** with demanding graphics or LVGL interfaces
- **ESP32 LVGL displays** where memory, PSRAM and display interface matter
- **ESP32 AMOLED displays** with capacitive touch and battery support
- **ESP32-C6 display projects** where the MCU family and peripheral requirements are important
- **800×480 ESP32 displays** for dashboards, HMIs and larger graphical interfaces
- **SPI, RGB and 8080 displays** where the display bus changes the hardware requirements
- **ESP32 boards with PSRAM, native USB, microSD or battery charging**

The selector treats **Required** filters as compatibility constraints and other selections as preferences. This makes it useful both for finding hardware that meets a strict specification and for comparing several plausible boards or display modules.

### Popular ESP32 display configurations

**ESP32-S3 + LVGL + PSRAM** — a common starting point for larger graphical interfaces. Check the exact display bus, framebuffer requirements and available GPIO before choosing a board.

**ESP32-S3 + AMOLED + touch + battery** — useful for compact handheld interfaces where display technology, touch controller and power hardware need to work together.

**ESP32-C6 + AMOLED + touch + battery** — a newer MCU/display combination where the exact board implementation and peripheral support should be verified rather than assumed from the MCU family alone.

**ESP32 + 800×480 display** — a larger display requirement that can change the choice of interface, memory and GPIO requirements significantly.

**ESP32-P4 + round touchscreen** — for circular dashboards, thermostat dials and other graphical interfaces, see our [ESP32-P4 round touchscreen projects with LVGL](https://embeddednerd.com/esp32-p4-round-touchscreen-display-projects/), which includes three UI examples and setup guidance for Waveshare's 3.4-inch and 4-inch boards.

## Which ESP32 displays are compatible?

An ESP32 display is compatible when the board, display interface, touch controller and memory work together. The selector checks these against 14 hardware entries, including 12 boards with integrated displays and 2 standalone modules. One module, the SSD1306 OLED, has no touch; it is included as a general ESP32 display option, not as a touchscreen.

## How to choose ESP32 hardware for a touchscreen project

Choosing an ESP32 touchscreen is not only about screen size. Compatibility can depend on the **ESP32 variant, display resolution, interface, touch controller, touch interface, PSRAM, GPIO availability and graphics requirements**.

### Start with the ESP32 family

Small SPI displays can work with several ESP32 variants. More demanding graphical interfaces often require closer attention to memory, peripherals and available GPIOs. The ESP32-S3 is commonly considered for larger graphical interfaces, but the exact board and display combination still needs verification.

### SPI, RGB and parallel interfaces

- **SPI** — relatively few pins and straightforward wiring for many small and medium displays.
- **RGB** — higher pixel-data throughput but substantially more GPIOs and stricter hardware requirements.
- **8080 / parallel** — can provide a different throughput/GPIO trade-off, but exact controller and peripheral support must be checked.

### Touch technology and buses

Capacitive touch is commonly paired with I²C controllers, while resistive controllers such as the XPT2046 commonly use SPI. These are common patterns rather than universal compatibility rules.

### PSRAM and GPIO

PSRAM becomes increasingly useful as framebuffer size and graphical complexity increase. GPIO availability also matters: a board can have many GPIOs on paper but fewer usable pins after display, touch, storage and other peripherals are reserved.

## ESP32 selector presets

These focused pages help you start with a common hardware requirement before opening the full selector:

- [ESP32-S3 LVGL Display Selector](/tools/esp32-touchscreen-selector/esp32-s3-lvgl/)
- [ESP32 AMOLED Touchscreen Battery Selector](/tools/esp32-touchscreen-selector/amoled-touch-battery/)
- [ESP32-C6 Display Selector](/tools/esp32-touchscreen-selector/esp32-c6-display/)
- [ESP32 800×480 Display Selector](/tools/esp32-touchscreen-selector/800x480/)
- [ESP32 4.3-inch Touchscreen Selector](/tools/esp32-touchscreen-selector/esp32-4-3-inch-touchscreen/)
- [ESP32 7-inch Touchscreen Selector](/tools/esp32-touchscreen-selector/esp32-7-inch-touchscreen/)
- [ESP32 Display with PSRAM Selector](/tools/esp32-touchscreen-selector/esp32-display-psram/)
- [ESP32 Touchscreen SPI Selector](/tools/esp32-touchscreen-selector/spi-touchscreen/)
- [ESP32 Touchscreen Boards Selector](/tools/esp32-touchscreen-selector/esp32-touchscreen/)

## Related Embedded Nerd resources

- [ESP32 Touchscreen Displays: Complete Guide to Choosing and Using a Touchscreen](/esp32-touchscreen-displays-guide/)
- [I²C Address Lookup Tool](/tools/i2c-address-lookup/)
- [I²C Pull-up Resistor Calculator](/tools/i2c-pullup-resistor-calculator/)

## Frequently asked questions

<details>
<summary>What is the best ESP32 display?</summary>
<p>It depends on the project. For small SPI interfaces, a 2.8″ module is often enough; for dashboards, an 800×480 RGB board such as the Sunton ESP32-8048S043C is a common choice. Use the filters above to compare your requirements.</p>
</details>

<details>
<summary>How do I choose an ESP32 display?</summary>
<p>Start with the required resolution, display interface, touch technology and ESP32 family. Then check memory, PSRAM, GPIO availability and the software or driver requirements of the project.</p>
</details>

<details>
<summary>Which ESP32 is suitable for LVGL?</summary>
<p>The right choice depends on the display and GUI complexity. ESP32-S3 boards are often used for demanding graphical interfaces, but the selector should be used with the actual display interface, resolution, memory and PSRAM requirements.</p>
</details>

<details>
<summary>What is the difference between SPI and RGB displays on ESP32?</summary>
<p>SPI generally uses fewer signal pins, while RGB uses substantially more GPIO and higher parallel data throughput. The interface affects board selection, wiring and available pins.</p>
</details>

<details>
<summary>Do I need PSRAM for an ESP32 display?</summary>
<p>Not always. Smaller displays and simpler interfaces may work without it, while larger framebuffers and more demanding LVGL interfaces can make PSRAM much more useful.</p>
</details>

<details>
<summary>Can an ESP32-C6 drive a touchscreen display?</summary>
<p>It can be used in display projects, but compatibility depends on the specific display bus, controller, touch controller, memory and board implementation. Verify the complete hardware combination rather than relying only on the MCU family.</p>
</details>

<details>
<summary>Which ESP32 board should I use for a touchscreen display?</summary>
<p>There is no single board that fits every display. The required interface, resolution, memory, touch controller and available GPIOs should be considered together.</p>
</details>

<details>
<summary>How much PSRAM do I need for an ESP32 touchscreen?</summary>
<p>It depends on resolution, color depth, buffering and GUI assets. As a reference, one full 800×480 RGB565 framebuffer uses about 768 kB; double buffering uses about 1.5 MB before accounting for fonts, images and other application memory. Check the display driver and framework requirements for your specific setup.</p>
</details>

<details>
<summary>Is native USB the same as a UART bridge?</summary>
<p>No. The selector treats native USB and UART bridge hardware as separate properties and a required Native USB filter is not satisfied by a UART bridge.</p>
</details>

<details>
<summary>What is the difference between capacitive and resistive touch?</summary>
<p>Capacitive touch detects changes in the electrical field and is common on modern phone-like interfaces. Resistive touch responds to pressure and can be useful with a stylus or gloved operation, but the feel and controller support differ. Check the actual controller and board variant: for example, the CYD page describes XPT2046 resistive touch, while the Guition 4848S040 uses capacitive GT911 touch.</p>
</details>

<details>
<summary>Which ESP32 display is suitable for Home Assistant?</summary>
<p>For a documented starting point on Embedded Nerd, see the <a href="/guition-esp32-s3-4848s040-pinout-esphome/">Guition ESP32-S3-4848S040 pinout and ESPHome guide</a>. The Guition JC8048W550 also has a community ESPHome configuration linked from its <a href="/products/guition-jc8048w550/">product page</a>. For other boards, verify that an ESPHome configuration exists for the exact display controller, touch controller and board revision before buying; a screen being ESP32-based does not by itself guarantee Home Assistant compatibility.</p>
</details>

<details>
<summary>Can the selector guarantee hardware compatibility?</summary>
<p>No. It is a filtering and ranking tool based on the catalog data. Exact manufacturer specifications, pinouts, voltage, memory and driver support should always be verified before purchase.</p>
</details>

<script type="application/ld+json">
{
  "@context":"https://schema.org",
  "@type":"WebApplication",
  "name":"ESP32 Board & Display Selector",
  "alternateName":["ESP32 Touchscreen Selector","ESP32 Display Selector"],
  "url":"https://embeddednerd.com/tools/esp32-touchscreen-selector/",
  "description":"Free interactive selector for ESP32 boards and display modules, with filters for display interface, touch, PSRAM, GPIO, LVGL, USB and onboard features.",
  "applicationCategory":"DeveloperApplication",
  "operatingSystem":"Web browser",
  "isAccessibleForFree":true,
  "publisher":{"@type":"Organization","name":"Embedded Nerd","url":"https://embeddednerd.com/"}
}
</script>

<script>
(function(){
  var faq=document.querySelectorAll("details");
  if(!faq.length)return;
  var entities=[];
  faq.forEach(function(item){
    var q=item.querySelector("summary"),a=item.querySelector("p");
    if(q&&a)entities.push({"@type":"Question","name":q.textContent.trim(),"acceptedAnswer":{"@type":"Answer","text":a.textContent.trim()}});
  });
  var script=document.createElement("script");
  script.type="application/ld+json";
  script.textContent=JSON.stringify({"@context":"https://schema.org","@type":"FAQPage","mainEntity":entities});
  document.head.appendChild(script);
})();
</script>
