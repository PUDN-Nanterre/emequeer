# Génère les qrcode


library(tidyverse)
library(qrcode)
library(readxl)


# liste d'url contacts publics

Seeds <- "Z:/Contacts_261219.xlsx"
url_list <- read_excel(Seeds) |> 
  select(Seed)


for (i in seq_len(nrow(url_list))) {
  
  url  <- paste0("https://enquete.univ-paris1.fr/EMEQUEER?lang=fr&Seed",url_list$Seed[i])
  seed <- url_list$Seed[i]
  
  png(
    filename = paste0("QRCodes/", seed, ".png"),
    width    = 300,
    height   = 340,      # un peu plus haut pour laisser la place au texte
    res      = 96
  )
  
  par(mar = c(3, 0, 0, 0))          # marge en bas pour la phrase
  
  qr_code(url) |> plot()
  
  mtext("invitation à l'enquête EMEQUEER", side = 1, line = 1, cex = 0.8, font = 2)
  
  dev.off()
}


# liste invitations enquêtés

for (i in seq_len(3000)) {
  
  url  <- "https://enquete.univ-paris1.fr/EMEQUEER?lang=fr&Seed=guest"
  seed <- 3*i
  
  png(
    filename = paste0("QRCodes/guest", seed, ".png"),
    width    = 300,
    height   = 340,      # un peu plus haut pour laisser la place au texte
    res      = 96
  )
  
  par(mar = c(3, 0, 0, 0))          # marge en bas pour la phrase
  
  qr_code(url) |> plot()
  
  mtext("invitation à l'enquête EMEQUEER", side = 1, line = 1, cex = 0.8, font = 2)
  
  dev.off()
}


