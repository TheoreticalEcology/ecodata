str(marmots)

# number of observations per animal
hist(table(marmots$ANIMAL))

# number of young, with random intercepts for repeated observations
library(glmmTMB)
fit <- glmmTMB(YOUNG ~ AGE + (1 | ANIMAL) + (1 | YEAR) + (1 | COLONY),
               ziformula = ~ 1, family = poisson, data = marmots)
summary(fit)
