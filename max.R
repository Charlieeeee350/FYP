# ----------------
# Filename: max.R
# ----------------
library("skewttest")

# Fetch command line arguments
myArgs <- commandArgs(trailingOnly = TRUE)
file_path <- myArgs[1]
# Do some conversion/calculation here
nums <- as.numeric(readLines(file_path))
# Generate 100 samples from, a gamma distribution
x <- list(nums)
x <- as.numeric(unlist(x))
output <- t.test(x, mu=0, alternative="greater")
# Write the result to output stream
cat(output$statistic,output$p.value)

