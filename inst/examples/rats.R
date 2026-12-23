str(rats)

# the model assumes that all groups have the same size at the start (day 45),
# but can differ in growth
library(lme4)
fit <- lmer(response ~ transf_time + lowtime + hightime + (1 | subject), data = rats)
summary(fit)
