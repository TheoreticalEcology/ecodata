birdfeeding_df <- birdfeeding
head(birdfeeding_df)

str(birdfeeding_df)
plot(feeding ~ attractiveness, data = birdfeeding_df)



library(glmmTMB)
# poisson model -------------------------------------------------
fit <-  glmmTMB(feeding ~ attractiveness ,family = poisson, data = birdfeeding_df)
summary(fit)



library(DHARMa)
res <- simulateResiduals(fit)
plot(res)
