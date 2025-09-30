#!/usr/bin/env r
#
# A downloader for Quarto
#
# Copyright (C) 2021-2025  Dirk Eddelbuettel
#
# Released under GPL (>= 2)
#
# Borrowed with love from repository eddelbuettel/ppa-rstudio

url <- "https://api.github.com/repos/quarto-dev/quarto-cli/releases/latest"
res <- jsonlite::fromJSON(url)
files <- res$assets[, "browser_download_url"]
deb <- files[grepl("amd64\\.deb$", files)]
tgt <- basename(deb)
if (!file.exists(tgt)) download.file(deb, tgt, quiet=TRUE)
#cat("Downloaded '", deb, "' as '", tgt, "'\n", sep="")
bin <- "quarto.deb"
if (file.exists(bin)) file.remove(bin)
file.symlink(tgt, bin)
