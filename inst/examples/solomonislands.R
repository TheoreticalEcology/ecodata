head(solomonislands)

# species-area relationship
plot(Species ~ log10(Area), data = solomonislands)
plot(Species ~ Distance, data = solomonislands)

# Distance = 0 is a code for islands that are not isolated (see details), so interpret its effect with care
fit <- MASS::glm.nb(Species ~ log10(Area) + Distance, data = solomonislands)
summary(fit)

library(DHARMa)
res <- simulateResiduals(fit)
plot(res)
