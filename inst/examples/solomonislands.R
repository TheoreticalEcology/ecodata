head(solomonislands)

# species-area relationship
plot(Species ~ log10(Area), data = solomonislands)
plot(Species ~ Distance, data = solomonislands)

fit <- MASS::glm.nb(Species ~ log10(Area) + Distance, data = solomonislands)
summary(fit)

library(DHARMa)
res <- simulateResiduals(fit)
plot(res)
