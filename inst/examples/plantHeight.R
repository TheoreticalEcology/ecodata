plot(loght ~ temp, data = plantHeight)

fit <- lm(loght ~ temp, data = plantHeight)
summary(fit)

# adjusted for the growth form
fit2 <- lm(loght ~ temp + growthform, data = plantHeight)
summary(fit2)
