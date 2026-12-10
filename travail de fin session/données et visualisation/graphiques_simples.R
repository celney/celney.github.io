
library(ggplot2)

# Étape 1 : créer la base de données
medias <- data.frame(
  media = c("Le Dauphiné Libéré", "Sud Ouest", "Marianne", "France 24",
            "BFMTV", "Le Point", "Le Figaro Vox", "Le Figaro",
            "CNews", "Le Parisien"),
  orientation = c("Droite", "Centre", "Républicain", "Centre",
                  "Droite", "Droite", "Droite", "Droite",
                  "Extrême droite", "Sans ligne claire")
)

# Graphique 1 : orientation politique

graphique1 <- ggplot(medias, aes(x = orientation)) +
  geom_bar(fill = "steelblue") +
  labs(title = "Orientation politique des médias",
       x = "Orientation",
       y = "Nombre de médias")

print(graphique1)

# --------------------------------------------
# Étape 2 : nouvelle base = Nombre de registres de délégitimation par média

registres <- data.frame(
  media = c("Le Dauphiné Libéré", "Sud Ouest", "Marianne", "France 24",
            "BFMTV", "Le Point", "Le Figaro Vox", "Le Figaro",
            "CNews", "Le Parisien"),
  score = c(1, 2, 3, 1, 3, 2, 4, 3, 1, 3)
)

# --------------------------------------------
# Graphique 2 : score par média
# --------------------------------------------
graphique2 <- ggplot(registres, aes(x = media, y = score)) +
  geom_col(fill = "firebrick") +
  coord_flip() + 
  labs(title = "Nombre de registres de délégitimation par média",
       x = "Média",
       y = "Nombre de registres (sur 4)")





