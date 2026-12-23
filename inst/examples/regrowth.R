str(regrowth)

boxplot(Fruit ~ Grazing, data = regrowth)
plot(Fruit ~ Root, col = ifelse(Grazing == "Grazed", "red", "black"), data = regrowth)

# Grazed plants had more fruits, but also larger roots before the experiment.
# The effect of grazing changes its sign when adjusting for root size.
fit1 <- lm(Fruit ~ Grazing, data = regrowth)
summary(fit1)

fit2 <- lm(Fruit ~ Root + Grazing, data = regrowth)
summary(fit2)

library(DHARMa)
res <- simulateResiduals(fit2)
plot(res)
