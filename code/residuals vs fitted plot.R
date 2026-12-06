plot(fitted(mod), residuals(mod),
     main = "Residuals vs. Fitted",
     xlab = "Fitted Values",
     ylab = "Residuals",
     pch = 19)

abline(h = 0, col = "red", lty = 2)