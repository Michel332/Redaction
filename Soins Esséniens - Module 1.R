library(tidyverse)
repertoire <- "articles"
modification <- TRUE
all <- TRUE

file_lst <- dir(path = "articles", pattern = ".txt")

for (file in file_lst) {
  file_date <- file.info(paste0("articles/",file))$mtime
  document <- str_replace(file,".txt",".pdf")
  document_date <- file.info(paste0("articles/",document))$mtime
  if (is.na(document_date)) document_date <- file_date - 1
  if (document_date > file_date) {
    print(paste0(document," : à jour"))
    next
  }
  print(paste0(document," : compilation"))
  modification <- TRUE
  document <- str_remove(file,".txt")
  rmarkdown::render('Redaction.Rmd', 
                    output_file = paste(repertoire,'/',document,'.pdf',sep=""),
                    params = list(file = file))
}

if (modification & all) {
  document <- "Soins Esséniens - Module 1"
  print(paste0(document," : compilation"))
  rmarkdown::render('Redaction.Rmd', 
                    output_file = paste(repertoire,'/',Sys.Date(),"-",document,'.pdf',sep=""),
                    params = list(file = "all"))
}
