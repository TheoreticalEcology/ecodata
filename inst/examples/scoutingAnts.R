# to understand the variables better, have a look at the options
table(scoutingAnts$ant_group)
table(scoutingAnts$ant_group_main)

# Does the decision in the first visit predict the decision in the second visit?
second <- scoutingAnts[scoutingAnts$first.visit == 0, ]
second$followed.first <- second$ant_group_main == "Secondvisit_1st_to_phero"

library(lme4)
fit <- glmer(went.phero ~ followed.first + (1 | Colony),
             family = binomial, data = second)
summary(fit)
