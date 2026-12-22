boxplot(dist_roads ~ presence, data = elk)

m0 = glm(presence ~ dist_roads, data = elk, family = binomial)
summary(m0)

# adjusted for the other variables
m1 = glm(presence ~ dist_roads + dem + ruggedness + NDVI + habitat,
         data = elk, family = binomial)
summary(m1)
