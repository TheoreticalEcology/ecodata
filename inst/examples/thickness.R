str(thickness)

plot(north ~ east, cex = thick / 40, data = thickness)

fit <- lm(thick ~ soil, data = thickness)
summary(fit)

# test for spatial autocorrelation
library(DHARMa)
res <- simulateResiduals(fit)
testSpatialAutocorrelation(res, x = thickness$east, y = thickness$north)

# adding spatial correlation
library(nlme)
fit2 <- gls(thick ~ soil, correlation = corGaus(form = ~ east + north, nugget = TRUE),
            data = thickness)
summary(fit2)
