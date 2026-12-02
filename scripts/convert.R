# Reads the Epi package's bdendo11.rda as distributed and writes it as CSV, changing no value.
# Factors are written as their labels, numbers as R writes them, a missing value as an empty cell.
# Usage: Rscript --vanilla scripts/convert.R source/bdendo11.rda data
args <- commandArgs(trailingOnly = TRUE); src <- args[1]; out <- args[2]
env <- new.env(); objs <- load(src, envir = env)
x <- get("bdendo11", envir = env)
cat("bdendo11:", nrow(x), "rows x", ncol(x), "columns\n")
for (col in names(x)) cat(sprintf("  %-9s %-8s missing %d\n", col, class(x[[col]])[1], sum(is.na(x[[col]]))))
write.csv(x, file.path(out, "bdendo11.csv"), row.names = FALSE, na = "")
