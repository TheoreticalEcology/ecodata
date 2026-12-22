library(EcoData)

oldpar <- par(mfrow = c(1,2))
contour(x = 1:ncol(volcano), y = 1:nrow(volcano), t(volcano), asp = 1)
points(volcanoisland$x, volcanoisland$y, cex = volcanoisland$windMean / mean(volcanoisland$windMean))
persp(volcano)
par(oldpar)

with(volcanoisland, {
  
  plot(altitude, year, cex = beetles/10, pch =2, 
    main = "Beetle counts across altitudinal gradient, 
    triangle is proportional to counts")
})

# Base models that could be extended

# wind is continuous, thus starting with lm
fit <- lm(log(windObs) ~ sAltitude, data = volcanoisland)
summary(fit)

# lizards are presence / absence, thus binomial
fit <- glm(lizards ~ 1, family = binomial, data = volcanoisland)
summary(fit)

# beetles are counts, thus poisson
fit <- glm(beetles ~ 1, family = poisson, data = volcanoisland)
summary(fit)

fit <- glmmTMB::glmmTMB(beetles2 ~ 1 , family = poisson, data = volcanoisland)
summary(fit)

# survived are k/n binomial 
fit <- glm(cbind(survivedOf20, 20-survivedOf20) ~ 1, 
           family = binomial, data = volcanoisland)
summary(fit)

# Residual checks for lm

fit = lm(windObs ~ sAltitude, data =  volcanoisland)
oldpar <- par(mfrow = c(2,2))
plot(fit)
par(oldpar)

library(effects)
plot(allEffects(fit, partial.residuals = TRUE))

# residual checks for glm
fit = glm(beetles ~ altitude, data =  volcanoisland, family = "poisson")

library(DHARMa)
res = simulateResiduals(fit, plot = TRUE)
testDispersion(res)
testZeroInflation(res)

res2 = recalculateResiduals(res, group = volcanoisland$plot)
plot(res2)

xag = aggregate(volcanoisland$x, by=list(Plot=volcanoisland$plot), FUN=mean)
yag = aggregate(volcanoisland$y, by=list(Plot=volcanoisland$plot), FUN=mean)
testSpatialAutocorrelation(res2, x = xag$x, y = yag$x)




