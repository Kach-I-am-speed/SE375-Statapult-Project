boxplot(obs ~ hook:stop:projectile,
        data = df,
        main = "Distance by Factor Combination",
        xlab = "Hook : Stop : Projectile",
        ylab = "Distance (inches)",
        col = "lightblue",
        las = 2,
        cex.axis = 0.7)