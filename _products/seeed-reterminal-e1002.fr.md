---
layout: product
lang: fr
locale: fr-FR
toc_label: Sommaire
internal_links: true
page_id: product-seeed-reterminal-e1002
translation_id: seeed-reterminal-e1002
available_languages: [en, de, es, fr, it, nl, pl, pt]
english_url: /products/seeed-reterminal-e1002/
title: "Seeed Studio reTerminal E1002 : écran ePaper couleur Spectra 6 de 7,3 pouces"
product_verdict: "Un terminal ePaper couleur compact pour les illustrations, les avis et les tableaux de bord mis à jour occasionnellement. Spectra 6 est son principal atout, mais le rafraîchissement complet uniquement et l’absence de tactile le rendent moins adapté aux tableaux de bord interactifs ou fréquemment actualisés."
editorial_review:
  rating: 8.3
  best_rating: 10
  worst_rating: 1
  author: "Embedded Nerd"
  summary: "Le reTerminal E1002 apporte un écran E Ink Spectra 6 couleur de 7,3 pouces et 800 × 480 pixels à une plateforme ESP32-S3 avec 8 Mo de PSRAM, 32 Mo de Flash, une connectivité sans fil et une batterie de 2000 mAh. Il convient aux panneaux d’information couleur et aux affichages de type cadre photo. Son cycle de rafraîchissement complet est beaucoup plus lent que celui des modèles monochromes à rafraîchissement partiel ; le contenu doit donc changer peu souvent."
  methodology: "Cette évaluation éditoriale s’appuie sur les caractéristiques publiées par Seeed Studio, la documentation du produit et les ressources ESPHome/Arduino. Embedded Nerd n’a pas testé physiquement le E1002. La note reflète les capacités matérielles documentées, l’intérêt de l’écran couleur, les ressources d’intégration et les limites de rafraîchissement, et non des mesures en laboratoire ou des essais de batterie à long terme."
  pros:
    - "Dalle E Ink Spectra 6 de 7,3 pouces avec affichage couleur"
    - "ESP32-S3 avec 8 Mo de PSRAM et 32 Mo de Flash"
    - "Batterie intégrée et connectivité sans fil pour les projets basse consommation"
    - "Adapté aux cadres photo, avis visuels et tableaux de bord mis à jour peu fréquemment"
  cons:
    - "Pas de rafraîchissement partiel ; les mises à jour complètes prennent environ 15 à 20 secondes selon Seeed"
    - "Pas d’écran tactile capacitif pour une interaction directe"
    - "Le rafraîchissement ePaper couleur ne convient pas aux animations ni aux tableaux de bord changeant rapidement"
    - "L’autonomie annoncée jusqu’à trois mois est une estimation du fabricant, pas une durée garantie"
seo_title: "Seeed reTerminal E1002 : ePaper couleur Spectra 6"
seo_description: "Écran ePaper couleur Spectra 6 de 7,3 pouces, matériel ESP32-S3, limites de rafraîchissement, configuration ESPHome et idées de projets E1002."
product_id: seeed-reterminal-e1002
category: Displays
manufacturer: "Seeed Studio"
image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/25.jpg"
alt: "Seeed Studio reTerminal E1002 avec écran ePaper couleur Spectra 6 de 7,3 pouces"
excerpt: "Terminal ePaper ESP32-S3 Spectra 6 couleur de 7,3 pouces pour cadres photo, avis visuels et tableaux de bord mis à jour occasionnellement."
description: "Terminal ePaper ESP32-S3 Spectra 6 couleur de 7,3 pouces pour cadres photo, avis et tableaux de bord avec des mises à jour peu fréquentes."
permalink: /fr/products/seeed-reterminal-e1002/
header:
  og_image: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/25.jpg"
  og_image_alt: "Seeed Studio reTerminal E1002 avec écran ePaper couleur Spectra 6 de 7,3 pouces"
  teaser: "https://files.seeedstudio.com/wiki/reterminal_e10xx/img/25.jpg"
categories: [Displays, ESP32, ESP32-S3, ePaper, Home Assistant]
tags: [Seeed Studio, reTerminal E Series, ESP32-S3, ePaper, ESPHome, Home Assistant]
specifications:
  - name: Processeur
    value: "ESP32-S3 avec 8 Mo de PSRAM"
  - name: Écran
    value: "ePaper couleur E Ink Spectra 6 de 7,3 pouces"
  - name: Résolution
    value: "800 × 480"
  - name: Rafraîchissement
    value: "Rafraîchissement complet uniquement ; environ 15 à 20 secondes"
  - name: Flash
    value: "32 Mo"
  - name: Sans fil
    value: "Wi-Fi 2,4 GHz et Bluetooth 5.0"
  - name: Batterie
    value: "2000 mAh ; jusqu’à 3 mois annoncés par Seeed"
links:
  - title: "Page produit Seeed Studio reTerminal E1002"
    icon: "fas fa-store"
    description: "Fiche officielle, prix actuel, disponibilité et contenu du colis."
    url: "https://www.seeedstudio.com/reTerminal-E1002-p-6533.html"
  - title: "Documentation reTerminal E Series"
    icon: "fas fa-book"
    description: "Documentation officielle du matériel et des logiciels de la série E."
    url: "https://wiki.seeedstudio.com/reterminal_e10xx_main_page/"
related: [seeed-reterminal-e1001, seeed-reterminal-e1003, seeed-reterminal-e1004]
---
Le **Seeed Studio reTerminal E1002** est un terminal ePaper couleur de 7,3 pouces basé sur l’ESP32-S3. Sa dalle E Ink Spectra 6 est la principale raison de choisir ce modèle : elle peut afficher des photos couleur, des illustrations, des recettes, des avis visuels et des tableaux de bord où la couleur facilite la lecture des informations.

Le compromis principal concerne le rafraîchissement. Le E1002 prend en charge **uniquement le rafraîchissement complet de l’écran** et ne propose pas de rafraîchissement partiel. Seeed indique un temps approximatif de 15 à 20 secondes par mise à jour. Ce modèle convient donc mieux aux contenus qui changent occasionnellement qu’aux panneaux d’état évoluant rapidement ou aux interfaces interactives.

## Ce que signifie la couleur Spectra 6 en pratique

Le E1002 utilise un écran E Ink Spectra 6 de 7,3 pouces avec une résolution de 800 × 480 pixels. Par rapport à une dalle monochrome à quatre niveaux de gris, la couleur offre davantage de possibilités visuelles : photos, illustrations, recettes, avis et mises en page qui distinguent les catégories par la couleur.

Il vaut mieux considérer le E1002 comme un support visuel basse consommation plutôt que comme une tablette ou un moniteur classique. L’ePaper couleur convient aux images et aux informations qui peuvent rester affichées un certain temps ; il n’est pas conçu pour la vidéo, l’animation ou les retours rapides.

Idées de projets :
- **Cadre photo numérique :** faire défiler des photos ou des illustrations à intervalles planifiés.
- **Panneau d’information visuel :** afficher annonces, menus, rappels ou informations événementielles.
- **Recettes et fiches pratiques :** distinguer les ingrédients, étapes et avertissements par la couleur.
- **Tableaux de bord actualisés occasionnellement :** présenter des résumés quotidiens, des horaires ou des informations énergétiques.
- **Affichages pédagogiques :** présenter schémas, cartes et contenus visuels sans rétroéclairage permanent.

## Rafraîchissement complet et conception de l’interface

Seeed indique un temps approximatif de 15 à 20 secondes pour le rafraîchissement complet du E1002. La dalle ne prend pas en charge le rafraîchissement partiel ; même la modification d’une seule valeur entraîne donc la mise à jour de tout l’écran.

Cela a plusieurs conséquences pour la conception :
- Regroupez les informations sur des écrans stables plutôt que de modifier constamment les widgets.
- Évitez les interfaces qui supposent un retour visuel immédiat après chaque interaction.
- Planifiez les mises à jour autour de changements utiles, comme un nouvel avis, une image ou un résumé quotidien.
- Évitez les animations et les compteurs qui changent rapidement.
- Tenez compte du cycle de rafraîchissement pour décider à quelle fréquence Home Assistant ou une autre source doit envoyer du contenu.

Le comportement réel dépend du contenu, du firmware et de l’implémentation. La valeur publiée sert de référence de planification, pas de garantie du temps total de mise à jour.

Si des mises à jour plus rapides et la lisibilité monochrome comptent davantage que la couleur, envisagez le [reTerminal E1001](/fr/products/seeed-reterminal-e1001/). Pour une surface couleur plus grande, comparez le [reTerminal E1004](/fr/products/seeed-reterminal-e1004/).

## Configuration ESPHome du E1002

Seeed inclut le E1002 dans les ressources ESPHome de la reTerminal E Series. Il peut être connecté à Home Assistant via ESPHome, en sélectionnant le modèle dans le Firmware Hub de Seeed et en activant les fonctions embarquées nécessaires dans la configuration générée.

Procédure pratique :
1. Ouvrez la [documentation reTerminal E Series](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/).
2. Sélectionnez **reTerminal E1002** dans le parcours du Firmware Hub.
3. Activez uniquement les fonctions matérielles nécessaires au projet et générez la configuration correspondante.
4. Ajoutez-la au tableau de bord ESPHome de Home Assistant.
5. Testez d’abord un écran simple et essentiellement statique.

Le E1002 **ne possède pas d’écran tactile capacitif**. Prévoyez l’affichage d’informations et utilisez les commandes physiques ou périphériques pris en charge par le firmware choisi ; ne concevez pas le projet en supposant que l’écran peut être touché.

Avant le flashage, consultez les ressources Seeed à jour :
- [Firmware Hub et présentation de la reTerminal E Series](https://wiki.seeedstudio.com/reterminal_e10xx_main_page/)
- [Guide officiel ESPHome pour l’écran](https://wiki.seeedstudio.com/reterminal_e10xx_esphome/)
- [Guide ESPHome des périphériques, de la batterie et de la basse consommation](https://wiki.seeedstudio.com/reterminal_e10xx_with_esphome_advanced/)
- [Guide Arduino de Seeed Studio](https://wiki.seeedstudio.com/reterminal_e10xx_with_arduino/)

## Limites de la couleur et autonomie

Spectra 6 est la principale raison de choisir le E1002, mais l’ePaper couleur a des limites pratiques. L’écran ne reproduit ni la luminosité, ni la saturation, ni le mouvement d’un écran LCD ou OLED. Choisissez des images et des mises en page en tenant compte du rendu des couleurs et du rafraîchissement complet.

Le E1002 intègre une batterie de 2000 mAh. Seeed annonce jusqu’à trois mois d’autonomie, mais il ne s’agit pas d’une durée garantie. Les rafraîchissements complets fréquents, l’activité Wi-Fi, le firmware et l’utilisation des périphériques influencent la consommation. Un projet qui change souvent d’images ne doit pas supposer qu’il atteindra l’autonomie maximale annoncée.

Autres limites :
- **Pas de rafraîchissement partiel :** chaque changement nécessite une mise à jour complète.
- **Mises à jour visuelles lentes :** prévoyez le cycle annoncé de 15 à 20 secondes.
- **Pas de tactile capacitif :** l’écran n’est pas une surface de commande tactile.
- **Pas adapté à l’animation :** les changements fréquents d’images ne conviennent pas à cette dalle.
- **La couleur demande un contenu adapté :** elle est surtout utile pour les images, schémas et avis, pas nécessairement pour les panneaux d’état riches en texte.

## Le reTerminal E1002 convient-il à votre projet ?

Choisissez le E1002 lorsque la couleur améliore réellement les informations affichées et que le contenu peut rester à l’écran entre deux rafraîchissements complets. Il convient aux cadres photo, panneaux d’information visuels, écrans de recettes et tableaux de bord mis à jour occasionnellement.

Il est moins adapté aux projets qui nécessitent des changements fréquents, une entrée tactile directe ou une interaction rapide. Dans ces cas, un modèle monochrome à rafraîchissement partiel ou un écran tactile classique peut être préférable.

Autres modèles :
- **E1001 :** écran monochrome compact avec rafraîchissement partiel.
- **E1003 :** grand écran monochrome avec tactile capacitif et rafraîchissement partiel.
- **E1004 :** écran couleur Spectra 6 beaucoup plus grand.

Le [comparatif Embedded Nerd de la reTerminal E Series](/fr/seeed-reterminal-e-series-comparison/) compare la taille, la couleur, le tactile, le rafraîchissement, la batterie et la compatibilité logicielle.

## Où acheter

Consultez la fiche officielle Seeed Studio pour connaître le prix actuel, le stock, la destination d’expédition et le contenu du colis.

[Acheter le reTerminal E1002 chez Seeed Studio](/go/hardware/seeed-reterminal-e1002/)

## Découvrir les autres modèles reTerminal E Series

- [reTerminal E1001](/fr/products/seeed-reterminal-e1001/) — ePaper monochrome de 7,5 pouces avec rafraîchissement partiel.
- [reTerminal E1003](/fr/products/seeed-reterminal-e1003/) — ePaper monochrome de 10,3 pouces avec écran tactile capacitif.
- [reTerminal E1004](/fr/products/seeed-reterminal-e1004/) — ePaper couleur Spectra 6 de 13,3 pouces.

Consultez le [comparatif complet reTerminal E Series](/fr/seeed-reterminal-e-series-comparison/) pour choisir le modèle adapté à votre projet.
