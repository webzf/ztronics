---
layout: product
lang: fr
locale: fr-FR
toc_label: Sommaire
internal_links: true
page_id: product-seeed-reterminal-e1001
translation_id: seeed-reterminal-e1001
available_languages: [en, de, es, fr, it, nl, pl, pt]
english_url: /products/seeed-reterminal-e1001/
title: "Seeed Studio reTerminal E1001 : écran ePaper monochrome de 7,5 pouces"
product_verdict: "Un terminal ePaper monochrome de 7,5 pouces pratique pour les tableaux de bord basse consommation et les panneaux d’information. Le rafraîchissement partiel le rend plus réactif que le modèle couleur E1002, mais les quatre niveaux de gris et l’absence de tactile limitent les usages interactifs."
editorial_review:
  rating: 8.6
  best_rating: 10
  worst_rating: 1
  author: "Embedded Nerd"
  summary: "Le reTerminal E1001 associe une dalle ePaper monochrome de 7,5 pouces et 800 × 480 pixels à un ESP32-S3, 8 Mo de PSRAM, 32 Mo de Flash, au Wi-Fi, au Bluetooth et à une batterie de 2000 mAh. Le rafraîchissement partiel est son principal avantage pour les tableaux d’état et les tableaux de bord Home Assistant mis à jour périodiquement. Son affichage monochrome est pratique, mais il ne possède pas d’écran tactile capacitif et ne propose que quatre niveaux de gris."
  methodology: "Cette évaluation éditoriale s’appuie sur les caractéristiques publiées par Seeed Studio, la documentation du produit et les ressources ESPHome/Arduino. Embedded Nerd n’a pas testé physiquement le E1001. La note reflète les capacités matérielles documentées, les ressources d’intégration et les limites annoncées, et non des mesures en laboratoire ou des essais de batterie à long terme."
  pros:
    - "Écran ePaper monochrome de 7,5 pouces et 800 × 480 adapté aux panneaux d’information lisibles"
    - "Le rafraîchissement partiel permet des mises à jour plus rapides que sur les modèles couleur E1002 et E1004"
    - "ESP32-S3, 32 Mo de Flash, 8 Mo de PSRAM, Wi-Fi et Bluetooth dans un terminal intégré"
    - "Seeed fournit une documentation ESPHome et Arduino pour la série E"
  cons:
    - "Pas d’écran tactile capacitif : ce n’est pas un panneau de commande tactile direct"
    - "Quatre niveaux de gris offrent moins de nuances que les 16 niveaux du E1003"
    - "L’autonomie annoncée jusqu’à trois mois pour la batterie de 2000 mAh est une estimation du fabricant"
    - "La dalle de 7,5 pouces peut être limitée pour les tableaux de bord denses"
seo_title: "Seeed reTerminal E1001 : ePaper monochrome et ESPHome"
seo_description: "Écran ePaper monochrome de 7,5 pouces avec ESP32-S3, rafraîchissement partiel et faible consommation. Caractéristiques, ESPHome et idées de projets."
product_id: seeed-reterminal-e1001
category: Displays
manufacturer: "Seeed Studio"
image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/24.jpg"
alt: "Seeed Studio reTerminal E1001 avec écran ePaper monochrome de 7,5 pouces"
excerpt: "Terminal ePaper monochrome ESP32-S3 de 7,5 pouces avec quatre niveaux de gris et rafraîchissement partiel pour panneaux d’information, calendriers et tableaux de bord basse consommation."
description: "Terminal ePaper monochrome ESP32-S3 de 7,5 pouces avec quatre niveaux de gris, rafraîchissement partiel et fonctionnement basse consommation pour les écrans d’information."
permalink: /fr/products/seeed-reterminal-e1001/
header:
  og_image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/24.jpg"
  og_image_alt: "Seeed Studio reTerminal E1001 avec écran ePaper monochrome de 7,5 pouces"
  teaser: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/24.jpg"
categories: [Displays, ESP32, ESP32-S3, ePaper, Home Assistant]
tags: [Seeed Studio, reTerminal E Series, ESP32-S3, ePaper, ESPHome, Home Assistant]
specifications:
  - name: Processeur
    value: "ESP32-S3 avec 8 Mo de PSRAM"
  - name: Écran
    value: "ePaper monochrome de 7,5 pouces"
  - name: Résolution
    value: "800 × 480"
  - name: Niveaux de gris
    value: "4 niveaux"
  - name: Rafraîchissement
    value: "Rafraîchissement partiel ; environ 2 à 5 secondes"
  - name: Flash
    value: "32 Mo"
  - name: Sans fil
    value: "Wi-Fi 2,4 GHz et Bluetooth 5.0"
  - name: Batterie
    value: "2000 mAh ; jusqu’à 3 mois annoncés par Seeed"
links:
  - title: "Page produit Seeed Studio reTerminal E1001"
    icon: "fas fa-store"
    description: "Fiche officielle, prix actuel, disponibilité et contenu du colis."
    url: "https://www.seeedstudio.com/reTerminal-E1001-p-6534.html"
  - title: "Documentation reTerminal E Series"
    icon: "fas fa-book"
    description: "Documentation officielle du matériel et des logiciels de la série E."
    url: "https://wiki.seeedstudio.com/reterminal_e10xx_main_page/"
related: [seeed-reterminal-e1002, seeed-reterminal-e1003, seeed-reterminal-e1004]
---
Le **Seeed Studio reTerminal E1001** est un terminal ePaper monochrome de 7,5 pouces conçu pour afficher des informations de façon permanente tout en consommant peu d’énergie. Son écran de 800 × 480 pixels, ses quatre niveaux de gris et son ESP32-S3 en font une solution pratique pour les calendriers, les états d’une pièce, les rappels et les tableaux de bord Home Assistant mis à jour périodiquement.

Sa caractéristique principale est le **rafraîchissement partiel**. Contrairement au E1002 couleur, qui actualise uniquement l’écran entier, le E1001 peut mettre à jour des zones précises. Il convient donc mieux aux textes et aux valeurs d’état qui évoluent. Il reste toutefois un écran ePaper, et non un écran conventionnel à fréquence élevée : il est conçu pour des mises à jour ponctuelles, pas pour l’animation ou l’interaction continue.

## Ce que permet l’écran monochrome de 7,5 pouces

Le E1001 utilise une dalle monochrome de 7,5 pouces, d’une résolution de 800 × 480 pixels et offrant quatre niveaux de gris. Cette combinaison privilégie le texte lisible, les icônes simples, les horaires et les informations d’état plutôt que les photographies détaillées ou les interfaces reposant sur la couleur.

Les projets typiques comprennent des tableaux de bord Home Assistant affichant températures, états de portes ou consommation énergétique, des calendriers et plannings quotidiens, des informations pour les pièces et les lieux de travail, ainsi que des panneaux d’information basse consommation. Les quatre niveaux de gris imposent une contrainte de conception : utilisez le contraste, la typographie, l’espacement et des symboles simples plutôt que la couleur ou des nuances subtiles.

## Rafraîchissement partiel et comportement des mises à jour

Seeed indique un temps de rafraîchissement approximatif de 2 à 5 secondes pour le E1001. Le rafraîchissement partiel constitue son principal avantage pratique face au E1002 : un projet peut actualiser les zones qui changent sans effectuer le même cycle complet que sur l’écran couleur.

Cela ne signifie pas que chaque mise à jour prend exactement 2 à 5 secondes. Le comportement réel dépend du contenu affiché, du firmware, du mode de mise à jour et de l’implémentation. Concevez l’interface pour des changements d’état occasionnels, et non pour des animations rapides ou de la vidéo.

Choisissez le E1001 lorsque la lisibilité monochrome et des mises à jour plus rapides comptent davantage que la couleur. Pour des photos couleur ou des avis visuels avec des mises à jour complètes plus lentes, envisagez le [reTerminal E1002](/fr/products/seeed-reterminal-e1002/).

## Configuration ESPHome du E1001

Le E1001 peut être intégré à Home Assistant via ESPHome. Le Firmware Hub E-Series de Seeed et son guide ESPHome fournissent les ressources de configuration propres au modèle. Une procédure pratique :

1. Ouvrez la [documentation reTerminal E Series](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/) et sélectionnez le parcours E1001.
2. Utilisez les options de firmware et de configuration documentées, ainsi que les fonctions embarquées nécessaires au projet.
3. Ajoutez la configuration générée ou adaptée au tableau de bord ESPHome de Home Assistant.
4. Commencez par une mise en page simple et un intervalle de mise à jour prudent.

Le E1001 **ne possède pas d’écran tactile capacitif**. Concevez son interface comme un écran d’information et utilisez uniquement les commandes et périphériques embarqués pris en charge par le firmware choisi. Consultez le guide Seeed actuel avant le flashage pour vérifier les exigences et les changements de configuration.

Ressources du fabricant :
- [Firmware Hub et présentation de la reTerminal E Series](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/)
- [Guide officiel ESPHome pour l’écran](https://wiki.seeedstudio.com/reterminal_e10xx_esphome/)
- [Guide ESPHome des périphériques, de la batterie et de la basse consommation](https://wiki.seeedstudio.com/reterminal_e10xx_with_esphome_advanced/)
- [Guide Arduino de Seeed Studio](https://wiki.seeedstudio.com/reterminal_e10xx_with_arduino/)

## Batterie et limites pratiques

Le E1001 intègre une batterie de 2000 mAh. Seeed annonce jusqu’à trois mois d’autonomie, mais il s’agit d’une estimation du fabricant et non d’une durée garantie. La fréquence des rafraîchissements, l’activité Wi-Fi, le firmware, l’utilisation des périphériques et les conditions de fonctionnement influencent la consommation réelle.

À prendre en compte :
- **Monochrome uniquement :** la dalle propose quatre niveaux de gris, sans couleur.
- **Pas de tactile capacitif :** l’interface ne peut pas être commandée directement en touchant l’écran.
- **Vitesse de mise à jour modérée :** le rafraîchissement partiel convient aux changements d’état, mais pas aux animations.
- **Densité du tableau de bord :** la dalle de 7,5 pouces et 800 × 480 pixels peut être limitée avec de nombreux petits widgets ou de longs libellés.
- **Autonomie variable :** les communications sans fil et les mises à jour fréquentes peuvent réduire sensiblement la durée de fonctionnement.

## Le reTerminal E1001 convient-il à votre projet ?

Le E1001 est un bon candidat lorsqu’un écran d’information compact, lisible et basse consommation avec rafraîchissement partiel est recherché. Il convient particulièrement aux tableaux de bord riches en texte, calendriers, rappels et panneaux d’état qui changent périodiquement.

Choisissez un autre modèle si vos besoins diffèrent :
- **E1002 :** écran couleur Spectra 6 compact pour les contenus qui changent peu souvent.
- **E1003 :** écran monochrome plus grand et de plus haute résolution avec tactile capacitif.
- **E1004 :** écran couleur beaucoup plus grand.

Le [comparatif Embedded Nerd de la reTerminal E Series](/fr/seeed-reterminal-e-series-comparison/) compare la taille, la couleur, le tactile, le rafraîchissement, la batterie et la compatibilité logicielle.

## Où acheter

Consultez la fiche officielle Seeed Studio pour connaître le prix actuel, le stock, la destination d’expédition et le contenu du colis.

[Acheter le reTerminal E1001 chez Seeed Studio](/go/hardware/seeed-reterminal-e1001/)

## Découvrir les autres modèles reTerminal E Series

- [reTerminal E1002](/fr/products/seeed-reterminal-e1002/) — ePaper couleur Spectra 6 de 7,3 pouces.
- [reTerminal E1003](/fr/products/seeed-reterminal-e1003/) — ePaper monochrome de 10,3 pouces avec écran tactile capacitif.
- [reTerminal E1004](/fr/products/seeed-reterminal-e1004/) — ePaper couleur Spectra 6 de 13,3 pouces.

Consultez le [comparatif complet reTerminal E Series](/fr/seeed-reterminal-e-series-comparison/) pour choisir le modèle adapté à votre projet.
