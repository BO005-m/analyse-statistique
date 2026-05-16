# ==============================================================
# Projet : Analyse Socio-Économique Globale (Gapminder)
# Description : Étude comparative du PIB, de la population et de la consommation d'électricité entre différents pays.
# ==============================================================

# ---- 1. Préparation de l'environnement & Packages ----

if (!require("ggplot2")) install.packages("ggplot2", repos = "https://cloud.r-project.org")
if (!require("viridis")) install.packages("viridis", repos = "https://cloud.r-project.org")

library(ggplot2)
library(viridis)
print("----------------- Début de l'analyse ------------------")

# ---- 2. Chargement et vérification des données ----
data_path <- "data\\gapminder-data.csv"

if (!file.exists(data_path)) {
    stop("Erreur : Le fichier 'gapminder-data.csv' est introuvable. Vérifiez votre dossier de travail.")
}

df <- read.csv(data_path, header = TRUE, sep = ",")

# Création automatique du dossier 'plots' s'il n'existe pas encore
if (!dir.exists("plots")) {
    dir.create("plots")
    print("Dossier 'plots' créé avec succès.")
}

# Aperçu de la structure des données
print("Structure du jeu de données :")
str(df)

# Extraction et affichage des pays uniques
les_pays <- unique(df$Country)
print("Pays inclus dans l'étude :")
print(les_pays)


# ============================================================
# ---- 3. ANALYSE 1 : Richesse Générale (gdp_per_capita) ----
# ============================================================

# Graphique 1 : Distribution globale du PIB par pays
p1 <- ggplot(df, aes(x = Country, y = gdp_per_capita, fill = Country)) +
    geom_boxplot(alpha = 0.7, show.legend = FALSE) +
    scale_fill_viridis_d(option = "plasma") +
    theme_minimal() +
    labs(
        title = "Distribution du PIB par habitant par pays",
        x = "Pays",
        y = "PIB par habitant (USD)"
    ) +
    theme(axis.text.x = element_text(angle = 45, hjust = 1))

print(p1)
ggsave("plots/01_pib_distribution_boxplot.png", plot = p1, width = 8, height = 6, dpi = 300)
# Graphique 2 : Évolution temporelle comparée du PIB
p2 <- ggplot(df, aes(x = Year, y = gdp_per_capita, color = Country)) +
    geom_line(linewidth = 1) +
    scale_color_viridis_d(option = "turbo") +
    theme_minimal() +
    labs(
        title = "Évolution du PIB par habitant (1800 - Présent)",
        x = "Année",
        y = "PIB par habitant (USD)",
        color = "Pays"
    )

print(p2)
ggsave("plots/02_pib_evolution_line.png", plot = p2, width = 8, height = 6, dpi = 300)
# Graphique 3 : Évolution du PIB par habitant - Vue séparée (Faceting)
p3 <- ggplot(df, aes(x = Year, y = gdp_per_capita, fill = Country)) +
    geom_area(alpha = 0.6, show.legend = FALSE) +
    scale_fill_viridis_d(option = "turbo") +
    facet_wrap(~Country, scales = "free_y") +
    theme_light() +
    labs(
        title = "Tendances individuelles du PIB par habitant",
        subtitle = "Échelles adaptées par pays pour observer la dynamique interne",
        x = "Année",
        y = "PIB par habitant (USD)"
    )

print(p3)
ggsave("plots/03_pib_evolution_facet.png", plot = p3, width = 10, height = 7, dpi = 300)

# ============================================================
# ---- 4. ANALYSE 2 : Dynamique Démographique (population) ----
# ============================================================

# Graphique 4 : Évolution temporelle comparée de la population
p4 <- ggplot(df, aes(x = Year, y = population, color = Country)) +
    geom_line(linewidth = 1) +
    scale_color_viridis_d(option = "turbo") +
    theme_minimal() +
    labs(
        title = "Croissance démographique mondiale",
        x = "Année",
        y = "Population totale",
        color = "Pays"
    )

print(p4)
ggsave("plots/04_population_evolution_line.png", plot = p4, width = 8, height = 6, dpi = 300)

# Graphique 5 : Évolution de la population - Vue séparée (Faceting)
p5 <- ggplot(df, aes(x = Year, y = population, fill = Country)) +
    geom_area(alpha = 0.6, show.legend = FALSE) +
    scale_fill_viridis_d(option = "turbo") +
    facet_wrap(~Country, scales = "free_y") +
    theme_light() +
    labs(
        title = "Trajectoires de croissance démographique par pays",
        subtitle = "Échelles libres pour visualiser les pays à faible/forte population",
        x = "Année",
        y = "Population"
    )

print(p5)
ggsave("plots/05_population_evolution_facet.png", plot = p5, width = 10, height = 7, dpi = 300)

# ============================================================
# ---- 5. ANALYSE 3 : Transition Énergétique (Electricity consumption) ----
# ============================================================

# Graphique 6 : Évolution de la consommation d'électricité par habitant
p6 <- ggplot(df, aes(x = Year, y = Electricity_consumption_per_capita, color = Country)) +
    geom_line(linewidth = 1, na.rm = TRUE) +
    scale_color_viridis_d(option = "turbo") +
    theme_minimal() +
    labs(
        title = "Consommation d'électricité par habitant au fil du temps",
        x = "Année",
        y = "Consommation (kWh / habitant)",
        color = "Pays"
    )

print(p6)
ggsave("plots/06_electricite_consumption_line.png", plot = p6, width = 8, height = 6, dpi = 300)

# Graphique 7 : Consommation électrique - Vue séparée (Faceting)
p7 <- ggplot(df, aes(x = Year, y = Electricity_consumption_per_capita, fill = Country)) +
    geom_area(alpha = 0.6, show.legend = FALSE, na.rm = TRUE) +
    scale_fill_viridis_d(option = "turbo") +
    facet_wrap(~Country, scales = "free_y") +
    theme_light() +
    labs(
        title = "Profils de consommation électrique par pays",
        x = "Année",
        y = "Consommation (kWh / habitant)"
    )

print(p7)
ggsave("plots/07_electricite_consumption_facet.png", plot = p7, width = 10, height = 7, dpi = 300)

print("--------------------- Fin de l'analyse avec succès ---------------------")
