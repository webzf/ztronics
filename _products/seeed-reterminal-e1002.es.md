---
layout: product
lang: es
locale: es-ES
toc_label: Índice
internal_links: true
page_id: product-seeed-reterminal-e1002
translation_id: seeed-reterminal-e1002
available_languages: [en, de, es, fr, it, nl, pl, pt]
english_url: /products/seeed-reterminal-e1002/
title: "Seeed Studio reTerminal E1002: pantalla ePaper en color Spectra 6 de 7,3 pulgadas"
product_verdict: "Un terminal ePaper en color compacto para ilustraciones, avisos y dashboards que cambian ocasionalmente. Spectra 6 es su principal atractivo, pero la actualización exclusiva de pantalla completa y la ausencia de entrada táctil lo hacen menos adecuado para paneles interactivos o con actualizaciones frecuentes."
editorial_review:
  rating: 8.3
  best_rating: 10
  worst_rating: 1
  author: "Embedded Nerd"
  summary: "El reTerminal E1002 incorpora una pantalla E Ink Spectra 6 en color de 7,3 pulgadas y 800 × 480 en una plataforma ESP32-S3 con 8 MB PSRAM, 32 MB Flash, conectividad inalámbrica y batería de 2000 mAh. Es una opción interesante para tablones informativos en color y pantallas de estilo fotográfico. Su ciclo de actualización completa es mucho más lento que el de los modelos monocromáticos con actualización parcial, por lo que el contenido debe cambiar con poca frecuencia."
  methodology: "Esta evaluación editorial se basa en las especificaciones publicadas por Seeed Studio, la documentación del producto y los recursos ESPHome/Arduino. Embedded Nerd no ha probado físicamente el E1002. La puntuación refleja las capacidades de hardware documentadas, la utilidad de la pantalla en color, los recursos de integración y las limitaciones de actualización, no mediciones de laboratorio ni pruebas prolongadas de batería."
  pros:
    - "Panel E Ink Spectra 6 de 7,3 pulgadas con salida a todo color"
    - "ESP32-S3 con 8 MB PSRAM y 32 MB Flash"
    - "Batería integrada y conectividad inalámbrica para proyectos de bajo consumo"
    - "Adecuado para marcos digitales, avisos visuales y dashboards con actualizaciones poco frecuentes"
  cons:
    - "Sin actualización parcial; las actualizaciones completas tardan aproximadamente 15–20 segundos según Seeed"
    - "Sin pantalla táctil capacitiva para interacción directa"
    - "El refresco de ePaper en color no es adecuado para animaciones ni dashboards que cambian rápidamente"
    - "La autonomía anunciada de hasta tres meses es una estimación del fabricante, no una duración garantizada"
seo_title: "Seeed reTerminal E1002: ePaper en color Spectra 6"
seo_description: "Pantalla ePaper Spectra 6 en color de 7,3 pulgadas, hardware ESP32-S3, límites de actualización, configuración ESPHome e ideas para proyectos E1002."
product_id: seeed-reterminal-e1002
category: Displays
manufacturer: "Seeed Studio"
image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/25.jpg"
alt: "Seeed Studio reTerminal E1002 con pantalla ePaper Spectra 6 en color de 7,3 pulgadas"
excerpt: "Terminal ePaper ESP32-S3 Spectra 6 en color de 7,3 pulgadas para marcos digitales, avisos visuales y dashboards con actualizaciones ocasionales."
description: "Terminal ePaper ESP32-S3 Spectra 6 en color de 7,3 pulgadas para marcos digitales, avisos y dashboards con actualizaciones poco frecuentes."
permalink: /es/products/seeed-reterminal-e1002/
header:
  og_image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/25.jpg"
  og_image_alt: "Seeed Studio reTerminal E1002 con pantalla ePaper Spectra 6 en color de 7,3 pulgadas"
  teaser: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/25.jpg"
categories: [Displays, ESP32, ESP32-S3, ePaper, Home Assistant]
tags: [Seeed Studio, reTerminal E Series, ESP32-S3, ePaper, ESPHome, Home Assistant]
specifications:
  - name: Procesador
    value: "ESP32-S3 con 8 MB PSRAM"
  - name: Pantalla
    value: "ePaper E Ink Spectra 6 en color de 7,3 pulgadas"
  - name: Resolución
    value: "800 × 480"
  - name: Actualización
    value: "Solo actualización completa; aproximadamente 15–20 segundos"
  - name: Flash
    value: "32 MB"
  - name: Conectividad
    value: "Wi-Fi de 2,4 GHz y Bluetooth 5.0"
  - name: Batería
    value: "2000 mAh; hasta 3 meses según Seeed"
links:
  - title: "Página del producto reTerminal E1002 de Seeed Studio"
    icon: "fas fa-store"
    description: "Ficha oficial con precio, disponibilidad y contenido del paquete."
    url: "https://www.seeedstudio.com/reTerminal-E1002-p-6533.html"
  - title: "Documentación de reTerminal E Series"
    icon: "fas fa-book"
    description: "Documentación oficial de hardware y software de la serie E."
    url: "https://wiki.seeedstudio.com/reterminal_e10xx_main_page/"
related: [seeed-reterminal-e1001, seeed-reterminal-e1003, seeed-reterminal-e1004]
---
El **Seeed Studio reTerminal E1002** es un terminal ePaper en color de 7,3 pulgadas basado en ESP32-S3. Su panel E Ink Spectra 6 es el motivo principal para elegir este modelo: puede mostrar fotografías en color, ilustraciones, recetas, avisos visuales y dashboards donde el color ayuda a comunicar la información.

La contrapartida clave es el comportamiento de actualización. El E1002 admite **solo actualización de pantalla completa** y no ofrece actualización parcial. Seeed publica un tiempo aproximado de 15–20 segundos por actualización, por lo que este modelo encaja mejor con contenido que cambia ocasionalmente que con paneles de estado que cambian rápidamente o interfaces interactivas.

## Qué significa Spectra 6 en color en la práctica

El E1002 utiliza una pantalla E Ink Spectra 6 de 7,3 pulgadas y 800 × 480 píxeles. Frente a un panel monocromático de cuatro niveles de gris, el color ofrece más posibilidades visuales: fotografías, ilustraciones, recetas, avisos y diseños que distinguen categorías mediante colores.

Conviene tratar el E1002 como un soporte visual de bajo consumo, no como una tableta o un monitor convencional. El ePaper en color es adecuado para imágenes e información que pueden permanecer en pantalla durante un tiempo; no está diseñado para vídeo, animaciones ni respuestas rápidas.

Ideas de proyectos:
- **Marco digital:** cambiar fotografías o ilustraciones a intervalos planificados.
- **Tablón visual:** mostrar anuncios, menús, recordatorios o información de eventos.
- **Recetas y fichas de referencia:** distinguir ingredientes, pasos y advertencias mediante color.
- **Dashboards de actualización ocasional:** mostrar resúmenes diarios, horarios o información energética.
- **Pantallas educativas:** presentar diagramas, mapas y material visual sin retroiluminación continua.

## Actualización completa y diseño de la interfaz

Seeed publica un tiempo aproximado de 15–20 segundos para la actualización completa del E1002. El panel no admite actualización parcial, por lo que cambiar un solo valor implica actualizar toda la pantalla.

Esto tiene consecuencias directas para el diseño:
- Agrupa la información en pantallas estables en lugar de modificar widgets constantemente.
- Evita diseños que prometan respuesta visual inmediata tras cada interacción.
- Programa las actualizaciones para cambios relevantes, como un nuevo aviso, imagen o resumen diario.
- Evita animaciones y contadores que cambian rápidamente.
- Ten en cuenta el ciclo de actualización al decidir con qué frecuencia Home Assistant u otra fuente envía contenido.

El comportamiento real depende del contenido, el firmware y la implementación. La cifra publicada sirve para planificar, no es un tiempo de actualización de extremo a extremo garantizado.

Si las actualizaciones más rápidas y la legibilidad monocromática importan más que el color, considera el [reTerminal E1001](/es/products/seeed-reterminal-e1001/). Si necesitas una pantalla en color de mayor tamaño, compara el [reTerminal E1004](/es/products/seeed-reterminal-e1004/).

## Configuración ESPHome para el E1002

Seeed incluye el E1002 en los recursos ESPHome de reTerminal E Series. Puede conectarse a Home Assistant mediante ESPHome, seleccionando el modelo en el Firmware Hub de Seeed y activando las funciones integradas necesarias en la configuración generada.

Un proceso práctico:
1. Abre la [documentación de reTerminal E Series](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/).
2. Selecciona **reTerminal E1002** en el flujo del Firmware Hub.
3. Activa solo las funciones de hardware necesarias y genera la configuración correspondiente.
4. Añade la configuración al panel ESPHome de Home Assistant.
5. Prueba primero una pantalla sencilla y mayoritariamente estática.

El E1002 **no tiene pantalla táctil capacitiva**. Planifica la visualización de información y utiliza los controles físicos o periféricos compatibles con el firmware elegido; no diseñes el proyecto suponiendo que se puede tocar la pantalla.

Antes de instalar el firmware, consulta los recursos actuales de Seeed:
- [Firmware Hub y descripción de reTerminal E Series](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/)
- [Guía oficial de pantalla ESPHome](https://wiki.seeedstudio.com/reterminal_e10xx_esphome/)
- [Guía ESPHome de periféricos, batería y bajo consumo](https://wiki.seeedstudio.com/reterminal_e10xx_with_esphome_advanced/)
- [Guía Arduino de Seeed Studio](https://wiki.seeedstudio.com/reterminal_e10xx_with_arduino/)

## Límites del color y expectativas de batería

Spectra 6 es la razón principal para elegir el E1002, pero el ePaper en color tiene límites prácticos. La pantalla no reproduce el brillo, la saturación ni el movimiento de una pantalla LCD u OLED. Elige imágenes y diseños teniendo en cuenta la representación del color y la actualización completa.

El E1002 incorpora una batería de 2000 mAh. Seeed publica una estimación de hasta tres meses, pero no es una autonomía garantizada. Las actualizaciones completas frecuentes, la actividad Wi-Fi, el firmware y el uso de periféricos afectan al consumo. Un proyecto que cambia imágenes con frecuencia no debería asumir que alcanzará la autonomía máxima anunciada.

Otras limitaciones:
- **Sin actualización parcial:** cada cambio requiere una actualización completa.
- **Actualizaciones visuales lentas:** ten en cuenta el ciclo publicado de 15–20 segundos.
- **Sin tacto capacitivo:** la pantalla no es una superficie de control táctil.
- **No apto para animación:** los cambios frecuentes de fotogramas no encajan con este panel.
- **El color requiere contenido adecuado:** es especialmente útil en imágenes, diagramas y avisos, no necesariamente en paneles de estado con mucho texto.

## ¿Es el reTerminal E1002 adecuado para tu proyecto?

Elige el E1002 cuando el color mejore de forma significativa la información mostrada y el contenido pueda permanecer en pantalla entre actualizaciones completas. Es adecuado para marcos digitales, tablones visuales, pantallas de recetas o dashboards que se actualizan ocasionalmente.

Es menos apropiado cuando el proyecto depende de cambios frecuentes, entrada táctil directa o interacción rápida. En esos casos, un modelo monocromático con actualización parcial o una pantalla táctil convencional puede ser mejor opción.

Otros modelos:
- **E1001:** pantalla monocromática compacta con actualización parcial.
- **E1003:** pantalla monocromática grande con tacto capacitivo y actualización parcial.
- **E1004:** pantalla Spectra 6 en color mucho mayor.

Consulta la [comparativa Embedded Nerd de reTerminal E Series](/es/seeed-reterminal-e-series-comparison/) para comparar tamaño, color, tacto, actualización, batería y compatibilidad de software.

## Dónde comprar

Consulta la ficha oficial de Seeed Studio para conocer el precio actual, las existencias, el destino de envío y el contenido del paquete.

[Comprar reTerminal E1002 en Seeed Studio](/go/hardware/seeed-reterminal-e1002/)

## Otros modelos reTerminal E Series

- [reTerminal E1001](/es/products/seeed-reterminal-e1001/) — ePaper monocromático de 7,5 pulgadas con actualización parcial.
- [reTerminal E1003](/es/products/seeed-reterminal-e1003/) — ePaper monocromático de 10,3 pulgadas con pantalla táctil capacitiva.
- [reTerminal E1004](/es/products/seeed-reterminal-e1004/) — ePaper Spectra 6 en color de 13,3 pulgadas.

Consulta la [comparativa completa de reTerminal E Series](/es/seeed-reterminal-e-series-comparison/) para elegir el modelo más adecuado.
