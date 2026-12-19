---
layout: product
lang: pt
locale: pt-PT
toc_label: Índice
internal_links: true
page_id: product-seeed-reterminal-e1002
translation_id: seeed-reterminal-e1002
available_languages: [en, de, es, fr, it, nl, pl, pt]
english_url: /pt/products/seeed-reterminal-e1002/
title: "Seeed Studio reTerminal E1002: ecrã ePaper a cores Spectra 6 de 7,3 polegadas"
product_verdict: "Um terminal ePaper a cores compacto para imagens, avisos e dashboards atualizados ocasionalmente. O Spectra 6 é a sua principal vantagem, mas a atualização integral do ecrã e a ausência de toque tornam-no menos adequado a interfaces interativas ou atualizadas frequentemente."
editorial_review:
  rating: 8.3
  best_rating: 10
  worst_rating: 1
  author: "Embedded Nerd"
  summary: "O reTerminal E1002 integra um ecrã E Ink Spectra 6 a cores de 7,3 polegadas e 800 × 480 numa plataforma ESP32-S3 com 8 MB de PSRAM, 32 MB de Flash, conectividade sem fios e uma bateria de 2000 mAh. É uma opção interessante para painéis informativos a cores e ecrãs semelhantes a molduras digitais. O ciclo de atualização integral é muito mais lento do que nos modelos monocromáticos com atualização parcial, pelo que o conteúdo deve mudar com pouca frequência."
  methodology: "Esta avaliação editorial baseia-se nas especificações publicadas pela Seeed Studio, na documentação do produto e nos recursos ESPHome/Arduino. O Embedded Nerd não testou fisicamente o E1002. A classificação reflete as capacidades de hardware documentadas, a utilidade do ecrã a cores, os recursos de integração e as limitações de atualização, não medições laboratoriais nem testes prolongados à bateria."
  pros:
    - "Painel E Ink Spectra 6 de 7,3 polegadas com apresentação a cores"
    - "ESP32-S3 com 8 MB de PSRAM e 32 MB de Flash"
    - "Bateria e conectividade sem fios integradas para projetos de ecrã de baixo consumo"
    - "Adequado a molduras digitais, avisos visuais e dashboards com atualizações pouco frequentes"
  cons:
    - "Sem atualização parcial; as atualizações integrais demoram aproximadamente 15–20 segundos segundo a documentação da Seeed"
    - "Sem ecrã tátil capacitivo para interação direta"
    - "O comportamento de atualização do ePaper a cores não é adequado a animações ou dashboards que mudam rapidamente"
    - "A autonomia anunciada de até três meses é uma estimativa do fabricante, não uma duração garantida"
seo_title: "Seeed reTerminal E1002: ePaper a cores Spectra 6"
seo_description: "Conhece o ecrã ePaper a cores Spectra 6 de 7,3 polegadas, o hardware ESP32-S3, as limitações de atualização, a configuração ESPHome e ideias de projetos E1002."
product_id: seeed-reterminal-e1002
category: Displays
manufacturer: "Seeed Studio"
image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/25.jpg"
alt: "Seeed Studio reTerminal E1002 com ecrã ePaper a cores de 7,3 polegadas"
excerpt: "Terminal ePaper ESP32-S3 de 7,3 polegadas com cores Spectra 6 para molduras digitais, avisos visuais e dashboards atualizados ocasionalmente."
description: "Terminal ePaper ESP32-S3 a cores Spectra 6 de 7,3 polegadas para molduras digitais, avisos e dashboards com atualizações pouco frequentes."
permalink: /products/seeed-reterminal-e1002/
header:
  og_image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/25.jpg"
  og_image_alt: "Seeed Studio reTerminal E1002 com ecrã ePaper a cores de 7,3 polegadas"
  teaser: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/25.jpg"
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
    value: "ePaper E Ink Spectra 6 a cores de 7,3 polegadas"
  - name: "Resolução"
    value: "800 × 480"
  - name: "Atualização"
    value: "Apenas atualização integral; aproximadamente 15–20 segundos"
  - name: "Flash"
    value: "32 MB"
  - name: "Comunicações sem fios"
    value: "Wi-Fi de 2,4 GHz e Bluetooth 5.0"
  - name: "Bateria"
    value: "2000 mAh; até 3 meses segundo a Seeed"
links:
  - title: "Página do produto Seeed Studio reTerminal E1002"
    icon: "fas fa-store"
    description: "Página oficial do produto, preço atual, disponibilidade e conteúdo da embalagem."
    url: "https://www.seeedstudio.com/reTerminal-E1002-p-6533.html"
  - title: "Documentação reTerminal E Series"
    icon: "fas fa-book"
    description: "Documentação oficial de hardware e software da série E."
    url: "https://wiki.seeedstudio.com/reterminal_e10xx_main_page/"
related:
  - seeed-reterminal-e1001
  - seeed-reterminal-e1003
  - seeed-reterminal-e1004
---
O Seeed Studio reTerminal E1002 é um terminal ePaper a cores de 7,3 polegadas, construído em torno de um ESP32-S3. O painel E Ink Spectra 6 é a principal razão para escolher este modelo: permite apresentar fotografias a cores, ilustrações, receitas, avisos visuais e dashboards em que a cor ajuda a transmitir informação.

A principal contrapartida está no comportamento de atualização. O E1002 suporta **apenas atualização integral do ecrã** e não tem atualização parcial. A Seeed indica um tempo aproximado de 15–20 segundos, pelo que este modelo é mais adequado a conteúdos que mudam ocasionalmente do que a painéis de estado atualizados constantemente ou interfaces interativas.

## O que significa Spectra 6 a cores na prática

O E1002 utiliza um ecrã E Ink Spectra 6 de 7,3 polegadas com resolução de 800 × 480. Em comparação com um painel monocromático de quatro níveis de cinzento, a cor oferece mais possibilidades visuais: fotografias, ilustrações, receitas, avisos e layouts que usam cores para separar categorias.

É preferível encarar o E1002 como uma superfície visual de baixo consumo, e não como um tablet ou monitor convencional. O ePaper a cores é adequado a imagens e informação que podem permanecer no ecrã durante algum tempo; não foi concebido para vídeo, animação ou resposta rápida.

Boas ideias de projeto:

- **Moldura digital:** alterna fotografias ou ilustrações em intervalos programados.
- **Painel de avisos visual:** apresenta anúncios, menus, lembretes ou informação sobre eventos.
- **Receitas e cartões de referência:** utiliza a cor para distinguir ingredientes, passos e avisos.
- **Dashboards atualizados ocasionalmente:** apresenta resumos diários, horários ou informação energética que não exige atualização constante.
- **Ecrãs educativos:** apresenta diagramas, mapas e conteúdos visuais sem retroiluminação contínua.

## Atualização integral do ecrã e desenho da interface

A Seeed indica um tempo de atualização integral de aproximadamente 15–20 segundos para o E1002. O painel não suporta atualização parcial, pelo que até a alteração de um único valor implica atualizar todo o ecrã.

Isto tem consequências diretas para o desenho da interface:

- Agrupa a informação em ecrãs estáveis, em vez de alterar widgets constantemente.
- Evita interfaces que sugiram uma resposta imediata após cada interação.
- Programa as atualizações em função de alterações relevantes, como um novo aviso, imagem ou resumo diário.
- Evita animações e contadores que mudam rapidamente.
- Tem em conta o ciclo de atualização ao definir a frequência com que o Home Assistant ou outra origem envia conteúdo.

O comportamento real depende do conteúdo, firmware e implementação. O valor publicado é útil para planeamento, mas não garante o tempo total de atualização da aplicação.

Se forem mais importantes as atualizações rápidas e a legibilidade monocromática, considera o [reTerminal E1001](/pt/products/seeed-reterminal-e1001/). Se o projeto precisar de uma superfície a cores maior, compara o [reTerminal E1004](/products/seeed-reterminal-e1004/).

## Configuração ESPHome para o E1002

A Seeed inclui o E1002 nos recursos ESPHome da série reTerminal E. Pode ser ligado ao Home Assistant através do ESPHome, selecionando o modelo no Firmware Hub da Seeed e ativando as funcionalidades de hardware necessárias na configuração gerada.

Sequência prática de configuração:

1. Abre a [documentação Seeed reTerminal E Series](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/).
2. Seleciona **reTerminal E1002** no processo Firmware Hub da série E.
3. Ativa apenas as funcionalidades de hardware necessárias ao projeto e gera a configuração correspondente.
4. Adiciona a configuração ao dashboard ESPHome no Home Assistant.
5. Testa primeiro um ecrã simples e maioritariamente estático antes de adicionares atualizações programadas de imagens ou dashboards.

O E1002 **não tem ecrã tátil capacitivo**. Planeia a apresentação de informação e utiliza os controlos físicos ou periféricos suportados pelo firmware escolhido; não concebas o projeto em torno do toque no ecrã.

Antes de gravares o firmware, consulta o cookbook mais recente da Seeed para confirmar os requisitos de firmware e componentes:

- [Firmware Hub reTerminal E Series e visão geral dos modelos](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/)
- [Cookbook oficial ESPHome para o ecrã](https://wiki.seeedstudio.com/reterminal_e10xx_esphome/)
- [Cookbook ESPHome para periféricos, bateria e baixo consumo](https://wiki.seeedstudio.com/reterminal_e10xx_with_esphome_advanced/)
- [Guia Arduino da Seeed Studio](https://wiki.seeedstudio.com/reterminal_e10xx_with_arduino/)

## Limitações da cor e expectativas de autonomia

O Spectra 6 é a principal razão para escolher o E1002, mas o ePaper a cores tem limitações práticas. O ecrã não foi concebido para apresentar imagens em movimento ou conteúdos que mudam continuamente. A paleta e o comportamento de atualização exigem layouts pensados para imagens estáticas e atualizações programadas.

A bateria integrada tem 2000 mAh. A Seeed anuncia uma autonomia de até três meses, mas trata-se de uma estimativa do fabricante, não de uma garantia. A frequência das atualizações, o Wi-Fi, o firmware, os periféricos e as condições de funcionamento influenciam o consumo real.

Tem em conta estes aspetos antes de escolher:

- **Atualização integral:** cada alteração atualiza todo o ecrã.
- **Sem toque capacitivo:** não é um tablet nem um painel tátil.
- **Sem animações:** o ecrã não é adequado a vídeo, animações ou contadores rápidos.
- **Conteúdo pensado para cor:** utiliza cor e composição para tornar a informação clara.
- **Autonomia variável:** atualizações frequentes e atividade sem fios podem reduzir o tempo de funcionamento.

## O reTerminal E1002 é adequado ao teu projeto?

O E1002 é uma boa opção se procuras um ecrã ePaper a cores para imagens, ilustrações, avisos e informação que muda pouco frequentemente. É particularmente adequado a molduras digitais, painéis de avisos visuais, receitas e dashboards com resumos periódicos.

Escolhe outro modelo se:

- Escolhe o **E1001** para um ecrã monocromático com atualização parcial e atualizações mais rápidas.
- Escolhe o **E1003** para um ecrã monocromático maior, com resolução superior e ecrã tátil capacitivo.
- Escolhe o **E1004** para um ecrã Spectra 6 a cores bastante maior.

Para comparar o tamanho do ecrã, cor, suporte tátil, comportamento de atualização, bateria e compatibilidade de software, consulta a [comparação reTerminal E Series do Embedded Nerd](/seeed-reterminal-e-series-comparison/).

## Onde comprar

Consulta a página oficial da Seeed Studio para verificar o preço atual, stock, destino de envio e conteúdo da embalagem.

[Comprar o reTerminal E1002 na Seeed Studio](/go/hardware/seeed-reterminal-e1002/)

## Explora os restantes modelos reTerminal E Series

- [reTerminal E1001](/pt/products/seeed-reterminal-e1001/) — ePaper monocromático de 7,5 polegadas com atualização parcial.
- [reTerminal E1003](/products/seeed-reterminal-e1003/) — ePaper monocromático de 10,3 polegadas com ecrã tátil capacitivo.
- [reTerminal E1004](/products/seeed-reterminal-e1004/) — ePaper Spectra 6 a cores de 13,3 polegadas.

Consulta a [comparação completa reTerminal E Series](/seeed-reterminal-e-series-comparison/) para escolher o modelo mais adequado ao teu projeto.
