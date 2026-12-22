# SB density (for lm or lmm):
hist(seedBank$SBDensity)

# SB presence-absence (for glm or glmm)
table(seedBank$SBPA)

# Scale and remove NA:
data = as.data.frame(seedBank)
data$sAltitude = scale(data$Altitude)
data$sSeedMass = scale(data$SeedMass)
data$sSeedShape = scale(data$SeedShape)
data$sSeedN = scale(data$SeedN)
data$sSeedPr = scale(data$SeedPr)
data$sDormRank = scale(data$DormRank)
data$sTemp = scale(data$Temp)
data$sHum = scale(data$Humidity)
data$sNitro = scale(data$Nitrogen)
data$sGrazing = scale(data$Grazing)

rows = rownames(model.matrix(SBDensity~sAltitude + sSeedMass + sSeedShape + 
                               sSeedN + sSeedPr + sDormRank + sTemp + sHum + 
                               sNitro + sGrazing + Site + Species, data = data))
data = data[rows, ]



# LMM example:
library(lme4)
m1 = lmer(log(SBDensity+1)~sAltitude + (1|Site) + (1|Species), data = data)
summary(m1)

# Include phylogeny:
## Calculate phylogenetic distance matrix for species in the seedBank dataset:
library(ape)
library(geiger)
species = unique(seedBank$Species)
species_df = data.frame(Species = species)
rownames(species_df) = species
obj = name.check(plantPhylo, species_df)
phyl.upd = drop.tip(plantPhylo, obj$tree_not_data)
phyl.upd2 = multi2di(phyl.upd)


# Fit phylogenetic correlation structure. This requires one row per species,
# here the means over the sites:
library(nlme)
data$logSBDensity = log(data$SBDensity + 1)
speciesMeans = aggregate(cbind(logSBDensity, SeedMass) ~ Species, data = data, FUN = mean)
m2 = gls(logSBDensity~log(SeedMass), 
         correlation = corBrownian(phy = phyl.upd2, form =~ Species), 
         data = speciesMeans)
summary(m2)
