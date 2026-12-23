library(EcoData)
library(lme4)

# random intercept and slope for the repeated measurements of the students
fit <- lmer(gpa ~ occasion + (occasion | student), data = gpa)
summary(fit)
