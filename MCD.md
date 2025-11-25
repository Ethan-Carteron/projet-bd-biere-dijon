# Modèle Conceptuel de Données (MCD)

## Dictionnaire des données
- **Quartier** : id, nom, commune
- **Bar** : id, nom, adresse, fk_quartier
- **Bière** : id, nom, type, degré, catégorie
- **Prix** : fk_bar, fk_bière, prix, format

## Cardinalités
- Un **Quartier** contient **0 à n** Bars.
- Un **Bar** est situé dans **1 à 1** Quartier.
- Un **Bar** vend **1 à n** Bières (via la table Prix).
- Une **Bière** est vendue par **0 à n** Bars (via la table Prix).


## Diagramme Mermaid

erDiagram

    QUARTIER {
        int id_quartier PK
        string quartier
        string commune
    }

    BAR {
        int id_bar PK
        string nom
        string adresse
        int id_quartier FK
    }

    BIERE {
        int id_biere PK
        string nom
        string biere_type
        numeric degre
        string categorie
    }

    PRIX {
        int id_bar FK "PK composite"
        int id_biere FK "PK composite"
        string format "PK composite"
        numeric prix
    }

    QUARTIER ||--o{ BAR : "se situe dans"
    BAR ||--|{ PRIX : "définit"
    BIERE ||--|{ PRIX : "coûte"