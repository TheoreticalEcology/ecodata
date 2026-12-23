str(arthritis)

# outcome per treatment
mosaicplot(Improved ~ Treatment, data = arthritis)

# binomial model: any improvement vs. none ------------------------
fit <- glm(Improved != "None" ~ Treatment + Sex + Age,
           family = binomial, data = arthritis)
summary(fit)

library(DHARMa)
res <- simulateResiduals(fit)
plot(res)

# proportional odds model for the ordered outcome -----------------
fit2 <- MASS::polr(Improved ~ Treatment + Sex + Age, data = arthritis, Hess = TRUE)
summary(fit2)
