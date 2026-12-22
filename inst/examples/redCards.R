str(redCards)

# preparing data: mean rating of the skin tone, sums per player ---
redCards_df <- redCards
redCards_df$skinTone <- (redCards_df$rater1 + redCards_df$rater2) / 2
players <- aggregate(cbind(redCards, games) ~ playerShort + skinTone + leagueCountry,
                     data = redCards_df, FUN = sum)
head(players)

library(glmmTMB)
fit <- glmmTMB(redCards ~ scale(skinTone) + leagueCountry + offset(log(games)),
               data = players, family = nbinom2)
summary(fit)

library(DHARMa)
res <- simulateResiduals(fit)
plot(res)

# Model for the player-referee dyads. This model accounts for the referees,
# but takes much longer to fit:
# glmmTMB(redCards ~ scale(skinTone) + offset(log(games)) +
#           (1 | playerShort) + (1 | refNum),
#         data = redCards_df, family = poisson)
