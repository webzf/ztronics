---
layout: product
lang: pt
locale: pt-PT
toc_label: Índice
internal_links: true
page_id: product-seeed-reterminal-e1001
translation_id: seeed-reterminal-e1001
available_languages: [en, de, es, fr, it, nl, pl, pt]
english_url: /pt/products/seeed-reterminal-e1001/
title: "Seeed Studio reTerminal E1001: ecrã ePaper monocromático de 7,5 polegadas"
product_verdict: "Um terminal ePaper monocromático de 7,5 polegadas, prático para dashboards de baixo consumo e painéis informativos. A atualização parcial é mais rápida do que no E1002 a cores, mas os quatro níveis de cinzento e a ausência de toque limitam a utilização interativa."
editorial_review:
  rating: 8.6
  best_rating: 10
  worst_rating: 1
  author: "Embedded Nerd"
  summary: "O reTerminal E1001 combina um painel ePaper monocromático de 7,5 polegadas e 800 × 480 com um ESP32-S3, 8 MB de PSRAM, 32 MB de Flash, Wi-Fi, Bluetooth e uma bateria de 2000 mAh. A atualização parcial é a sua principal vantagem para painéis de estado e dashboards Home Assistant atualizados periodicamente. O ecrã monocromático é prático, mas não tem ecrã tátil capacitivo e disponibiliza apenas quatro níveis de cinzento."
  methodology: "Esta avaliação editorial baseia-se nas especificações publicadas pela Seeed Studio, na documentação do produto e nos recursos ESPHome/Arduino. O Embedded Nerd não testou fisicamente o E1001. A classificação reflete as capacidades de hardware documentadas, os recursos de integração e as limitações indicadas, não medições laboratoriais nem testes prolongados à bateria."
  pros:
    - "Ecrã ePaper monocromático de 7,5 polegadas e 800 × 480, adequado a painéis informativos legíveis"
    - "A atualização parcial permite atualizações mais rápidas do que nos modelos a cores E1002 e E1004"
    - "ESP32-S3, 32 MB de Flash, 8 MB de PSRAM, Wi-Fi e Bluetooth integrados"
    - "A Seeed disponibiliza documentação ESPHome e Arduino para a série E"
  cons:
    - "Sem ecrã tátil capacitivo, não funciona como painel de controlo por toque direto"
    - "Os quatro níveis de cinzento oferecem menos detalhe tonal do que os 16 níveis do E1003"
    - "A autonomia anunciada de até três meses com a bateria de 2000 mAh é uma estimativa do fabricante e depende da utilização"
    - "O painel de 7,5 polegadas pode ser limitado para dashboards muito densos"
seo_title: "Seeed reTerminal E1001: ePaper monocromático e ESPHome"
seo_description: "Ecrã ePaper monocromático de 7,5 polegadas com ESP32-S3, atualização parcial e baixo consumo. Consulta as especificações do E1001, configuração ESPHome e ideias de projetos."
product_id: seeed-reterminal-e1001
category: Displays
manufacturer: "Seeed Studio"
image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/24.jpg"
alt: "Seeed Studio reTerminal E1001 com ecrã ePaper monocromático de 7,5 polegadas"
excerpt: "Terminal ePaper monocromático ESP32-S3 de 7,5 polegadas, com quatro níveis de cinzento e atualização parcial para painéis informativos, calendários e dashboards de baixo consumo."
description: "Terminal ePaper monocromático ESP32-S3 de 7,5 polegadas, com quatro níveis de cinzento, atualização parcial e baixo consumo para ecrãs informativos."
permalink: /products/seeed-reterminal-e1001/
header:
  og_image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/24.jpg"
  og_image_alt: "Seeed Studio reTerminal E1001 com ecrã ePaper monocromático de 7,5 polegadas"
  teaser: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/24.jpg"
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
    value: "ePaper monocromático de 7,5 polegadas"
  - name: "Resolução"
    value: "800 × 480"
  - name: "Níveis de cinzento"
    value: "4 níveis"
  - name: "Atualização"
    value: "Atualização parcial; aproximadamente 2–5 segundos"
  - name: "Flash"
    value: "32 MB"
  - name: "Comunicações sem fios"
    value: "Wi-Fi de 2,4 GHz e Bluetooth 5.0"
  - name: "Bateria"
    value: "2000 mAh; até 3 meses segundo a Seeed"
links:
  - title: "Página do produto Seeed Studio reTerminal E1001"
    icon: "fas fa-store"
    description: "Página oficial do produto, preço atual, disponibilidade e conteúdo da embalagem."
    url: "https://www.seeedstudio.com/reTerminal-E1001-p-6534.html"
  - title: "Documentação reTerminal E Series"
    icon: "fas fa-book"
    description: "Documentação oficial de hardware e software da série E."
    url: "https://wiki.seeedstudio.com/reterminal_e10xx_main_page/"
related:
  - seeed-reterminal-e1002
  - seeed-reterminal-e1003
  - seeed-reterminal-e1004
---
O Seeed Studio reTerminal E1001 é um terminal ePaper monocromático de 7,5 polegadas, concebido para manter informação visível com um consumo reduzido. O ecrã de 800 × 480, os quatro níveis de cinzento e o ESP32-S3 tornam-no adequado para calendários, estado de divisões, lembretes e dashboards Home Assistant atualizados periodicamente.

A característica que mais o distingue é a **atualização parcial**. Ao contrário do E1002 a cores, o E1001 consegue atualizar apenas determinadas áreas do ecrã, sendo por isso mais adequado a texto e valores de estado que mudam. Continua a ser um ecrã ePaper, não um monitor convencional de elevada frequência de atualização: foi concebido para atualizações ponderadas, não para animações ou interação contínua.

## O que oferece o ecrã monocromático de 7,5 polegadas

O E1001 utiliza um painel monocromático de 7,5 polegadas, com resolução de 800 × 480 e quatro níveis de cinzento. Esta combinação favorece texto legível, ícones simples, horários e informação de estado, em vez de fotografias detalhadas ou interfaces dependentes da cor.

Projetos típicos:

- **Painéis de estado Home Assistant:** apresenta temperaturas, estado de portas e janelas, resumos de energia ou outros valores que mudam ocasionalmente.
- **Calendários e agendas diárias:** mantém compromissos, lembretes e listas de tarefas visíveis sem um ecrã permanentemente iluminado.
- **Informação para salas e locais de trabalho:** apresenta disponibilidade de salas de reunião, avisos, menus ou leituras ambientais.
- **Painéis informativos de baixo consumo:** mostra conteúdos que podem permanecer inalterados durante minutos ou horas.

Os quatro níveis de cinzento são uma limitação importante no desenho da interface. Usa contraste, tipografia, espaçamento e símbolos simples para criar hierarquia visual, em vez de depender da cor ou de tonalidades subtis.

## Atualização parcial e comportamento de atualização

A Seeed indica um tempo de atualização aproximado de 2–5 segundos para o E1001. A atualização parcial é a sua principal vantagem prática face ao E1002: um projeto pode atualizar as áreas que mudam sem exigir o mesmo ciclo de atualização integral do ecrã a cores.

Isto não significa que todas as atualizações demorem exatamente 2–5 segundos. O comportamento real depende do conteúdo, firmware, modo de atualização e implementação. Desenha a interface para alterações ocasionais de estado, não para animações rápidas ou vídeo.

Escolhe o E1001 quando a legibilidade monocromática e atualizações mais rápidas são mais importantes do que a cor. Se o projeto precisar de fotografias a cores ou avisos visuais e puder tolerar atualizações integrais mais lentas, considera o [reTerminal E1002](/pt/products/seeed-reterminal-e1002/).

## Configuração ESPHome para o E1001

O E1001 pode ser integrado no Home Assistant através do ESPHome. O Firmware Hub da série E e o cookbook ESPHome da Seeed disponibilizam recursos de configuração específicos para cada modelo. Um fluxo de trabalho prático:

1. Abre a [documentação Seeed reTerminal E Series](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/) e seleciona o processo de configuração do E1001.
2. Utiliza as opções de firmware/configuração documentadas para o E1001 e ativa as funcionalidades integradas necessárias ao projeto.
3. Adiciona a configuração gerada ou adaptada ao dashboard ESPHome no Home Assistant.
4. Começa com um esquema de ecrã simples e um intervalo de atualização conservador; ajusta-o depois à informação apresentada e aos requisitos da bateria.

O E1001 **não tem ecrã tátil capacitivo**. Concebe a interface como um ecrã informativo e utiliza apenas os controlos e periféricos integrados suportados pelo firmware escolhido. Antes de gravar o firmware, consulta o cookbook atualizado da Seeed para confirmar os requisitos dos componentes e eventuais alterações de configuração.

Recursos do fabricante:

- [Firmware Hub reTerminal E Series e visão geral dos modelos](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/)
- [Cookbook oficial ESPHome para o ecrã](https://wiki.seeedstudio.com/reterminal_e10xx_esphome/)
- [Cookbook ESPHome para periféricos, bateria e baixo consumo](https://wiki.seeedstudio.com/reterminal_e10xx_with_esphome_advanced/)
- [Guia Arduino da Seeed Studio](https://wiki.seeedstudio.com/reterminal_e10xx_with_arduino/)

## Autonomia da bateria e limitações práticas

O E1001 inclui uma bateria de 2000 mAh. A Seeed anuncia uma autonomia de até três meses, mas trata-se de uma estimativa do fabricante, não de uma duração garantida. A frequência de atualização, atividade Wi-Fi, firmware, utilização de periféricos e condições de funcionamento afetam o consumo real.

Tem em conta estas limitações ao planear o projeto:

- **Apenas monocromático:** o painel tem quatro níveis de cinzento, não apresenta cor.
- **Sem toque capacitivo:** não é indicado quando os utilizadores precisam de tocar diretamente no ecrã.
- **Velocidade de atualização moderada:** a atualização parcial é útil para alterações de estado, mas o ecrã não se destina a animações.
- **Densidade do dashboard:** o painel de 7,5 polegadas e 800 × 480 pode tornar-se limitado com muitos widgets pequenos ou etiquetas longas.
- **Autonomia variável:** comunicações sem fios e atualizações frequentes do ecrã podem reduzir bastante a duração da bateria.

## O reTerminal E1001 é adequado ao teu projeto?

O E1001 é uma boa opção quando a prioridade é um ecrã informativo compacto, legível e de baixo consumo com atualização parcial. É particularmente adequado a dashboards com muito texto, calendários, lembretes e painéis de estado que mudam periodicamente.

Escolhe outro modelo se os requisitos do projeto forem diferentes:

- Escolhe o **E1002** para um ecrã Spectra 6 a cores compacto e conteúdos atualizados com pouca frequência.
- Escolhe o **E1003** para um ecrã monocromático maior, de maior resolução e com ecrã tátil capacitivo.
- Escolhe o **E1004** para um ecrã a cores bastante maior.

Para comparar o tamanho do ecrã, cor, suporte tátil, comportamento de atualização, bateria e compatibilidade de software, consulta a [comparação reTerminal E Series do Embedded Nerd](/seeed-reterminal-e-series-comparison/).

## Onde comprar

Consulta a página oficial da Seeed Studio para verificar o preço atual, stock, destino de envio e conteúdo da embalagem.

[Comprar o reTerminal E1001 na Seeed Studio](/go/hardware/seeed-reterminal-e1001/)

## Explora os restantes modelos reTerminal E Series

- [reTerminal E1002](/pt/products/seeed-reterminal-e1002/) — ePaper Spectra 6 a cores de 7,3 polegadas.
- [reTerminal E1003](/products/seeed-reterminal-e1003/) — ePaper monocromático de 10,3 polegadas com ecrã tátil capacitivo.
- [reTerminal E1004](/products/seeed-reterminal-e1004/) — ePaper Spectra 6 a cores de 13,3 polegadas.

Consulta a [comparação completa reTerminal E Series](/seeed-reterminal-e-series-comparison/) para escolher o modelo mais adequado ao teu projeto.
