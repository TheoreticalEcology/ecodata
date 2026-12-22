str(soep)

# mean life satisfaction per year
aggregate(lebensz_org ~ syear, data = soep, FUN = mean)

# life satisfaction and health, with a random intercept per person
library(lme4)
fit <- lmer(lebensz_org ~ gesund_org + scale(alter) + sex + (1 | id), data = soep)
summary(fit)
