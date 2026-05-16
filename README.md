# Analyse Socio-Économique Globale (Données Gapminder)

## Description du Projet

Ce projet propose une étude statistique et visuelle de l'évolution de plusieurs indicateurs clés (Richesse, Démographie et Énergie) à travers différents pays du globe de 1800 à nos jours. L'objectif est de mettre en évidence les grandes transitions économiques et démographiques mondiales en exploitant la puissance de la bibliothèque `ggplot2` sous R.

L'analyse se concentre principalement sur trois axes :

1. **La dynamique économique :** Évolution du PIB par habitant (`gdp_per_capita`).
2. **La croissance démographique :** Évolution de la population totale (`population`).
3. **La transition énergétique :** Analyse de la consommation d'électricité par habitant (`Electricity_consumption_per_capita`).

---

## 📁 Structure du Projet

Pour garantir la reproductibilité et la clarté du projet, les fichiers sont organisés comme suit :

```text
├── data/
│   └── gapminder-data.csv          # Jeu de données brutes (PIB, population, électricité...)
├── scripts/
│   └── mon_etude.R                 # Script R d'analyse et de génération des graphiques
├── .gitignore                      # Fichiers à exclure des commits Git (historiques R, PDFs)
└── README.md                       # Documentation du projet (ce fichier)
```
