str(titanic_ml)

# preparing data: replace missing ages and fares by the median -----
data <- titanic_ml[, c("survived", "pclass", "sex", "age", "sibsp", "parch", "fare")]
data$age[is.na(data$age)] <- median(data$age, na.rm = TRUE)
data$fare[is.na(data$fare)] <- median(data$fare, na.rm = TRUE)

# test data are the passengers for which survival is not known -----
train <- data[!is.na(data$survived), ]
test <- data[is.na(data$survived), ]

library(ranger)
rf <- ranger(as.factor(survived) ~ ., data = train, probability = TRUE)
rf

# predicted probability of survival
preds <- predict(rf, data = test)$predictions[, "1"]
head(preds)
