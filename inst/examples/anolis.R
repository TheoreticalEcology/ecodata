library(ape)

# bring the data in the order of the tree
data <- anolisData[match(anolisTree$tip.label, anolisData$species), ]
rownames(data) <- data$species

plot(anolisTree, type = "fan", cex = 0.5)

# Do ecomorphs differ in size? With and without phylogenetic correlation
fit <- lm(SVL ~ ecomorph, data = data)
anova(fit)

library(nlme)
fit2 <- gls(SVL ~ ecomorph, data = data,
            correlation = corBrownian(phy = anolisTree, form = ~ species))
anova(fit2)
