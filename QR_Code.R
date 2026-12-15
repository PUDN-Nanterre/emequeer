# Génère les qrcode


library(tidyverse)
library(qrcode)
library(readxl)


# liste d'url 

Seeds <- "Z:/Contacts.xlsx"
url_list <- read_excel(Seeds) |> 
  select(Seed, url_Seed) |> 
  rename(url = url_Seed)


for(i in 1:length(url_list$url)){
  
  # url a afficher par le qrcode (graine)
  
  # i <- 1
  url <- url_list$url[i]
  seed <- url_list$Seed[i]
  
  # ----- ouvrir le device PNG ---------------------------------------
  png(
    filename = paste0("QRCodes/",seed, ".png"),   # ex. "ABC123.png"
    width    = 400,                  # largeur en pixels (ajustez à votre besoin)
    height   = 400,                  # hauteur en pixels
    res      = 96                    # résolution (dpi)
  )
  
  
  qr_code(url) |> plot()
  
  dev.off()  
}


# exemple de stockage sur gitlab : https://gitlab.huma-num.fr/bchauvel/test_img/-/raw/main/img/A01.png



