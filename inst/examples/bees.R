library(EcoData)
library(lme4)

# random intercept, because there are three observations per hive
fit <- lmer(log(Spobee + 1) ~ Infection + scale(BeesN) + (1 | Hive), data = bees)
summary(fit)
