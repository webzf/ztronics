---
layout: product
lang: pt
locale: pt-PT
toc_label: Índice
internal_links: true
page_id: product-seeed-reterminal-e1003
translation_id: seeed-reterminal-e1003
available_languages: [en, de, es, fr, it, nl, pl, pt]
english_url: /products/seeed-reterminal-e1003/
title: "Seeed Studio reTerminal E1003: ecrã ePaper tátil de 10,3 polegadas"
product_verdict: "O modelo mais interativo da série E: um ecrã ePaper monocromático de alta resolução, com 10,3 polegadas, ecrã tátil, 16 níveis de cinzento e atualização parcial. É uma boa opção para painéis Home Assistant, desde que tenhas em conta o comportamento de atualização do ePaper e os requisitos de versão do ESPHome."
editorial_review:
  rating: 9.1
  best_rating: 10
  worst_rating: 1
  author: "Embedded Nerd"
  summary: "O reTerminal E1003 combina um painel ePaper monocromático de 10,3 polegadas e 1404 × 1872, 16 níveis de cinzento, toque capacitivo e uma plataforma ESP32-S3. A atualização parcial é mais adequada a informação variável do que nos modelos a cores E1002 e E1004, enquanto o ecrã tátil permite interação direta. As principais limitações são a ausência de cor, a velocidade de atualização do ePaper e os requisitos de versão do ESPHome."
  methodology: "Esta avaliação editorial baseia-se nas especificações publicadas pela Seeed Studio, na documentação do produto e nos recursos ESPHome atuais. O Embedded Nerd não testou fisicamente o E1003 nem mediu de forma independente a latência do toque, o desempenho de atualização ou a autonomia. A classificação reflete as capacidades documentadas do ecrã, toque e integração, ponderadas face às limitações do software e do ePaper."
  pros:
    - "Painel de 10,3 polegadas e 1404 × 1872 com 16 níveis de cinzento"
    - "Ecrã tátil capacitivo, o que o torna o modelo interativo da série E"
    - "A atualização parcial permite atualizações mais rápidas do que nos modelos a cores E1002 e E1004"
    - "Os recursos ESPHome da Seeed abrangem ecrã, toque e periféricos integrados"
    - "Bateria de 3000 mAh com autonomia anunciada até seis meses"
  cons:
    - "Apenas monocromático; escolhe E1002 ou E1004 se precisares de cor"
    - "A atualização ePaper é mais lenta do que num ecrã LCD ou AMOLED convencional"
    - "O controlador do ecrã exige ESPHome 2026.7.0 ou posterior"
    - "A autonomia anunciada até seis meses depende da frequência de atualização, Wi-Fi e firmware"
seo_title: "Seeed reTerminal E1003: ePaper tátil de 10,3 polegadas e ESPHome"
seo_description: "Conhece o ecrã tátil ePaper monocromático reTerminal E1003 de 10,3 polegadas, 16 níveis de cinzento, atualização parcial, requisitos ESPHome e projeto Home Assistant."
product_id: seeed-reterminal-e1003
category: Displays
manufacturer: "Seeed Studio"
image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/e1003/2-reTerminal-E1003-Epaper-Display.jpg"
alt: "Seeed Studio reTerminal E1003 ecrã ePaper tátil monocromático de 10,3 polegadas"
excerpt: "Terminal ePaper monocromático ESP32-S3 de 10,3 polegadas com toque capacitivo, 16 níveis de cinzento, atualização parcial e suporte Home Assistant."
description: "Conhece o ecrã tátil ePaper monocromático reTerminal E1003 de 10,3 polegadas, 16 níveis de cinzento, atualização parcial, requisitos ESPHome e projeto Home Assistant."
permalink: /products/seeed-reterminal-e1003/
header:
  og_image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/e1003/2-reTerminal-E1003-Epaper-Display.jpg"
  og_image_alt: "Seeed Studio reTerminal E1003"
  teaser: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/e1003/2-reTerminal-E1003-Epaper-Display.jpg"
categories:
  - Displays
  - ESP32
  - ESP32-S3
  - ePaper
  - Home Assistant
tags:
  - Seeed Studio
  - reTerminal E Series
  - ESP32-S3
  - ePaper
  - ESPHome
  - Home Assistant
specifications:
  - name: "Processador"
    value: "ESP32-S3 com 8 MB de PSRAM"
  - name: "Ecrã"
    value: "ePaper monocromático de 10,3 polegadas"
  - name: "Resolução"
    value: "1404 × 1872"
  - name: "Níveis de cinzento"
    value: "16 níveis"
  - name: "Toque"
    value: "Ecrã tátil capacitivo com controlador GT911"
  - name: "Atualização"
    value: "Atualização parcial; aproximadamente 2–3 segundos"
  - name: "Flash"
    value: "32 MB"
  - name: "Comunicações sem fios"
    value: "Wi-Fi de 2,4 GHz e Bluetooth 5.0"
  - name: "Bateria"
    value: "3000 mAh; até 6 meses segundo a Seeed"
links:
  - title: "Página do produto Seeed Studio reTerminal E1003"
    icon: "fas fa-store"
    description: "Página oficial do produto, preço atual, disponibilidade e conteúdo da embalagem."
    url: "https://www.seeedstudio.com/reTerminal-E1003-p-6731.html"
  - title: "Documentação reTerminal E Series"
    icon: "fas fa-book"
    description: "Documentação oficial de hardware e software da série E."
    url: "https://wiki.seeedstudio.com/reterminal_e10xx_main_page/"
related:
  - seeed-reterminal-e1001
  - seeed-reterminal-e1002
  - seeed-reterminal-e1004
---
O **Seeed Studio reTerminal E1003** é o modelo interativo da série reTerminal E. Combina um grande painel ePaper monocromático de 10,3 polegadas com 16 níveis de cinzento, atualização parcial e ecrã tátil capacitivo. Esta combinação torna-o particularmente interessante para dashboards Home Assistant, painéis de controlo de parede e interfaces em que é necessário interagir diretamente com o ecrã.

## Ecrã monocromático de 10,3 polegadas com toque

O E1003 utiliza um painel de 10,3 polegadas com resolução de 1404 × 1872 píxeis e 16 níveis de cinzento. A resolução elevada permite apresentar etiquetas legíveis, layouts detalhados, gráficos e várias áreas de informação. A imagem monocromática é mais indicada para texto, ícones, gráficos de linhas e interfaces em escala de cinzentos do que para conteúdos dependentes da cor.

O ecrã tátil capacitivo utiliza um controlador GT911. Permite interação direta com o ecrã e torna o E1003 mais adequado do que os restantes modelos E Series quando o utilizador precisa de tocar num controlo, em vez de apenas consultar informação.

Projetos típicos:
- **Painéis Home Assistant:** sensores, iluminação, climatização e presença com controlos táteis.
- **Dashboards de divisões e edifícios:** combina horários, leituras ambientais e ações simples.
- **Painéis informativos detalhados:** apresenta mapas, diagramas, plantas e informação estruturada em tons de cinzento.
- **Ecrãs de estado interativos:** permite executar ações sem acrescentar um painel de controlo separado.

## Atualização parcial e comportamento de atualização

Ao contrário dos modelos a cores E1002 e E1004, o E1003 suporta atualização parcial. A Seeed indica um tempo aproximado de 2–3 segundos. É útil quando apenas uma parte do dashboard muda, como um valor de sensor, o estado de uma divisão ou um botão.

Este valor não equivale ao tempo de resposta de um LCD convencional. O tempo visível depende da forma de onda selecionada, do conteúdo, do firmware e da área do ecrã que é atualizada. Desenha a interface para atualizações ponderadas, não para animações ou feedback rápido e contínuo.

Os 16 níveis de cinzento oferecem mais detalhe tonal do que os quatro níveis do E1001, mas o ecrã continua a ser monocromático. Se a cor for essencial, compara o [reTerminal E1002](/pt/products/seeed-reterminal-e1002/) e o [reTerminal E1004](/pt/products/seeed-reterminal-e1004/).

## Compatibilidade com ESPHome e Home Assistant

O E1003 pode ser integrado no Home Assistant através do ESPHome. O Firmware Hub E-Series da Seeed consegue gerar uma configuração ESPHome específica para o modelo, e os cookbooks oficiais abrangem o ecrã e os periféricos integrados.

**Requisito do controlador do ecrã:** o cookbook ESPHome atual da Seeed exige ESPHome **2026.7.0 ou posterior** para o controlador IT8951 do E1003. Consulta o cookbook atualizado antes de gravares o firmware, pois o suporte dos componentes e as opções YAML podem mudar entre versões.

O ecrã tátil capacitivo utiliza o controlador GT911. O cookbook avançado inclui exemplos para toque, botões, buzzer, monitorização da bateria, sensores e baixo consumo.

Recursos oficiais:
- [Firmware Hub reTerminal E Series e visão geral dos modelos](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/)
- [Cookbook oficial ESPHome para o ecrã](https://wiki.seeedstudio.com/reterminal_e10xx_esphome/)
- [Cookbook ESPHome para toque, botões, bateria e baixo consumo](https://wiki.seeedstudio.com/reterminal_e10xx_with_esphome_advanced/)
- [Guia Arduino da Seeed Studio](https://wiki.seeedstudio.com/reterminal_e10xx_with_arduino/)

## Um projeto prático de ecrã tátil com Home Assistant

Temos um guia de configuração separado que cria um dashboard de uma divisão com temperatura, humidade, presença e um controlo tátil para uma luz. Utiliza o componente de ecrã IT8951, entrada tátil GT911 e a integração Home Assistant do ESPHome.

O guia inclui YAML completo, versões ESPHome necessárias, mapeamento de entidades, verificação das coordenadas táteis, planeamento das atualizações e resolução de problemas. A configuração foi compilada com sucesso, mas não foi instalada nem validada num E1003 físico. As coordenadas táteis e o comportamento em funcionamento ainda têm de ser verificados no dispositivo.

Consulta o [guia do dashboard tátil Home Assistant para o reTerminal E1003](/reterminal-e1003-home-assistant-esphome-dashboard/).

Nota: o YAML completo do tutorial exige **ESPHome 2026.9.0 ou posterior** para suporte OTA encriptado. O controlador do ecrã, por si só, exige ESPHome 2026.7.0 ou posterior.

## Bateria e limitações práticas

O E1003 inclui uma bateria de 3000 mAh. A Seeed anuncia uma autonomia de até seis meses, mas trata-se de uma estimativa do fabricante, não de um resultado garantido. A frequência de atualização, atividade Wi-Fi, firmware, utilização do toque e condições de funcionamento afetam a autonomia real.

- **Ecrã monocromático:** 16 níveis de cinzento, sem cor.
- **Comportamento ePaper:** a atualização parcial é útil para alterações de estado, mas não é tão imediata como num LCD ou AMOLED.
- **Versão ESPHome:** controlador do ecrã a partir de 2026.7.0; configuração completa do tutorial a partir de 2026.9.0.
- **Autonomia variável:** atualizações frequentes e conectividade sem fios contínua podem reduzir a duração.
- **Desenho da interface:** utiliza áreas táteis grandes e bem espaçadas; evita depender de feedback visual imediato.

## O reTerminal E1003 é adequado ao teu projeto?

O E1003 é a escolha mais interessante da série E quando a interação direta por toque é mais importante do que a cor. O painel grande e de alta resolução, os 16 níveis de cinzento e a atualização parcial tornam-no adequado a painéis de controlo Home Assistant, dashboards de divisões e ecrãs informativos monocromáticos detalhados.

- **E1001:** ecrã informativo monocromático mais pequeno, com atualização parcial e sem toque.
- **E1002:** ecrã Spectra 6 a cores compacto, para conteúdos que mudam pouco frequentemente.
- **E1004:** painel ePaper a cores muito maior, sem toque capacitivo.

Para comparar dimensões, cor, toque, atualização, bateria e compatibilidade de software, consulta a [comparação reTerminal E Series do Embedded Nerd](/seeed-reterminal-e-series-comparison/).

{% include product-stock-notice.html %}

## Onde comprar

Consulta a página oficial da Seeed Studio para verificar o preço atual, disponibilidade, destino de envio e conteúdo da embalagem.

[Comprar o reTerminal E1003 na Seeed Studio](/go/hardware/seeed-reterminal-e1003/)

Esta é uma ligação de afiliado. O Embedded Nerd pode receber uma comissão por compras elegíveis, sem custos adicionais para o comprador.

## Explora os restantes modelos reTerminal E Series

- [reTerminal E1001](/pt/products/seeed-reterminal-e1001/) — ePaper monocromático de 7,5 polegadas com atualização parcial.
- [reTerminal E1002](/pt/products/seeed-reterminal-e1002/) — ePaper Spectra 6 a cores de 7,3 polegadas.
- [reTerminal E1004](/pt/products/seeed-reterminal-e1004/) — ePaper Spectra 6 a cores de 13,3 polegadas.

Consulta a [comparação completa reTerminal E Series](/seeed-reterminal-e-series-comparison/) para escolher o modelo mais adequado ao teu projeto.
