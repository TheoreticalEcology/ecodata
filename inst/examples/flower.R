\dontrun{
flower <- dataset_flower() # the first call downloads about 277 MB
str(flower)

# number of training images per species
table(flower$labels)

# first training image; the colour values are between 0 and 255
plot(as.raster(flower$train[1, , , ] / 255))
}
