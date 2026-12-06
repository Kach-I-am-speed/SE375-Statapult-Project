library(ggplot2)
set.seed(22)

#--set up experiment

# Factors from Excel in original run order

hook <- c(3,3,3,3,4,4,4,4,3,3,3,3,4,4,4,3,
          3,4,3,4,3,4,3,4,4,3,3,4,4,4,4,3)

stop <- c(1,1,1,1,1,2,2,2,2,2,2,2,1,1,2,2,
          1,2,2,1,1,2,1,1,2,1,2,1,1,2,1,2)

projectile <- c(
  "smooth","Whiffled","smooth","smooth",
  "smooth","smooth","Whiffled","Whiffled",
  "Whiffled","Whiffled","smooth","Whiffled",
  "Whiffled","smooth","Whiffled","smooth",
  "smooth","Whiffled","smooth","Whiffled",
  "Whiffled","smooth","Whiffled","smooth",
  "smooth","Whiffled","smooth","Whiffled",
  "smooth","Whiffled","Whiffled","Whiffled"
)

# Create experimental design

exp_df <- data.frame(
  hook = factor(hook),
  stop = factor(stop),
  projectile = factor(projectile)
)

exp_df$run <- 1:nrow(exp_df)

#--observations from Excel (inches)

exp_df$obs <- c(
  25,37,27,25,18,33,50,38,
  50,51,43,45,28,17,45,36,
  25,39,39,33,36,43,35,17,
  34,36,53,28,17,44,27,58
)

print(exp_df)

#--analyze

# ANOVA without interactions

mod <- aov(obs ~ hook + stop + projectile,
           data = exp_df)
summary(mod)

# ANOVA with interactions

mod <- aov(obs ~ hook * stop * projectile,
           data = exp_df)
summary(mod)

#--build interaction plot

plot_df <- aggregate(
  obs ~ hook + stop + projectile,
  data = exp_df, FUN = mean
)

ggplot(plot_df, aes(x = hook, y = obs)) +
  geom_point(aes(color = projectile)) +
  geom_line(aes(group = projectile,
                color = projectile)) +
  facet_wrap(~ stop) +
  theme_minimal() +
  labs(x = "Hook Position",
       y = "Mean Distance (inches)")

#--linear regression

lm_mod <- lm(obs ~ hook * stop * projectile,
             data = exp_df)
summary(lm_mod)
