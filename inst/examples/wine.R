str(wine)

# plotting variables -------------------------------------------------
plot(quality ~ alcohol, data = wine)
plot(quality ~ chlorides, data = wine)

# wines without quality are the test data
train <- wine[!is.na(wine$quality), ]
test <- wine[is.na(wine$quality), ]

# linear model -------------------------------------------------------
fit <- lm(quality ~ alcohol + pH + sulphates + density, data = train)
summary(fit)

library(DHARMa)
res <- simulateResiduals(fit)
plot(res)

head(predict(fit, newdata = test))
