# ----------------
# Filename: max.R
# ----------------
options(repos = c(CRAN = "https://mirrors.tuna.tsinghua.edu.cn/CRAN/"))

# 安装并加载包
install.packages("sn")
library(sn, exclude = "sd")

# Fetch command line arguments
myArgs <- commandArgs(trailingOnly = TRUE)
# Do some conversion/calculation here
nums = as.numeric(myArgs)
# Generate 100 samples from, a gamma distribution
x <- list(nums)
x <- as.numeric(unlist(x))
output <- t.test(x, mu=0, alternative="greater")
# Write the result to output stream
cat(output$statistic,output$p.value)




