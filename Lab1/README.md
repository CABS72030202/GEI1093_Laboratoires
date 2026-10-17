# Lab 1 – Contrôle de vitesse d'un moteur DC

Implémentation d'un contrôleur embarqué sur microcontrôleur pour réguler la vitesse
d'un moteur DC, dans le cadre du cours de conception des systèmes en temps réel.

## Fonctionnalités
- Mesure de vitesse par encodeur en quadrature et minuteries matérielles
- Réception des consignes de vitesse par UART
- Régulateur PID discret à période d'échantillonnage fixe (exécution déterministe)
- Étude de l'effet de la fréquence d'échantillonnage sur la précision et la stabilité
- Mesure du courant moteur avec un INA219B (I2C)
- Détection de surintensité avec un seuil configurable

## Équipe
- Yohan Lefebvre
- Sébastien Cabana