str(nitrogenPlant)

plot(FoliarN ~ Year, data = nitrogenPlant)

# column names that start with a number need backticks
summary(nitrogenPlant$`13Cair`)

library(lme4)
fit <- lmer(FoliarN ~ scale(Year) + scale(Altitude) + (1 | Species) + (1 | SiteID),
            data = nitrogenPlant)
summary(fit)
