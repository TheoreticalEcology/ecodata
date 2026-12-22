birdabundance_df <- birdabundance
head(birdabundance_df)

str(birdabundance_df)
plot(ABUND ~ log10(AREA), data = birdabundance_df)
plot(ABUND ~ GRAZE, data = birdabundance_df)


library(glmmTMB)
# gaussian model -------------------------------------------------
fit <-  glmmTMB(ABUND ~ log10(AREA) + log10(DIST) + GRAZE ,family = gaussian, data = birdabundance_df)
summary(fit)



library(DHARMa)
res <- simulateResiduals(fit)
plot(res)


DHARMa::testQuantiles(res)
DHARMa::testOutliers(res)
