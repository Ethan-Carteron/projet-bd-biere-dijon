# Description Fonctionnelle — Barathon Dijon

## Contexte
Le projet consiste à modéliser une base de donnée référençant des bars à Dijon, permettant aux utilisateurs de connaître les bières servies, leurs prix selon le format (demi, pinte), et de localiser les établissements par quartier.

## Entités Principales

- **Quartier** : Zone géographique de Dijon (ex: République, Antiquaires). Un quartier appartient à une commune.
- **Bar** : Établissement physique situé à une adresse précise et rattaché à un unique quartier.
- **Bière** : Boisson caractérisée par son type (IPA, Blonde...), son degré d'alcool et sa catégorie (Forte, Classique...).

## Relations et Règles de Gestion

- **Localisation** : Un bar est situé dans un seul quartier. Un quartier peut contenir **plusieurs** bars.
- **Carte bières** :
    - Un bar propose **plusieurs** bières.
    - Une même bière peut être vendue dans **plusieurs** bars.
    - Il s'agit d'une relation "Many-to-Many" porteuse de données (le prix).
- **Prix** :
    - Le prix d'une bière dépend du bar et du format (ex: 25cl vs 50cl).
    - Un bar ne peut pas avoir deux prix différents pour la même bière et le même format.

## Attributs Clés
- **Prix** : Doit toujours être positif.
- **Format** : 25cl, 50cl, 33cl pour faciliter les comparaisons.
- **Degré** : Stocké en numérique pour permettre de filtrer les bières fortes.