#---Lesson 20: Three Factor ANOVA
##################################################

# Import the dataset and load it into a dataframe

df <- data.frame(
  hook = c(3,3,3,3,4,4,4,4,3,3,3,3,4,4,4,3,
           3,4,3,4,3,4,3,4,4,3,3,4,4,4,4,3),
  
  stop = c(1,1,1,1,1,2,2,2,2,2,2,2,1,1,2,2,
           1,2,2,1,1,2,1,1,2,1,2,1,1,2,1,2),
  
  projectile = c(
    "smooth","whiffled","smooth","smooth",
    "smooth","smooth","whiffled","whiffled",
    "whiffled","whiffled","smooth","whiffled",
    "whiffled","smooth","whiffled","smooth",
    "smooth","whiffled","smooth","whiffled",
    "whiffled","smooth","whiffled","smooth",
    "smooth","whiffled","smooth","whiffled",
    "smooth","whiffled","whiffled","whiffled"
  ),
  
  obs = c(25,37,27,25,18,33,50,38,
          50,51,43,45,28,17,45,36,
          25,39,39,33,36,43,35,17,
          34,36,53,28,17,44,27,58)
)

# Ensure the factors are factors

df$hook <- factor(df$hook)
df$stop <- factor(df$stop)
df$projectile <- factor(df$projectile)

# Check number of replicates

with(df, table(hook, stop, projectile))

# Run ANOVA

mod <- aov(obs ~ hook + stop + projectile, 
           data = df)
summary(mod)
drop1(mod, test = "F")

# Check model adequacy

par(mfrow = c(2,2))
plot(mod)
par(mfrow = c(1,1))

# Run ANOVA with interaction

mod_int <- aov(obs ~ hook * stop * projectile, 
               data = df)
summary(mod_int)

# Compare models

anova(mod, mod_int)

# Check model adequacy with interaction

par(mfrow = c(2,2))
plot(mod_int)
par(mfrow = c(1,1))

# Check model adequacy numerically
# for model without interaction

shapiro.test(residuals(mod))

fligner.test(obs ~ interaction(hook, stop, projectile),
             data = df)

# Final analysis if interactions are not significant
# and model assumptions are satisfied

summary(mod)
drop1(mod, test = "F")

summary(aov(obs ~ hook * stop * projectile, data = df))
