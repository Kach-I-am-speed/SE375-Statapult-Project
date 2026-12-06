qqnorm(residuals(mod),
       main = "Normal Q-Q Plot",
       pch = 19)

qqline(residuals(mod), col = "red", lwd = 2)