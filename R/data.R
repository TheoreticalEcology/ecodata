#### anolisData #####

#' Anolis lizards
#'
#' Morphological data for 100 species of Anolis lizards from the Greater Antilles. The phylogeny of the species is in \code{\link{anolisTree}}.
#'
#' @details The same data are in the data set anolis of package treedata.table. They appear to go back to Mahler et al. (2010): SVL and ecomorph agree with the data of this study in package phytools for all 82 species contained there. The number and the description of the principal components also agree with the paper, but the scores could not be compared.
#'
#' Do not interpret awesomeness, hostility and attitude as measured traits. According to the help of treedata.table, traits such as awesomeness and hostility are based on random numbers.
#'
#' For garmani and grahami, island is Puerto Rico, although both species are native to Jamaica.
#'
#' The rows are not in the same order as the tips of the tree, so match them by name, e.g. \code{anolisData[match(anolisTree$tip.label, anolisData$species), ]}.
#'
#' @format A data frame with 100 observations of 11 variables:
#' \describe{
#'  \item{species}{Species epithet, genus Anolis (ordered factor in alphabetical order; the order has no meaning).}
#'  \item{SVL}{Snout-vent length, i.e. body length without the tail (numeric, 3.46 to 5.11; natural logarithm of the length, presumably in mm).}
#'  \item{PCI_limbs}{Score on a first principal component, related to the limbs (numeric).}
#'  \item{PCII_head}{Score on a second principal component, related to the head (numeric).}
#'  \item{PCIII_padwidth_vs_tail}{Score on a third principal component, contrasting toe pad width and tail (numeric).}
#'  \item{PCIV_lamella_num}{Score on a fourth principal component, related to the number of toe pad lamellae (numeric).}
#'  \item{awesomeness, hostility, attitude}{Not documented (numeric).}
#'  \item{ecomorph}{Code of the ecomorph, i.e. the habitat specialist type of the species: CG, GB, T, TC, TG, TW or U (character). The codes are not documented; they fit the common abbreviations for crown-giant, grass-bush, trunk, trunk-crown, trunk-ground, twig and unique.}
#'  \item{island}{Island on which the species occurs: Cuba, Hispaniola, Jamaica or Puerto Rico (character).}
#' }
#' @references Mahler, D. L., Revell, L. J., Glor, R. E. and Losos, J. B. (2010) Ecological opportunity and the rate of morphological evolution in the diversification of Greater Antillean anoles. Evolution 64(9), 2731-2745. \doi{10.1111/j.1558-5646.2010.01026.x}
#' @author Florian Hartig
#' @example inst/examples/anolis.R
"anolisData"


#### anolisTree #####

#' Phylogeny of Anolis lizards
#'
#' Phylogenetic tree of the 100 species of Anolis lizards in \code{\link{anolisData}}.
#'
#' @details The tree is fully resolved and ultrametric. Its branch lengths are scaled so that the distance from the root to each tip is 1. It appears to be the tree of Mahler et al. (2010): for the 82 species in the tree of this study in package phytools, topology and relative branch lengths are the same.
#'
#' @format An object of class "phylo" (see package ape) with 100 tips and 99 internal nodes. The tip labels are the species epithets in \code{anolisData$species}, in a different order.
#' @references Mahler, D. L., Revell, L. J., Glor, R. E. and Losos, J. B. (2010) Ecological opportunity and the rate of morphological evolution in the diversification of Greater Antillean anoles. Evolution 64(9), 2731-2745. \doi{10.1111/j.1558-5646.2010.01026.x}
#' @author Florian Hartig
#' @example inst/examples/anolis.R
"anolisTree"


#### Arthritis #####

#' Arthritis
#'
#' Data from a double-blind clinical trial of a new treatment for rheumatoid arthritis (Koch and Edwards, 1988). One row per patient.
#'
#' @format A data frame with 84 observations of 5 variables:
#' \describe{
#'  \item{ID}{Patient ID (integer).}
#'  \item{Treatment}{Treatment (factor: Placebo, Treated).}
#'  \item{Sex}{Sex of the patient (factor: Female, Male).}
#'  \item{Age}{Age of the patient in years (integer).}
#'  \item{Improved}{Treatment outcome (ordered factor: None < Some < Marked).}
#' }
#' @author Florian Hartig
#' @source Data set Arthritis of package vcd, which took it from Friendly, M. (2000) Visualizing Categorical Data. SAS Institute, Cary, NC.
#' @references Koch, G. and Edwards, S. (1988) Clinical efficiency trials with categorical data. In: Peace, K. E. (ed.) Biopharmaceutical Statistics for Drug Development, 403-451. Marcel Dekker, New York.
#' @example inst/examples/Arthritis.R
"arthritis"


#### barbetData #####

#' barbetData
#'
#' Traits and song characteristics of 33 taxa of Asian barbets (genera \emph{Calorhamphus}, \emph{Megalaima} and \emph{Psilopogon}, row names), used in the phylogenetic comparative methods workshop at \url{http://www.phytools.org/Cordoba2017/}.
#'
#' @details This is the data set belonging to the phylogenetic tree "barbetTree". According to the workshop (\url{http://www.phytools.org/Cordoba2017/ex/4/PGLS.html}), the data come from a study on factors associated with the evolution of song characteristics in Asian barbets. According to the phytools blog (\url{https://blog.phytools.org/2023/11/workflow-for-phylogenetic-canonical.html}), the data are originally from Gonzalez-Voyer, A., den Tex, R.-J., Castello, A. & Leonard, J. A. (2013) Evolution of acoustic and visual signals in Asian barbets. Journal of Evolutionary Biology 26: 647-659, \doi{10.1111/jeb.12084}. The blog groups wing, patch and colour as morphology and Frequency, Length and Lnote as song. Variables without a description could not be verified from the available sources.
#'
#' @format A data frame with 33 observations of 7 variables:
#' \describe{
#'  \item{wing}{Not described in the source (numeric).}
#'  \item{Lnalt}{Altitude at which a species is found, apparently the natural logarithm of the altitude in m (numeric).}
#'  \item{patch}{Not described in the source (numeric).}
#'  \item{colour}{Not described in the source (numeric).}
#'  \item{Frequency}{Not described in the source (numeric).}
#'  \item{Length}{Not described in the source (numeric).}
#'  \item{Lnote}{Length of the note in the bird's respective song (numeric).}
#' }
#' @author Florian Hartig
#' @source \url{http://www.phytools.org/Cordoba2017/data/Barbetdata.csv}
#' @example inst/examples/barbets.R
"barbetData"


#### barbetTree #####

#' barbetTree
#'
#' Phylogenetic tree of Asian barbets (genera \emph{Calorhamphus}, \emph{Megalaima} and \emph{Psilopogon}), used in the phylogenetic comparative methods workshop at \url{http://www.phytools.org/Cordoba2017/}.
#'
#' @details This is a phylogenetic tree, resp. dendrogram belonging to the "barbetData" data set; see there for the original study.
#' Hint: There are some species in the tree for which we have no observations.
#'
#' @format A 'list': List of 5.
#' \describe{
#'  \item{edge}{Edges of the tree. First, all leaves are counted like internal nodes, then the tree is traversed from the root edge, going right before left. Each row corresponds to an edge, the first column is the starting node, the second is the target. (2 column matrix, integer).}
#'  \item{edge.length}{Length of the corresponding edge (same number of elements as rows in tree$edge) (numeric).}
#'  \item{Nnode}{Number of internal nodes (edges between species); Number of tips / leaves - 1 (integer).}
#'  \item{root.edge}{Length of the leftmost edge, resp the stem (not displayed every time in plots) (numeric).}
#'  \item{tip.label}{Names of the species (character).}
#' }
#' @author Florian Hartig
#' @source \url{http://www.phytools.org/Cordoba2017/data/BarbetTree.nex}
#' @example inst/examples/barbets.R
"barbetTree"


#### Bees #####

#' Bees
#'
#' Spores of the bacterium that causes American Foulbrood in 24 honeybee hives, with three measurements per hive.
#'
#' @details American Foulbrood (AFB) is an infectious disease of honeybees (Apis mellifera), caused by the bacterium Paenibacillus larvae. Its spores infect the larvae. They are highly infective, and one dead infested larva might spread billions of new spores.
#'
#' Note: This is nested data, because there are three observations from each hive. X, Y, Infection and BeesN are measured per hive and have the same value in all three rows.
#'
#' @format A data frame with 72 observations of 6 variables:
#' \describe{
#'  \item{Spobee}{Response variable. Density of spores (numeric; the unit is not documented).}
#'  \item{Hive}{ID of the hive (integer, 1 - 24).}
#'  \item{X, Y}{Presumably the coordinates of the hive (integer and numeric; the unit is not documented).}
#'  \item{Infection}{Degree of infection of the hive (integer: 0 (none), 1 (minor), 2 (moderate), 3 (major)). Only 4 of the 24 hives are infected.}
#'  \item{BeesN}{Estimated number of bees in the hive (integer).}
#' }
#' @author Florian Hartig
#' @references Zuur, A. F., Ieno, E. N., Walker, N. J., Saveliev, A. A. and Smith, G. M. (2009) Mixed Effects Models and Extensions in Ecology with R. Springer, New York. \doi{10.1007/978-0-387-87458-6}
#' @example inst/examples/bees.R
"bees"


#### Bird Abundance ####

#' Bird Abundance
#'
#' Density of forest birds in 56 forest patches in south-eastern Victoria, Australia (Loyn, 1987). The aim of the study was to relate bird density to the size, isolation and use of the patches.
#'
#' @author Florian Hartig
#'
#' @format A data frame with 56 observations of 8 variables:
#' \describe{
#'  \item{Site}{ID of the forest patch (integer).}
#'  \item{ABUND}{Density of forest birds in the patch, as number of birds per count (numeric).}
#'  \item{AREA}{Area of the patch in ha (numeric, 0.1 to 1771). Strongly skewed, consider a log transformation.}
#'  \item{DIST}{Distance to the nearest patch in m (integer).}
#'  \item{LDIST}{Distance to the nearest larger patch in m (integer).}
#'  \item{YR.ISOL}{Year in which the patch was isolated by clearance (integer, 1890 to 1976).}
#'  \item{GRAZE}{Index of livestock grazing intensity from 1 (light) to 5 (intensive) (integer).}
#'  \item{ALT}{Mean altitude of the patch in m (integer).}
#' }
#' @source Downloaded from the statistics course APES, \url{http://biometry.github.io/APES/}
#' @references Loyn, R. H. (1987) Effects of patch area and habitat on bird abundances, species numbers and tree health in fragmented Victorian forests. In: Saunders, D. A., Arnold, G. W., Burbidge, A. A. and Hopkins, A. J. M. (eds) Nature Conservation: The Role of Remnants of Native Vegetation, 65-77. Surrey Beatty and Sons, Chipping Norton, NSW.
#' @example inst/examples/birdabundance.R
"birdabundance"


#### Bird attractiveness ####

#' Feeding of Bird Nestlings
#'
#' Number of food items that 25 bird nestlings received from their parents, depending on the attractiveness of the nestling.
#'
#' @details The data set comes from the textbook of Dormann (2013). Bird species, observation period and the scale of attractiveness are not documented here.
#'
#' @author Florian Hartig
#'
#' @format A data frame with 25 observations of 2 variables:
#' \describe{
#'  \item{feeding}{Number of food items given to the nestling (integer).}
#'  \item{attractiveness}{Attractiveness of the nestling, from 1 to 5, with 5 nestlings per value (integer).}
#' }
#' @source Downloaded from the statistics course APES, \url{http://biometry.github.io/APES/}
#' @references Dormann, C. F. (2013) Parametrische Statistik. Springer, Berlin, Heidelberg. \doi{10.1007/978-3-642-34786-3}
#' @example inst/examples/birdfeeding.R
"birdfeeding"


#### Flower ####

#' Flower Image Recognition Data
#'
#' Images of 5 flower species for a classification task, downsampled to 80 x 80 pixels.
#'
#' The data are not part of the package. The first call downloads a file of about 277 MB and saves it as `file.path(path.expand("~"), ".EcoData", "flower.rda")`; later calls use this file. If it cannot be loaded, e.g. because it was downloaded on Windows with an older version of EcoData, delete it and call the function again.
#'
#' The labels of the test images are not included, because the test images are withheld on purpose as the test set of the prediction task.
#'
#' @return A list with three elements:
#' \itemize{
#'  \item train - Images for training, array of 3023 images x 80 x 80 pixels x 3 colours, values from 0 to 255
#'  \item labels - Labels of the training images: 0 = daisy, 1 = dandelion, 2 = rose, 3 = sunflower, 4 = tulip
#'  \item test - Images for testing, array of 1300 images in the same format
#' }
#' @source Kaggle dataset alxmamaev/flowers-recognition, \url{https://www.kaggle.com/datasets/alxmamaev/flowers-recognition}
#' @author Maximilian Pichler
#' @example inst/examples/flower.R
#' @export

dataset_flower = function() {
  cache_dir = file.path(path.expand("~"), ".EcoData")
  datadir_base = path.expand(cache_dir)

  dir.create(datadir_base, showWarnings = FALSE)
  if(file.access(datadir_base, mode = 2) < 0) {
    datadir_base = file.path("/tmp", ".Ecodata")
  }
  dir.create(datadir_base, showWarnings = FALSE)
  data_path = file.path(datadir_base, "flower.rda")
  if(!file.exists(data_path)) {
    options(timeout = 1200)
    utils::download.file("https://www.dropbox.com/s/slgml71w22of4n4/flower.rda?raw=1",
                         destfile = paste0(data_path, ".part"), mode = "wb") # text mode corrupts the file on Windows
    file.rename(paste0(data_path, ".part"), data_path) # an interrupted download leaves no flower.rda
  }
  env = new.env()
  load(data_path, envir = env)

  return(env$flower)
}
"flower"


#### Marmots ####

#' Marmots
#'
#' Life history of 291 marmots in 9 colonies between 1963 and 2004, with climate data. One row per animal and year.
#'
#' @details The source of the data file and the meaning of many variables are not documented. The data probably come from the long-term study of yellow-bellied marmots (Marmota flaviventris) near the Rocky Mountain Biological Laboratory in Colorado: the elevations of three colonies and the definition of the winter length agree with publications of this study (Oli and Armitage 2004, Schwartz and Armitage 2005). The descriptions below state what follows from these publications, from weather records and from the column names and values.
#'
#' For animals with data in consecutive years, REPLAST is 1 in all 263 cases with young in the previous year, and 0 in 307 of the 335 cases without young.
#'
#' The climate variables have one value per year, and ELEV has one value per colony. JUNJULPRECIP, JULAUGPRECIP and JUNAUGPRECIP are the sums of the monthly values. In the raw data, JUNAUGPRECIP of 1981 repeated the value of 1980 (4.61). It was replaced by the sum of the three months (2.08).
#'
#' **Precipitation and temperature:** A comparison with the records of the NOAA weather station Crested Butte, Colorado (USC00051959) shows that precipitation is in inches and temperature in degrees Fahrenheit. The values for June to August and for September to November are from the calendar year before YEAR, e.g. JUNEPRECIP in the rows of 1981 is the precipitation of June 1980. SEPMAYPRECIP is the precipitation from September of the previous year to May of YEAR. A few values differ from the station records, e.g. AUGPRECIP in 1965 (2.01, station 2.81) and SEPMAYPRECIP in 1963 (16.0, station 13.0).
#'
#' **Snow:** Schwartz and Armitage (2005) define snow cover as a permanent cover of at least 2.54 cm. A comparison with the same weather station suggests that FSNOWC and LSNOWC follow this definition only until 1997. From 1998 on, they are the first and the last day with any such cover. FSNOWF agrees with the station within one day in 36 of the 42 years. In 16 years between 1964 and 1995, the station has snowfalls more than one day after LSNOWF. Trends in the snow dates, the winter length and GROWSEAS1 over the whole period should therefore not be interpreted.
#'
#' @format A data frame with 896 observations of 55 variables:
#' \describe{
#'  \item{ANIMAL}{ID of the animal (integer).}
#'  \item{YEAR}{Year, 1963 to 2004 (integer).}
#'  \item{AGE}{Age of the animal, 1 to 14 (integer), presumably in years; 8 NAs.}
#'  \item{REPLAST}{Presumably whether the animal reproduced in the previous year (integer, 0 or 1; 290 NAs), see details.}
#'  \item{YOUNG}{Number of young, 0 to 7 (integer).}
#'  \item{MYEARL, FYEARL}{Not documented; the names suggest the number of male and female yearlings (integer).}
#'  \item{MATRILINE}{Not documented (integer, 0 to 7; 21 NAs).}
#'  \item{OTHFEM}{Not documented; the name suggests the number of other females (integer; 61 NAs).}
#'  \item{MALEPRES, NEWMALE}{Not documented; the names suggest whether a male or a new male was present (logical).}
#'  \item{YOUNGAD, OFFSPYOUNG, OLDAD, OFFSPOLD, SAMEAD, OFFSSAME}{Not documented (integer; 1 NA in YOUNGAD, OFFSPYOUNG and OLDAD, 2 NAs in OFFSPOLD and OFFSSAME).}
#'  \item{X2YR}{Not documented; the column is called 2YR in the raw data (integer; 40 NAs).}
#'  \item{GPUP}{Not documented (integer, 0 to 58; 43 NAs).}
#'  \item{MYOUNGAM, FYOUNGAM, MYEARLAM, FYEARLAM, FADAM}{Not documented (numeric, between 0 and 1; NA in most rows).}
#'  \item{MYEARLAG, FYEARLAG, FADAG}{Not documented (numeric, between 0 and 1; NA in most rows).}
#'  \item{MYEARLAMNK, FYEARLAMNK, FADAMNK, MYEARLAGNK, FYEARLAGNK, FADAGNK}{Not documented (numeric, between 0 and 1; NA in most rows).}
#'  \item{COLONY}{ID of the colony (integer).}
#'  \item{ELEV}{Elevation of the colony, 2867 to 3047 (integer), presumably in m.}
#'  \item{RESIDENT}{Not documented (integer, 0 or 1).}
#'  \item{FSNOWF, FSNOWC}{Day of the year of the first snowfall and the first permanent snow cover in the calendar year before YEAR (integer), see details.}
#'  \item{LSNOWF, LSNOWC}{Day of the year of the last snowfall and the last permanent snow cover in YEAR (integer), see details.}
#'  \item{LWINT1, LWINT2}{Length of the winter before the summer of YEAR in days, from first to last snowfall (LWINT1) and from first to last snow cover (LWINT2) (integer). LWINT1 of 1979 and both values of 1986 do not fit to the snow dates.}
#'  \item{GROWSEAS1}{Presumably the length of the growing season in the calendar year before YEAR in days, from the last to the first snow cover (integer). This does not fit in 9 of the 41 years that can be checked, mainly after 1996. In Schwartz and Armitage (2005), this is growing season II.}
#'  \item{GROWSEAS2}{Not documented; the name suggests a second definition of the length of the growing season (integer).}
#'  \item{SEPMAYPRECIP, JUNEPRECIP, JULYPRECIP, AUGPRECIP, JUNJULPRECIP, JULAUGPRECIP, JUNAUGPRECIP}{Precipitation in the months in the name in inches (numeric), see details for the years.}
#'  \item{TEMPSEPTNOV, TEMPJUNAUG}{Temperature from September to November and June to August in degrees Fahrenheit (numeric), see details for the years.}
#'  \item{MATDOM, ADFEMDOM}{Not documented (integer; NA in most rows).}
#' }
#'
#' @references Oli, M. K. and Armitage, K. B. (2004) Yellow-bellied marmot population dynamics: demographic mechanisms of growth and decline. Ecology 85(9), 2446-2455. \doi{10.1890/03-0513}
#'
#' Schwartz, O. A. and Armitage, K. B. (2005) Weather influences on demography of the yellow-bellied marmot (Marmota flaviventris). Journal of Zoology 265(1), 73-79. \doi{10.1017/S0952836904006089}
#' @author Florian Hartig
#' @example inst/examples/marmots.R
"marmots"


#### NASA ####

#' NASA
#'
#' Close approaches of near-Earth asteroids to the Earth between 1995 and 2016, with the size and orbit of the asteroids, collected from the NASA API. The aim is to predict whether an asteroid is hazardous.
#'
#' @details The data were prepared for machine learning. About 0.4 to 3 percent of the values of each predictor are missing (NA), and the response Hazardous is only given for 500 of the 4687 rows. For the other rows, it is withheld on purpose as the test set of the prediction task.
#'
#' Rows are close approaches, not asteroids: the data contain about 3700 asteroids with up to 7 rows each. Take this into account when you split the data for validation.
#'
#' Several columns contain the same information in different units (diameter, velocity, miss distance).
#'
#' Units of the orbital elements are not stated in the source; they follow from the usual definitions and the relations between the columns.
#'
#' @format A data frame with 4687 observations of 40 variables:
#' \describe{
#'  \item{Neo.Reference.ID}{ID of the asteroid (integer).}
#'  \item{Name}{The same ID as in Neo.Reference.ID (integer).}
#'  \item{Absolute.Magnitude}{Absolute magnitude H, a measure of brightness; smaller values are brighter, usually larger asteroids (numeric).}
#'  \item{Est.Dia.in.KM.min., Est.Dia.in.KM.max.}{Minimum and maximum of the estimated diameter in km (numeric).}
#'  \item{Est.Dia.in.M.min., Est.Dia.in.M.max.}{Same in m (numeric).}
#'  \item{Est.Dia.in.Miles.min., Est.Dia.in.Miles.max.}{Same in miles (numeric).}
#'  \item{Est.Dia.in.Feet.min., Est.Dia.in.Feet.max.}{Same in feet (numeric).}
#'  \item{Close.Approach.Date}{Date of the close approach, yyyy-mm-dd (factor).}
#'  \item{Epoch.Date.Close.Approach}{Time of the close approach in milliseconds since 1970-01-01 (numeric).}
#'  \item{Relative.Velocity.km.per.sec}{Velocity relative to the Earth in km per second (numeric).}
#'  \item{Relative.Velocity.km.per.hr}{Same in km per hour (numeric).}
#'  \item{Miles.per.hour}{Same in miles per hour (numeric).}
#'  \item{Miss.Dist..Astronomical.}{Distance by which the asteroid missed the Earth in astronomical units (au) (numeric).}
#'  \item{Miss.Dist..lunar.}{Same in lunar distances, i.e. mean distances between Earth and Moon (numeric).}
#'  \item{Miss.Dist..kilometers.}{Same in km (numeric).}
#'  \item{Miss.Dist..miles.}{Same in miles (numeric).}
#'  \item{Orbiting.Body}{Body that the asteroid approaches; always Earth (factor).}
#'  \item{Orbit.ID}{ID of the orbit determination (integer).}
#'  \item{Orbit.Determination.Date}{Date and time of the orbit determination (factor).}
#'  \item{Orbit.Uncertainity}{Uncertainty of the orbit, 0 to 9 (integer).}
#'  \item{Minimum.Orbit.Intersection}{Minimum distance between the orbits of asteroid and Earth in au (numeric).}
#'  \item{Jupiter.Tisserand.Invariant}{Tisserand parameter with respect to Jupiter, used to distinguish types of orbits (numeric).}
#'  \item{Epoch.Osculation}{Time for which the orbital elements are given, as Julian date (numeric).}
#'  \item{Eccentricity}{Eccentricity of the orbit, 0 = circle (numeric).}
#'  \item{Semi.Major.Axis}{Semi-major axis, i.e. half of the longest diameter of the orbit, in au (numeric).}
#'  \item{Inclination}{Tilt of the orbit in degrees (numeric).}
#'  \item{Asc.Node.Longitude}{Longitude of the ascending node in degrees (numeric).}
#'  \item{Orbital.Period}{Time for one orbit around the sun in days (numeric).}
#'  \item{Perihelion.Distance}{Smallest distance to the sun in au (numeric).}
#'  \item{Perihelion.Arg}{Argument of the perihelion in degrees (numeric).}
#'  \item{Aphelion.Dist}{Largest distance to the sun in au (numeric).}
#'  \item{Perihelion.Time}{Time of the perihelion passage, as Julian date (numeric).}
#'  \item{Mean.Anomaly}{Mean anomaly, i.e. the position on the orbit, in degrees (numeric).}
#'  \item{Mean.Motion}{Mean motion in degrees per day (numeric).}
#'  \item{Equinox}{Reference equinox of the coordinates; always J2000 (factor).}
#'  \item{Hazardous}{Response variable, 1 = potentially hazardous, 0 = not; NA for the 4187 test rows (integer).}
#' }
#' @author Maximilian Pichler
#' @source \url{https://www.kaggle.com/datasets/shrutimehta/nasa-asteroids-classification}
#' @example inst/examples/nasa.R
"nasa"


#### Plantcounts ####

#' Plantcounts
#'
#' Number of plant species in a grid of map quadrants around Regensburg, Germany.
#'
#' @details The species records are from around 1980, whereas the agricultural area is from 2016.
#'
#' @format A data frame with 285 observations of 6 variables:
#' \describe{
#'  \item{tk}{Quadrant ID: number of the topographic map (Topographische Karte, 4 digits), followed by the number of the quadrant (1 to 4) (integer).}
#'  \item{area}{Quadrant area (numeric), apparently in square kilometres.}
#'  \item{richness}{Plant "species" richness, i.e. the number of plant taxa (species, including some aggregates) recorded in the quadrant ("Viertelmesstischblatt"), ca. 1980, from Mergenthaler (1982) (integer).}
#'  \item{agrarea}{Fraction of agricultural area in the quadrant, from 0 to 1 (agricultural land use classes without forest), calculated from the land cover map of Preidl et al. (2020) (numeric).}
#'  \item{lon, lat}{Longitude and latitude of the quadrant in decimal degrees (numeric).}
#' }
#' @source
#' Mergenthaler, O. (1982) Verbreitungsatlas zur Flora von Regensburg. In: Hoppea, Denkschriften der Regensburgischen Botanischen Gesellschaft, Bd. 40, S. V-XII, 1-297.
#'
#' Preidl, S., Lange, M. and Doktor, D. (2020) Land cover classification map of Germany's agricultural area based on Sentinel-2A data from 2016. PANGAEA. \doi{10.1594/PANGAEA.910837} (CC BY-SA 4.0)
#' @author Lukas Heiland, Florian Hartig
#' @example inst/examples/plantcounts.R
"plantcounts"




#### Plant Height ####
#' Plant height
#'
#' Height of 178 plants of 175 species from sites around the world, with location and climate of the site.
#'
#' @details The source gives no description of the variables. Units and meaning are inferred from names and values. The names and order of the temperature and rain variables correspond to the bioclimatic variables BIO1 to BIO19 (see \url{https://www.worldclim.org/data/bioclim.html}).
#'
#' @format A data frame with 178 observations of 35 variables:
#' \describe{
#'  \item{sort_number}{Unique number of the record (integer).}
#'  \item{site}{Site ID, different in each row (integer).}
#'  \item{Genus_species}{Species name (character).}
#'  \item{Family}{Plant family (character; 1 NA).}
#'  \item{growthform}{Growth form: Fern, Herb, Herb/Shrub, Shrub, Shrub/Tree or Tree (character; 10 NAs).}
#'  \item{height}{Plant height in m (numeric).}
#'  \item{loght}{log10 of height (numeric).}
#'  \item{Country}{Country, in some rows a state or region (character; 14 NAs).}
#'  \item{Site}{Name of the site (character; 45 NAs).}
#'  \item{lat}{Absolute latitude in decimal degrees (numeric). Values are positive in both hemispheres, see hemisphere.}
#'  \item{long}{Longitude in decimal degrees (numeric).}
#'  \item{entered.by}{Person who entered the record (character).}
#'  \item{alt}{Altitude in m (integer).}
#'  \item{temp}{Annual mean temperature in degrees Celsius (numeric).}
#'  \item{diurn.temp}{Mean diurnal temperature range in degrees Celsius (numeric).}
#'  \item{isotherm}{Isothermality, 10 * diurn.temp / temp.ann.range, cut off after one decimal (numeric).}
#'  \item{temp.seas}{Temperature seasonality (numeric; the scaling is not documented).}
#'  \item{temp.max.warm, temp.min.cold}{Maximum temperature of the warmest and minimum temperature of the coldest month in degrees Celsius (numeric).}
#'  \item{temp.ann.range}{Annual temperature range, temp.max.warm - temp.min.cold (numeric).}
#'  \item{temp.mean.wetqr, temp.mean.dryqr, temp.mean.warmqr, temp.mean.coldqr}{Mean temperature of the wettest, driest, warmest and coldest quarter in degrees Celsius (numeric).}
#'  \item{rain}{Annual precipitation in mm (integer).}
#'  \item{rain.wetm, rain.drym}{Precipitation of the wettest and driest month in mm (integer).}
#'  \item{rain.seas}{Precipitation seasonality, coefficient of variation (integer).}
#'  \item{rain.wetqr, rain.dryqr, rain.warmqr, rain.coldqr}{Precipitation of the wettest, driest, warmest and coldest quarter in mm (integer).}
#'  \item{LAI}{Leaf area index (numeric; 6 NAs).}
#'  \item{NPP}{Net primary productivity (integer; the unit is not documented; 6 NAs).}
#'  \item{hemisphere}{1 = northern, -1 = southern hemisphere (integer).}
#' }
#'
#' @source File Plant_height.csv of the online book Environmental Computing, \url{https://environmentalcomputing.net/statistics/linear-models/linear-regression/} (CC BY 4.0)
#' @author Florian Hartig
#' @example inst/examples/plantHeight.R
"plantHeight"


#### Plant Pollinators ####

#' Plant Pollinators
#'
#' Interactions between 80 crop plants and 256 pollinating insects reported in the literature worldwide, with traits of the plants and insects.
#'
#' @details The data set was compiled by Virginie Boreux and Alexandra-Maria Klein and analyzed in Pichler et al. (2020). It contains one row for each combination of crop and insect. Combinations without a reported interaction are coded as 0, which does not prove that the interaction does not occur.
#'
#' @format A data frame with 20,480 observations of 18 variables:
#' \describe{
#'  \item{crop}{Plant name (factor, 80 levels).}
#'  \item{insect}{Insect name (factor, 256 levels).}
#'  \item{type}{Type of plant (arboreous or herbaceous).}
#'  \item{season}{Flowering season: spring, summer, autumn, winter or year. Combinations are ranges, e.g. sprisum = spring to summer.}
#'  \item{diameter}{Flower diameter in mm (46 percent NA).}
#'  \item{corolla}{Corolla shape (OPEN, CAMPANULATE or TUBULAR).}
#'  \item{colour}{Flower colour.}
#'  \item{nectar}{Whether the flower contains nectar (yes or no).}
#'  \item{b.system}{Bloom system, i.e. type of pollination (insects, insects/bats, insects/birds or wind/insects).}
#'  \item{s.pollination}{Self pollination (yes or no).}
#'  \item{inflorescence}{Inflorescence (yes, solitary, solitary/pairs or solitary/clusters).}
#'  \item{composite}{Composite flowers (yes or no).}
#'  \item{guild}{Pollinator guild, 14 groups such as BUMBLEBEES, BUTTERFLIES or SYRPHIDS.}
#'  \item{tongue}{Tongue length of the insect in mm (83 percent NA).}
#'  \item{body}{Body length of the insect in mm (30 percent NA).}
#'  \item{sociality}{Whether the insect is social (yes or no).}
#'  \item{feeding}{Feeding behaviour of the insect (oligolectic, polylectic or parasitic).}
#'  \item{interaction}{Whether an interaction between insect and plant was reported (factor: 1 = yes, about 4 percent of the values; 0 = no).}
#' }
#' Further NAs: season and nectar (5 percent), corolla and colour (1 percent), sociality (5 percent) and feeding (11 percent).
#' @author Andreas Ettner, Florian Hartig
#'
#' @references Pichler, M., Boreux, V., Klein, A. M., Schleuning, M., & Hartig, F. (2020). Machine learning algorithms to infer trait-matching and predict species interactions in ecological networks. Methods in Ecology and Evolution, 11(2), 281-293. \doi{10.1111/2041-210X.13329}
#'
#' @source Boreux, V. and Klein, A.-M. (2019) Global pollinator database. figshare. \doi{10.6084/m9.figshare.9980471.v1} (CC BY 4.0)
#' @example inst/examples/plantPollinations.R
"plantPollinators"


#### Plant Pollinators ####

#' Plant Pollinators for Machine Learning
#'
#' Interactions between crop plants and pollinating insects with their traits, prepared for a prediction task: the response variable interaction is missing (NA) for 5,790 of the 20,480 rows.
#'
#' @details The missing values are not a data error: they are withheld on purpose as the test set of the prediction task.
#'
#' @format A data frame with 20,480 observations of 18 variables:
#' \describe{
#'  \item{crop}{Plant name (factor, 80 levels).}
#'  \item{insect}{Insect name (factor, 256 levels).}
#'  \item{type}{Type of plant (arboreous or herbaceous).}
#'  \item{season}{Flowering season: spring, summer, autumn, winter or year. Combinations are ranges, e.g. sprisum = spring to summer.}
#'  \item{diameter}{Flower diameter in mm (46 percent NA).}
#'  \item{corolla}{Corolla shape (OPEN, CAMPANULATE or TUBULAR).}
#'  \item{colour}{Flower colour.}
#'  \item{nectar}{Whether the flower contains nectar (yes or no).}
#'  \item{b.system}{Bloom system, i.e. type of pollination (insects, insects/bats, insects/birds or wind/insects).}
#'  \item{s.pollination}{Self pollination (yes or no).}
#'  \item{inflorescence}{Inflorescence (yes, solitary, solitary/pairs or solitary/clusters).}
#'  \item{composite}{Composite flowers (yes or no).}
#'  \item{guild}{Pollinator guild, 14 groups such as BUMBLEBEES, BUTTERFLIES or SYRPHIDS.}
#'  \item{tongue}{Tongue length of the insect in mm (83 percent NA).}
#'  \item{body}{Body length of the insect in mm (30 percent NA).}
#'  \item{sociality}{Whether the insect is social (yes or no).}
#'  \item{feeding}{Feeding behaviour of the insect (oligolectic, polylectic or parasitic).}
#'  \item{interaction}{Whether an interaction between insect and plant was reported (factor: 1 = yes, 0 = no; NA for the test data).}
#' }
#' Further NAs: season and nectar (5 percent), corolla and colour (1 percent), sociality (5 percent) and feeding (11 percent).
#' @author Andreas Ettner
#' @references Pichler, M., Boreux, V., Klein, A. M., Schleuning, M., & Hartig, F. (2020). Machine learning algorithms to infer trait-matching and predict species interactions in ecological networks. Methods in Ecology and Evolution, 11(2), 281-293. \doi{10.1111/2041-210X.13329}
#' @source Boreux, V. and Klein, A.-M. (2019) Global pollinator database. figshare. \doi{10.6084/m9.figshare.9980471.v1} (CC BY 4.0)
#' @examples
#' # rows with known and unknown (NA) interactions
#' table(plantPollinator_df$interaction, useNA = "always")
#' train = plantPollinator_df[!is.na(plantPollinator_df$interaction), ]
#' test = plantPollinator_df[is.na(plantPollinator_df$interaction), ]
"plantPollinator_df"


#### Red Cards ####

#' Red Cards
#'
#' Soccer red cards data set
#'
#' @description Number of red cards that soccer players received from referees, for 146,028 pairs (dyads) of player and referee. The 2,053 players played in the first male divisions of England, France, Germany and Spain in the season 2012-2013. The 3,147 referees are those that the players encountered in their professional career. The data were compiled to test if soccer referees are more likely to give red cards to dark-skin-toned players than to light-skin-toned players.
#'
#' @details The data were analyzed by 29 teams in a project on how analysis choices affect results (Silberzahn et al., 2018). The estimated effect sizes ranged from 0.89 to 2.93 (Mdn = 1.31) in odds-ratio units. Twenty teams (69%) found a statistically significant positive effect, and 9 teams (31%) did not observe a significant relationship. The analyses used 21 different combinations of covariates. Neither prior beliefs nor expertise of the analysts readily explained the variation.
#'
#' @format A data frame with 146,028 observations of 28 variables:
#' \describe{
#'  \item{playerShort}{Short player ID.}
#'  \item{player}{Player name.}
#'  \item{club}{Player club.}
#'  \item{leagueCountry}{Country of player club (England, Germany, France, and Spain).}
#'  \item{birthday}{Player birthday (character, dd.mm.yyyy).}
#'  \item{height}{Player height (in cm; 263 NAs).}
#'  \item{weight}{Player weight (in kg; 2,243 NAs).}
#'  \item{position}{Detailed player position (17,726 NAs).}
#'  \item{games}{Number of games in the player-referee dyad, the sum of victories, ties and defeats.}
#'  \item{victories}{Victories in the player-referee dyad.}
#'  \item{ties}{Ties in the player-referee dyad.}
#'  \item{defeats}{Losses in the player-referee dyad.}
#'  \item{goals}{Goals scored by a player in the player-referee dyad.}
#'  \item{yellowCards}{Number of yellow cards player received from referee.}
#'  \item{yellowReds}{Number of yellow-red cards player received from referee.}
#'  \item{redCards}{Number of red cards player received from referee.}
#'  \item{photoID}{ID of player photo (if available, otherwise NA).}
#'  \item{rater1, rater2}{Skin tone of the player, rated from the photo by two independent raters on a 5-point scale from 0 (very light skin) over 0.5 (neither dark nor light) to 1 (very dark skin). NA for 21,407 dyads of players without photo.}
#'  \item{refNum}{Unique referee ID number (referee name removed for anonymizing purposes).}
#'  \item{refCountry}{Unique referee country ID number (country name removed for anonymizing purposes).}
#'  \item{Alpha_3}{Country code of the referee country. This column is not described in the codebook of the data. Most values are three-letter codes, but there are also the values ENGL, SCOT, WALES and Mali, and one NA.}
#'  \item{meanIAT}{Mean implicit bias score (using the race IAT) for referee country, higher values correspond to faster white | good, black | bad associations.}
#'  \item{nIAT}{Sample size for race IAT in that particular country.}
#'  \item{seIAT}{Standard error for mean estimate of race IAT.}
#'  \item{meanExp}{Mean explicit bias score (using a racial thermometer task) for referee country, higher values correspond to greater feelings of warmth toward whites versus blacks.}
#'  \item{nExp}{Sample size for explicit bias in that particular country.}
#'  \item{seExp}{Standard error for mean estimate of explicit bias measure.}
#' }
#' The six bias columns are NA for 163 dyads.
#' @author Andreas Ettner, Florian Hartig
#' @source Data and codebook: \url{https://osf.io/47tnc/}
#' @references Silberzahn, R. et al. (2018) Many analysts, one data set: Making transparent how variations in analytic choices affect results. Advances in Methods and Practices in Psychological Science 1(3), 337-356. \doi{10.1177/2515245917747646}
#' @example inst/examples/redCards.R
"redCards"


#### Regrowth ####

#' Regrowth
#'
#' Fruit production of 40 plants of scarlet gilia (Ipomopsis aggregata), of which 20 were grazed by rabbits early in the season and could then regrow. The size of the root before the experiment is a covariate.
#'
#' @details Variables and design correspond to the data set ipomopsis of package asbio, which is taken from Crawley (2007). Species, meaning and units given here follow the documentation of that data set.
#'
#' @format A data frame with 40 observations of 3 variables:
#' \describe{
#'  \item{Root}{Diameter of the top of the rootstock before the experiment in mm, a measure of initial plant size (numeric).}
#'  \item{Fruit}{Dry weight of the fruits at the end of the experiment in mg (numeric).}
#'  \item{Grazing}{Treatment: Grazed or Ungrazed (character).}
#' }
#' @author Florian Hartig
#' @references Crawley, M. J. (2007) The R Book. Wiley.
#' @example inst/examples/regrowth.R
"regrowth"


#### RIKZ ####

#' RIKZ
#'
#' Data on the benthic macrofauna of nine sandy beaches at the Dutch coast, collected by the National Institute for Coastal and Marine Management (RIKZ: Rijksinstituut voor Kust en Zee) in summer 2002 to investigate the relationship between environmental factors and benthic fauna.
#'
#' @details Five stations were sampled on each beach. The beach is not included as a variable, but the rows are ordered by beach, so that it can be added with \code{rikz$Beach = rep(1:9, each = 5)}. Observations from the same beach are not independent. The variables week, angle2, exposure, salinity and temperature have one value per beach.
#'
#' The units of most variables are not documented in the available sources.
#'
#' @format A data frame with 45 observations of 17 variables:
#' \describe{
#'  \item{Sample}{Index of sampling station.}
#'  \item{Polychaeta, Crustacea, Mollusca, Insecta}{Abundance of the faunal group at the station. The original survey counted the individuals of 75 species. Values up to 891 show that the columns are not species numbers.}
#'  \item{week}{Week of sampling, 1 to 4.}
#'  \item{angle1}{Angle of the station.}
#'  \item{angle2}{Slope of the beach.}
#'  \item{exposure}{Index of exposure, composed of surf zone, slope, grain size and depth of the anaerobic layer (8, 10 or 11).}
#'  \item{salinity}{Salinity.}
#'  \item{temperature}{Average temperature.}
#'  \item{NAP}{Height of the station relative to the mean sea level (Normaal Amsterdams Peil) in m.}
#'  \item{penetrability}{Penetrability of the sediment.}
#'  \item{grainsize}{Average diameter of sand grains.}
#'  \item{humus}{Fraction of organic material.}
#'  \item{chalk}{Carbonate content of the sediment.}
#'  \item{sorting1}{Sorting of the grains, i.e. the variability of the grain size.}
#' }
#' @author Florian Hartig
#' @source File RIKZGroups.txt from a statistics course at LMU Munich; the original link is no longer available.
#' @references Zuur, A. F., Ieno, E. N. and Smith, G. M. (2007) Analysing Ecological Data. Springer, New York. \doi{10.1007/978-0-387-45972-1}
#'
#' Janssen, G. and Mulder, S. (2005) Zonation of macrofauna across sandy beaches and surf zones along the Dutch coast. Oceanologia 47(2), 265-282.
#' @example inst/examples/rikz.R
"rikz"


#### Snouter #####

#' Snouter
#'
#' Simulated distribution data of a virtual species on a virtual island, used by Dormann et al. (2007) to compare methods that account for spatial autocorrelation.
#'
#' @details The island consists of 1108 grid cells and is based on the elevation model of the Maunga Whau volcano in Auckland (see \code{\link[datasets]{volcano}}). The responses were simulated as a function of rain only, plus spatially autocorrelated errors. djungle has no effect. For each of the three response types there are ten data sets, which only differ in the random errors. The true effect of rain is -0.015 for the continuous data, -0.002 (logit scale) for the binary data and -0.001 (log scale) for the count data. For the binary data, the value is taken from the correction of the article, which originally stated -0.003.
#'
#' The name refers to the snouters (Rhinogradentia), a fictitious order of mammals invented by the zoologist Gerolf Steiner.
#'
#' @format A data frame with 1108 observations of 34 variables:
#' \describe{
#'  \item{X, Y}{Coordinates of the grid cell (integer).}
#'  \item{rain}{Artificial environmental variable, can be thought of as annual rainfall; a function of altitude with a rain shadow in the east (numeric).}
#'  \item{djungle}{Artificial environmental variable, dominated by noise (integer).}
#'  \item{snouter1.1, snouter1.2, snouter1.3, snouter1.4, snouter1.5, snouter1.6, snouter1.7, snouter1.8, snouter1.9, snouter1.10}{Continuous responses, normal distribution.}
#'  \item{snouter2.1, snouter2.2, snouter2.3, snouter2.4, snouter2.5, snouter2.6, snouter2.7, snouter2.8, snouter2.9, snouter2.10}{Binary responses, 0 or 1.}
#'  \item{snouter3.1, snouter3.2, snouter3.3, snouter3.4, snouter3.5, snouter3.6, snouter3.7, snouter3.8, snouter3.9, snouter3.10}{Count responses, approximately Poisson distributed.}
#' }
#' @author Florian Hartig
#' @source Electronic appendix E5171 of Dormann et al. (2007)
#' @references Dormann, C. F. et al. (2007) Methods to account for spatial autocorrelation in the analysis of species distributional data: a review. Ecography 30, 609-628. \doi{10.1111/j.2007.0906-7590.05171.x}
#' @example inst/examples/snouter.R
"snouter"


#### Solomon Islands ####

#' Solomon Islands - Island Biogeography
#'
#' A classical data set of island biogeography: number of bird species on 52 islands, 50 of the Solomon Archipelago plus Ndeni and Espiritu Santo, as a function of the area and isolation of the island.
#'
#' @details The data combine Table 1 of Diamond and Mayr (1976) with Table 1 of Diamond, Gilpin and Mayr (1976). Distance is 0 for 37 islands for which the papers give no distance, because they have more than 50 species themselves or are within 6 miles of such an island. Malaita and San Cristobal also have more than 50 species, but have the distance of 30 miles from the second paper. As this coding depends on the number of species, be careful when interpreting an effect of Distance.
#'
#' Some island names are spelled differently in the papers: Bougainville (here Bougainsville), Buka (Bukka) and Banika (Baniko).
#'
#' @format A data frame with 52 observations of 4 variables:
#' \describe{
#'  \item{Island}{Island name (character).}
#'  \item{Species}{Number of resident land and fresh-water bird species that normally occur near sea level. Species confined to mountains are not included (integer).}
#'  \item{Area}{Island area in square miles, 0.0027 to 3317 (numeric). Strongly skewed, consider a log transformation.}
#'  \item{Distance}{Distance in miles to the nearest island with more than 50 species, 0 to 384 (numeric). 0 is a code for islands that are not isolated, see details.}
#' }
#' @author Florian Hartig
#' @references Diamond, J. M. and Mayr, E. (1976) Species-area relation for birds of the Solomon Archipelago. Proceedings of the National Academy of Sciences 73(1), 262-266. \doi{10.1073/pnas.73.1.262}
#'
#' Diamond, J. M., Gilpin, M. E. and Mayr, E. (1976) Species-distance relation for birds of the Solomon Archipelago, and the paradox of the great speciators. Proceedings of the National Academy of Sciences 73(6), 2160-2164. \doi{10.1073/pnas.73.6.2160}
#' @example inst/examples/solomonislands.R
"solomonislands"


#### Streams ####

#' Streams
#'
#' Water quality at 16 locations along a river, measured before and after a water treatment filter.
#'
#' @details The data are paired, each row belongs to one location. The source does not state which water quality variable was measured, nor its unit.
#'
#' @format A data frame with 16 observations of 2 variables:
#' \describe{
#'  \item{down}{Value after the water treatment filter (integer).}
#'  \item{up}{Value before the water treatment filter (integer).}
#' }
#' @author Florian Hartig
#' @source Statistics course APES, \url{https://raw.githubusercontent.com/biometry/APES/master/Data/Simone/streams.txt}
#' @example inst/examples/streams.R
"streams"


#### Students ####

#' Students
#'
#' Grades of students of two secondary schools in Portugal in the courses Math and Portuguese language, with social, family and study information from school reports and questionnaires. You can use it for some EDA or try to predict the final grade of the students.
#'
#' @details The original data consist of one table per course. This data set contains the students that could be matched in both tables. As the tables have no student ID, students were matched by the 13 variables school to internet below. This is not always unique. Therefore, 12 rows were removed in which the answers to the other questions (guardian to health) differ between the courses, because these rows combine two different students. The variables failures and paid were not compared, because they can differ between the courses.
#'
#' The remaining 20 variables were recorded in both courses and occur twice, with the suffix .x for Math and .y for Portuguese, e.g. G3.x and G3.y.
#'
#' G3 is strongly correlated with G1 and G2, because it is the final grade of the year.
#'
#' @format A data frame with 370 observations of 53 variables:
#' \describe{
#'  \item{school}{Student's school (binary: 'GP' - Gabriel Pereira or 'MS' - Mousinho da Silveira).}
#'  \item{sex}{Student's sex (binary: 'F' - female or 'M' - male).}
#'  \item{age}{Student's age (numeric: from 15 to 22).}
#'  \item{address}{Student's home address type (binary: 'U' - urban or 'R' - rural).}
#'  \item{famsize}{Family size (binary: 'LE3' - less or equal to 3 or 'GT3' - greater than 3).}
#'  \item{Pstatus}{Parent's cohabitation status (binary: 'T' - living together or 'A' - apart).}
#'  \item{Medu, Fedu}{Mother's and father's education (numeric: 0: none, 1: primary education (4th grade), 2: 5th to 9th grade, 3: secondary education or 4: higher education).}
#'  \item{Mjob, Fjob}{Mother's and father's job (nominal: 'teacher', 'health' care related, civil 'services' (e.g. administrative or police), 'at_home' or 'other').}
#'  \item{reason}{Reason to choose this school (nominal: close to 'home', school 'reputation', 'course' preference or 'other').}
#'  \item{nursery}{Attended nursery school (binary: yes or no).}
#'  \item{internet}{Internet access at home (binary: yes or no).}
#'  \item{guardian.x, guardian.y}{Student's guardian (nominal: 'mother', 'father' or 'other').}
#'  \item{traveltime.x, traveltime.y}{Home to school travel time (numeric: 1: <15 min., 2: 15 to 30 min., 3: 30 min. to 1 hour, or 4: >1 hour).}
#'  \item{studytime.x, studytime.y}{Weekly study time (numeric: 1: <2 hours, 2: 2 to 5 hours, 3: 5 to 10 hours, or 4: >10 hours).}
#'  \item{failures.x, failures.y}{Number of past class failures (numeric: from 0 to 3).}
#'  \item{schoolsup.x, schoolsup.y}{Extra educational support (binary: yes or no).}
#'  \item{famsup.x, famsup.y}{Family educational support (binary: yes or no).}
#'  \item{paid.x, paid.y}{Extra paid classes within the course subject (binary: yes or no).}
#'  \item{activities.x, activities.y}{Extra-curricular activities (binary: yes or no).}
#'  \item{higher.x, higher.y}{Wants to take higher education (binary: yes or no).}
#'  \item{romantic.x, romantic.y}{With a romantic relationship (binary: yes or no).}
#'  \item{famrel.x, famrel.y}{Quality of family relationships (numeric: from 1 - very bad to 5 - excellent).}
#'  \item{freetime.x, freetime.y}{Free time after school (numeric: from 1 - very low to 5 - very high).}
#'  \item{goout.x, goout.y}{Going out with friends (numeric: from 1 - very low to 5 - very high).}
#'  \item{Dalc.x, Dalc.y}{Workday alcohol consumption (numeric: from 1 - very low to 5 - very high).}
#'  \item{Walc.x, Walc.y}{Weekend alcohol consumption (numeric: from 1 - very low to 5 - very high).}
#'  \item{health.x, health.y}{Current health status (numeric: from 1 - very bad to 5 - very good).}
#'  \item{absences.x, absences.y}{Number of school absences (numeric: up to 75 in Math and 32 in Portuguese).}
#'  \item{G1.x, G1.y}{First period grade in the course (numeric: from 0 to 20).}
#'  \item{G2.x, G2.y}{Second period grade in the course (numeric: from 0 to 20).}
#'  \item{G3.x, G3.y}{Final grade in the course (numeric: from 0 to 20, output target).}
#' }
#' @author Florian Hartig
#' @source Cortez, P. (2008) Student Performance. UCI Machine Learning Repository. \doi{10.24432/C5TG7T} (CC BY 4.0), downloaded from \url{https://www.kaggle.com/datasets/uciml/student-alcohol-consumption}
#' @references Cortez, P. and Silva, A. (2008) Using Data Mining to Predict Secondary School Student Performance. In: Brito, A. and Teixeira, J. (eds) Proceedings of 5th FUture BUsiness TEChnology Conference (FUBUTEC 2008), 5-12. EUROSIS, Porto, Portugal.
#' @example inst/examples/students.R
"students"


#### Titanic ####

#' Titanic Data
#'
#' Survival of the passengers of the Titanic, which sank in 1912.
#'
#' @details The data set titanic3 was compiled by Thomas Cason, mainly from the Encyclopedia Titanica, and reflects the state of knowledge of August 1999.
#'
#' In numeric columns, missing values are NA. In the character columns cabin, embarked, boat and home.dest, they are empty strings ("").
#'
#' @format A data frame with 1309 observations of 14 variables:
#' \describe{
#'  \item{pclass}{Passenger class, 1 = first, 2 = second, 3 = third (integer).}
#'  \item{survived}{Did the passenger survive (integer, 1 = survived, 0 = died).}
#'  \item{name}{Passenger name (character).}
#'  \item{sex}{Passenger sex, female or male (character).}
#'  \item{age}{Passenger age in years, with fractions for infants (numeric; 263 NAs).}
#'  \item{sibsp}{Number of siblings / spouses aboard the Titanic (integer).}
#'  \item{parch}{Number of parents / children aboard the Titanic (integer).}
#'  \item{ticket}{Ticket number (character).}
#'  \item{fare}{Passenger fare in British pounds (numeric; 1 NA).}
#'  \item{cabin}{Cabin number (character; 1014 empty).}
#'  \item{embarked}{Port of embarkation, C = Cherbourg, Q = Queenstown, S = Southampton (character; 2 empty).}
#'  \item{boat}{Lifeboat in which the passenger was rescued (character; 823 empty).}
#'  \item{body}{Identification number of the body, for recovered victims (integer; 1188 NAs).}
#'  \item{home.dest}{Home / destination of the passenger (character; 564 empty).}
#' }
#' @author Florian Hartig
#' @source Data set titanic3 of the Department of Biostatistics, Vanderbilt University, now at \url{https://hbiostat.org/data/}
#' @example inst/examples/titanic.R
"titanic"


#### Titanic ####

#' Titanic Data for Machine Learning
#'
#' Passengers of the Titanic, prepared for a prediction task: survival is only given for 654 of the 1309 passengers, and is missing (NA) for the other 655.
#'
#' @details The missing values in survived are not a data error: they are withheld on purpose as the test set of the prediction task. The column boat of the original data is not included.
#'
#' @format A data frame with 1309 observations of 13 variables:
#' \describe{
#'  \item{pclass}{Passenger class, 1 = first, 2 = second, 3 = third (integer).}
#'  \item{survived}{Did the passenger survive (integer, 1 = survived, 0 = died; NA for the test data).}
#'  \item{name}{Passenger name (character).}
#'  \item{sex}{Passenger sex, female or male (factor).}
#'  \item{age}{Passenger age in years, with fractions for infants (numeric; 263 NAs).}
#'  \item{sibsp}{Number of siblings / spouses aboard the Titanic (integer).}
#'  \item{parch}{Number of parents / children aboard the Titanic (integer).}
#'  \item{ticket}{Ticket number (factor).}
#'  \item{fare}{Passenger fare in British pounds (numeric; 1 NA).}
#'  \item{cabin}{Cabin number (factor; 1014 with the empty level "").}
#'  \item{embarked}{Port of embarkation, C = Cherbourg, Q = Queenstown, S = Southampton (factor; 2 with the empty level "").}
#'  \item{body}{Body identification number (integer; 1188 NAs).}
#'  \item{home.dest}{Home / destination of the passenger (factor; 564 with the empty level "").}
#' }
#'
#' @author Florian Hartig, Maximilian Pichler
#' @source \url{https://hbiostat.org/data/}. The prediction task follows \url{https://www.kaggle.com/c/titanic}
#' @example inst/examples/titanic_ml.R
"titanic_ml"


#### Thickness ####

#' Thickness
#'
#' Simulated measurements of the thickness of coal seams at 75 locations, an example for spatially autocorrelated data.
#'
#' @details The locations and the thickness are the data set Sashelp.Thick of SAS/STAT, which simulates measurements in an approximately square area. The variables soil and dummy were added in the tutorial from which the data were downloaded.
#'
#' @format A data frame with 75 observations of 6 variables:
#' \describe{
#'  \item{ID}{Number of the location (integer).}
#'  \item{east, north}{Distance from the southwest corner of the area in eastern and northern direction, in units of 1000 feet (numeric).}
#'  \item{thick}{Thickness of the coal seam in feet (numeric).}
#'  \item{soil}{Soil quality (numeric; no unit documented).}
#'  \item{dummy}{Grouping variable with the constant value 1, needed for the specification of spatial correlation structures in some packages (integer).}
#' }
#' @author Andreas Ettner, Florian Hartig
#' @source \url{https://stats.oarc.ucla.edu/r/faq/how-do-i-model-a-spatially-autocorrelated-outcome/}
#' @references SAS/STAT User's Guide, Coal Seam Thickness Data, \url{https://support.sas.com/documentation/cdl/en/statug/66859/HTML/default/statug_sashelp_sect014.htm}
#' @example inst/examples/thickness.R
"thickness"


#### Volcano Island ####

#' Volcano Island
#'
#' Simulated ecological observations on a lonely volcano island
#'
#' @details
#'
#' We are looking at the Maunga Whau (Mt Eden), one of about 50 volcanos in the Auckland volcanic field.
#'
#' A crazy ecologist has created 100 permanent beetle observation plots across the volcano (random), and monitored them for 10 years, so you have one observation each year.
#'
#' We have also a bunch of other things going on. For example,
#'
#' * Actually, we have two types of beetles. The second type is much more complicated, I'm curious if you find out what's going on with them
#'
#' * There is the wind, which might depend on other variables
#'
#' * There are lizards on the island that eat beetles. The lizards always live at the same place, however, they are hard to spot, so that the ecologist didn't always notice them. However, every time they were spotted, they were also observed.
#'
#' * Moreover, the ecologist also did a beetle survival study each year at each site. Don't ask me how he did it, but you have get for each year and each site how many of 20 beetles survived.
#'
#' The main question of the study was to understand how beetle abundance depends on altitude.
#'
#' @section How the data were simulated:
#'
#' Only the terrain is real, all other variables are simulated. To not spoil the questions above, the simulation is not explained here, but in the script data-raw/DataCreationMaster.Rmd in the source repository. The script does not exactly reproduce the variable beetles2.
#'
#' @format A data frame with 1000 observations (100 plots in 10 years) of 16 variables:
#' \describe{
#'  \item{dataID}{Number of the observation (integer).}
#'  \item{plot}{Plot ID (factor, 100 levels).}
#'  \item{year}{Year of the observation, 1 to 10 (integer).}
#'  \item{x, y}{Position of the plot, as column and row of the elevation matrix \code{\link[datasets]{volcano}}, i.e. in units of 10 m (integer).}
#'  \item{altitude}{Altitude of the plot in m (numeric).}
#'  \item{habitatQuality}{Habitat quality of the plot, standardized scale (numeric).}
#'  \item{earth}{Property of the soil of the plot, spatially autocorrelated (numeric, no unit).}
#'  \item{sAltitude}{Altitude, scaled to mean 0 and standard deviation 1 (numeric).}
#'  \item{windMean}{Mean wind speed at the plot (numeric, no unit).}
#'  \item{windObs}{Wind speed during the observation (numeric, no unit).}
#'  \item{lizards}{Are there lizards at the plot (integer, 1 = yes, 0 = no)? Constant over time.}
#'  \item{lizardsObs}{Were lizards observed in this year (integer, 1 = yes, 0 = no)?}
#'  \item{beetles}{Number of beetles of the first type (integer).}
#'  \item{beetles2}{Number of beetles of the second type (integer).}
#'  \item{survivedOf20}{Number of beetles out of 20 that survived (integer).}
#' }
#' @author Florian Hartig
#' @example inst/examples/volcanoislandHelp.R
"volcanoisland"


#### Wine #####

#' Wine
#'
#' Physicochemical properties and sensory quality of 1599 red wines of the type vinho verde from the Minho region in Portugal, collected between 2004 and 2007.
#'
#' @details The data were prepared for machine learning. Compared to the original data, about 2 to 5 percent of the values of each predictor except alcohol are missing (NA), and the response quality is only given for 694 wines. For the other 905 wines, it is withheld on purpose as the test set of the prediction task.
#'
#' @format A data frame with 1599 observations of 12 variables:
#' \describe{
#'  \item{fixed.acidity}{Fixed acidity in g tartaric acid per dm3 (numeric).}
#'  \item{volatile.acidity}{Volatile acidity in g acetic acid per dm3 (numeric).}
#'  \item{citric.acid}{Citric acid in g per dm3 (numeric).}
#'  \item{residual.sugar}{Residual sugar in g per dm3 (numeric).}
#'  \item{chlorides}{Chlorides in g sodium chloride per dm3 (numeric).}
#'  \item{free.sulfur.dioxide}{Free sulfur dioxide in mg per dm3 (numeric).}
#'  \item{total.sulfur.dioxide}{Total sulfur dioxide in mg per dm3 (numeric).}
#'  \item{density}{Density in g per cm3 (numeric).}
#'  \item{pH}{pH of the wine (numeric).}
#'  \item{sulphates}{Sulphates in g potassium sulphate per dm3 (numeric).}
#'  \item{alcohol}{Alcohol in percent by volume (numeric).}
#'  \item{quality}{Response variable. Median of at least three blind ratings on a scale from 0 (very bad) to 10 (excellent); values in the data are 3 to 8, NA for the test data (integer).}
#' }
#'
#' @author Maximilian Pichler
#' @source Cortez, P., Cerdeira, A., Almeida, F., Matos, T. and Reis, J. (2009) Wine Quality. UCI Machine Learning Repository. \doi{10.24432/C56S3T} (CC BY 4.0)
#' @references Cortez, P., Cerdeira, A., Almeida, F., Matos, T. and Reis, J. (2009) Modeling wine preferences by data mining from physicochemical properties. Decision Support Systems 47(4), 547-553. \doi{10.1016/j.dss.2009.05.016}
#' @example inst/examples/wine.R
"wine"



#### SOEP ####
#' Data from the German Socio-Economic Panel
#'
#' SOEP practice dataset: income, education, employment, health and life satisfaction of 6,355 persons living in private households in Germany, interviewed yearly between 2015 and 2019. One row per person and year; not all persons took part in all years.
#'
#' @details The practice dataset is provided by the DIW Berlin for teaching. It is based on original SOEP data, but in significantly altered and fully anonymous form. Among others, random noise was added to the income variables, so results do not describe the German population.
#'
#' The data are suited to calculate panel-specific statistics (intra- and inter-individual correlations, transition rates) and to teach (panel) regression. The variable names are German.
#'
#' Negative codes for missing values in the original data were set to NA. The income variables have no NAs, because missing values were set to 0. The value 0 thus does not always mean that the person had no income.
#'
#' @format A data frame with 23,522 observations of 15 variables (all numeric):
#' \describe{
#'  \item{id}{Person ID.}
#'  \item{syear}{Survey year, 2015 to 2019.}
#'  \item{sex}{Sex, 0 = male, 1 = female.}
#'  \item{alter}{Age in years.}
#'  \item{anz_pers}{Number of persons in household (77 NAs).}
#'  \item{anz_kind}{Number of children in household (77 NAs).}
#'  \item{bildung}{Number of years of education (1,611 NAs).}
#'  \item{erwerb}{Employment status: 1 = full-time, 2 = part-time, 3 = training or apprenticeship, 4 = irregular or marginal employment, 5 = not employed, 6 = sheltered workshop for disabled people (2 NAs).}
#'  \item{branche}{Industry of the current occupation, code from 1 to 99 (9,936 NAs). The labels are in data-raw/practice_en/meta/variable_categories.csv in the source repository.}
#'  \item{gesund_org}{Subjective health, from 1 = very well to 5 = badly (102 NAs).}
#'  \item{lebensz_org}{Life satisfaction, from 0 = completely dissatisfied to 10 = completely satisfied (611 NAs).}
#'  \item{einkommenj1}{Gross income from main job per year.}
#'  \item{einkommenj2}{Gross income from secondary employment per year.}
#'  \item{einkommenm1}{Gross income from main job per month.}
#'  \item{einkommenm2}{Gross income from secondary employment per month.}
#' }
#' The currency of the income variables is not stated in the source (presumably Euro).
#'
#' @source SOEP Practice Dataset, Data from 2015-2019. 2022. DIW Berlin. \doi{10.5684/soep.practice.v36}, \url{https://www.diw.de/en/diw_01.c.836543.en/soep_practice_dataset.html}. Licensed under CC BY-SA 4.0. For this package, the value labels were removed.
#'
#' @author Florian Hartig
#' @example inst/examples/soep.R
"soep"


#### seedBank ####

#' Seed bank data
#'
#' @description
#' Soil seed bank of plant species in 17 calcareous grasslands along an elevational gradient in the Bavarian Alps, with environmental factors and plant traits.
#'
#' @details
#' The data come from Rosbakh, Chalmandrier et al. (2022); the environmental factors are from Rosbakh, Pichler et al. (2022). In both studies, soil samples were taken after snowmelt, and the seedlings that emerged from them in a greenhouse were counted. The data contain one row per site and species (286 species, 1312 combinations).
#'
#' The objective of this dataset is to identify which traits and environmental factors are responsible if species can naturally produce a seed bank. The ability to form seed banks is encoded as presence-absence and as a density.
#'
#' Until December 2026, this data set had 2213 rows, because 893 of the 1312 combinations were included more than once. Results based on the earlier data can therefore differ.
#'
#' Missing values: all traits except Endosperm are NA for 133 species without trait data (300 rows). Temp, Humidity, Nitrogen, Grazing and Endosperm are NA for 267 rows that are not in the table of environmental factors, although the first four have only one value per site.
#'
#' **Task:** Which environmental factors and traits explain the density or occurrence of a seed bank?
#'
#'
#' **Tip:**
#'
#' | Effects        | Variables                                                                         |
#' |-------------------------|----------------------------------------------|
#' | Response       | SBPA, SBDensity                                                                   |
#' | Fixed effects  | Altitude, SeedMass, SeedShape, SeedN, SeedPr, DormRank, Temp, Humidity, Nitrogen, Grazing |
#' | Random effects | Site, Species                                                                     |
#'
#'
#' Note that predictors and REs are "potential predictors" - it is not necessarily optimal to use them all.
#'
#' @format A data frame with 1312 observations of 36 variables. The units of the traits are not stated in the source; units marked with a question mark are inferred from the values.
#'
#' \describe{
#'  \item{Site}{Site ID, 17 sites (character).}
#'  \item{Altitude}{Altitude of the site in m a.s.l.}
#'  \item{Species}{Species name (character); the names match the tip labels of \code{\link{plantPhylo}}.}
#'  \item{SBPA}{Presence (1) or absence (0) of a soil seed bank of the species at the site.}
#'  \item{SBDensity}{Density of the soil seed bank, germinable seeds per square metre; 0 if SBPA = 0.}
#'  \item{SLA}{Specific leaf area (mm2 / mg?).}
#'  \item{CanopyHeight}{Canopy height (m?).}
#'  \item{LeafC}{Leaf carbon content (percent?).}
#'  \item{LeafN}{Leaf nitrogen content (percent?).}
#'  \item{Frost}{Foliar frost sensitivity, 1 to 100.}
#'  \item{SeedMass}{Seed mass (mg?).}
#'  \item{SeedShape}{Seed shape, variance of the seed dimensions: 0 = round, 0.2 = disk- or needle-shaped.}
#'  \item{SeedN}{Seed number, i.e. the number of seeds produced per ramet.}
#'  \item{SeedPr}{Seed projection, a measure of seed morphology.}
#'  \item{SRH}{Seed releasing height (m?).}
#'  \item{TV}{Terminal velocity of the seeds (m / s?).}
#'  \item{WingLoad}{Wing loading of the seeds.}
#'  \item{EpiStein}{Attachment potential of the seeds to the fur of Steinschaf sheep, 0 to 100.}
#'  \item{EpiCow}{Attachment potential to cows, 0 to 100.}
#'  \item{EpiMerino}{Attachment potential to Merino sheep, 0 to 100.}
#'  \item{Endozoo}{Potential for endozoochorous dispersal, 0 to 1.}
#'  \item{DormRank}{Dormancy 'depth', 0 to 1.}
#'  \item{T5}{Base germination temperature (degrees Celsius?).}
#'  \item{T50}{Temperature for 50% germination (degrees Celsius?).}
#'  \item{T95}{Temperature for 95% germination (degrees Celsius?).}
#'  \item{Jwidth}{Germination niche width (temperature), 0 to 1.}
#'  \item{MGT}{Mean germination time (days?).}
#'  \item{MGR}{Mean germination rate, approximately 1 / MGT.}
#'  \item{GSP}{Germination speed, strongly correlated with MGR.}
#'  \item{UNC}{Described in the source as synchrony of germination, but negatively correlated with SYN, so high values probably mean low synchrony (uncertainty).}
#'  \item{SYN}{Synchrony of germination, 0 to 1.}
#'  \item{Endosperm}{Presence of an endosperm in the seed (factor with levels 0 and 1, presumably 1 = present).}
#'  \item{Temp}{Landolt indicator value for temperature (T) of the site.}
#'  \item{Humidity}{Landolt indicator value for soil moisture (F) of the site.}
#'  \item{Nitrogen}{Landolt indicator value for soil nutrients (N) of the site.}
#'  \item{Grazing}{Grazing intensity of the site: 1 = no agricultural use, occasional grazing by sheep and wild ungulates, 2 = occasional extensive grazing by cows, 3 = permanent grazing by cows of a mountain dairy farm.}
#' }
#'
#' @note
#'
#' * start with lme4 (model checks are easier because of conditional simulations and the plotting option for residuals ~ random effects to identify random slopes (`plot(model, fitted(.)~sAltitude | Site))`)
#' * use `dispformula`in glmmTMB if there is heteroskedasticity
#' * scale your variables
#'
#' @references
#' Rosbakh, S., Chalmandrier, L., Phartyal, S., & Poschlod, P. (2022). Inferring community assembly processes from functional seed trait variation along elevation gradient. Journal of Ecology, 110(10), 2374-2387. \doi{10.1111/1365-2745.13955}
#'
#' Rosbakh, S., Pichler, M., & Poschlod, P. (2022). Machine-learning algorithms predict soil seed bank persistence from easily available traits. Applied Vegetation Science, 25(2), e12660. \doi{10.1111/avsc.12660}
#'
#' @example inst/examples/seedBank.R
#' @author Maximilian Pichler
"seedBank"


#### Plant Phylo ####
#' Plant Phylogeny
#'
#' @description
#' Dated phylogeny of 5122 plant taxa
#'
#' @details
#'
#' Can be used e.g. together with \code{\link{seedBank}}, whose species are all contained in the tree.
#'
#' This is the tree DaPhnE_01.tre of Durka and Michalski (2012). It covers the vascular plants of the British Isles, Germany, the Netherlands and Switzerland. The root and 1103 other internal nodes were dated from published studies, the other nodes were placed evenly between dated nodes. Rosbakh, Pichler and Poschlod (2022) used this phylogeny to analyze the seed bank data.
#'
#' @format An object of class "phylo" (see package ape) with 5122 tips and 3345 internal nodes. The tree contains polytomies. All tips have the same distance of 425.5 million years to the root. 4696 tip labels are species names with underscores, some of them hybrids or aggregates; the other 426 are names of families or other higher taxa.
#'
#' @source Ecological Archives E093-214, \url{https://esapubs.org/archive/ecol/E093/214/}
#' @references Durka, W. and Michalski, S. G. (2012) Daphne: a dated phylogeny of a large European flora for phylogenetically informed ecological analyses. Ecology 93(10), 2297. \doi{10.1890/12-0743.1}
#'
#' Rosbakh, S., Pichler, M., & Poschlod, P. (2022). Machine-learning algorithms predict soil seed bank persistence from easily available traits. Applied Vegetation Science, 25(2), e12660. \doi{10.1111/avsc.12660}
#'
#' @example inst/examples/plantPhylo.R
#' @author Maximilian Pichler
"plantPhylo"


#### nitrogen Plant ####
#' nitrogen Plant data
#'
#' Nitrogen content and stable isotopes in the leaves of 359 herbarium specimens of nine plant species, collected in the Bavarian Alps between 1807 and 2018. The data were used to reconstruct how nitrogen deposition and rising CO2 concentrations affected alpine plants.
#'
#' Question: How did foliar nitrogen change over time, and is the change explained by the CO2 concentration?
#'
#' @details For three specimens, Collectiondate and Year do not agree (SampleID MUC129, MUC105 and LSA2). CO2conc, 13Cair and VPD_Hpbg refer to Year. 85 of the dates are the 15th of a month, which may stand for specimens of which only the month is known. Three specimens of Horminum pyrenaicum have a date outside of the season (8 May 1907, 8 November 1920, 8 May 1927), possibly because day and month were exchanged. All these dates are given as in the source file.
#'
#' A question mark in Collectionsite stands for a special character that was lost in the source file.
#'
#' @format A data frame (tibble) with 359 observations of 23 variables. Units were not stated in the source file and follow from the usual definitions and the relations between the columns.
#' \describe{
#'  \item{Species}{Species name (character).}
#'  \item{Year}{Year of collection (numeric).}
#'  \item{Altitude}{Altitude of the collection site in m a.s.l. (numeric).}
#'  \item{Discr}{Carbon isotope discrimination in per mil (numeric).}
#'  \item{WUEi}{Intrinsic water use efficiency in micromol CO2 per mol H2O, calculated as CO2conc * (1 - cica) / 1.6 (numeric).}
#'  \item{WUEt}{Instantaneous water use efficiency (numeric; the unit is not documented).}
#'  \item{FoliarN}{Foliar nitrogen content in percent (numeric).}
#'  \item{FoliarC}{Foliar carbon content in percent (numeric).}
#'  \item{FoliarCN}{Foliar carbon to nitrogen ratio, approximately FoliarC / FoliarN (numeric).}
#'  \item{Foliad15N}{Foliar nitrogen stable isotope composition, delta 15N in per mil (numeric).}
#'  \item{Foliard13C}{Foliar carbon stable isotope composition, delta 13C in per mil (numeric).}
#'  \item{Foliard13C_corrALT2000}{Foliard13C corrected to an altitude of 2000 m (numeric).}
#'  \item{13Cair}{delta 13C of the atmospheric CO2 in the year of collection in per mil (numeric). As the name starts with a number, use backticks or quotes to access this column.}
#'  \item{cica}{Ratio of intercellular to ambient CO2 concentration (numeric).}
#'  \item{CO2conc}{Atmospheric CO2 concentration in the year of collection in ppm (numeric).}
#'  \item{VPD_Hpbg}{Vapour pressure deficit at Hohenpeissenberg (977 m a.s.l.) in the year of collection (numeric; the unit is not documented).}
#'  \item{VPD_Alt}{Vapour pressure deficit at the altitude of the collection site (numeric; the unit is not documented).}
#'  \item{SiteID}{Site ID, 1 to 72 (numeric).}
#'  \item{Collectiondate}{Date of collection (Date).}
#'  \item{Latitude, Longitude}{Coordinates of the collection site in decimal degrees (numeric).}
#'  \item{SampleID}{Sample ID (character); MCA39 occurs twice.}
#'  \item{Collectionsite}{Name of the collection site (character).}
#' }
#'
#' @references
#'
#' Rosbakh, S., Auerswald, K., & Poschlod, P. (2021). Rising CO2 concentrations reduce nitrogen availability in alpine grasslands. Ecological Indicators, 129, 107990. \doi{10.1016/j.ecolind.2021.107990}
#'
#' @author Maximilian Pichler
#' @example inst/examples/nitrogenPlant.R
"nitrogenPlant"



#### Scouting Ants ####
#' Scouting Ants data
#'
#' An experiment to test if there are scouting ants in the species Lasius niger.
#'
#'
#' @details The idea of this experiment was to see if there are certain individuals that do not follow pheromone trails (scouts). The idea for this originated because about 20% of the foragers of Lasius niger ignore pheromone trails (Koch and Czaczkes, 2020). The question is thus if they just often don't follow on average, or if there are specialized individuals that do not follow pheromone trails.
#'
#' In the experiments, ants were put 2 times in a y-maze. We want to see if their behaviour in the first visit predicts their behavior in the second visit. If that was the case, we would conclude that there are individuals that predictably do not follow pheromone trails (which may indicate that they are scouts, but could of course also mean that their sense of smell is impaired).
#'
#' Each row is one visit of one ant. There is no ID for the ants, but for the second visit, ant_group also contains the decision in the first visit. As all variables are categorical, many rows are identical. These are different ants, not errors.
#'
#' @format A data frame with 3785 observations of 9 variables:
#' \describe{
#'  \item{ant_group}{For the first visit, whether the ant followed the pheromone trail (AntsToPhero) or not (AntsNotPhero). For the second visit, the first and second decision, e.g. ToPhero>NotPhero (character).}
#'  \item{ant_group_main}{Aggregation of ant_group: Firstvisit for the first visit; for the second visit, split by the decision in the first visit (Secondvisit_1st_to_phero, Secondvisit_1st_not_phero) (character).}
#'  \item{first.visit}{1 if this is the first visit, 0 if it is the second (numeric).}
#'  \item{went.phero}{1 if the ant went towards the pheromone in this visit, 0 if it did not (numeric).}
#'  \item{phero.orientation}{Whether the arm of the Y-maze marked with a pheromone trail was facing into the room (towards.room) or towards the wall (towards.wall) (character).}
#'  \item{where.phero}{Whether the marked arm was on the right (R) or left (L), from the perspective of the Y-maze stem (character).}
#'  \item{Orientation}{Orientation of the Y-maze: left = the left arm faces the room, right = the left arm faces the wall (character; inferred from where.phero and phero.orientation).}
#'  \item{Treatment}{Side of the pheromone trail (L or R) in the first and second visit, e.g. LR = left in the first, right in the second visit (character).}
#'  \item{Colony}{ID of the colony, 15 colonies (character).}
#' }
#'
#' @note It may make sense to re-define factors / contrasts. For example, you could create a factor to see whether ants went left or right, or whether they switched their direction on the second visit.
#'
#' @example inst/examples/scoutingAnts.R
#' @source Supporting information of Koch and Czaczkes (2020)
#' @references Koch, A. and Czaczkes, T. J. (2020) No specialist pheromone-ignoring ants in Lasius niger. Ecological Entomology 46, 677-680. \doi{10.1111/een.12995}
#'
#' @author Florian Hartig
"scoutingAnts"


#### Snails ####
#' Snails data
#'
#' @description
#' Temporal and spatial distribution of (infected) freshwater snails from monthly surveys at 91 sites in the Niger River Valley, Niger, between 2011 and 2016
#'
#' @details
#'
#' The dataset comes from a study from Rabone et al., 2019 and includes information about the distribution of four snail species (healthy and infected) in the Niger River Valley. Freshwater snails are known to be intermediate hosts of schistosomiasis (a parasitic disease).
#'
#' The objective of Rabone et al., 2019 was to model the total abundance of the snail species as well as the proportion of the infected individuals. The hypothesis is that the total abundance and the infection depends on environmental and on seasonal factors. The data set contains 2928 of the 3931 records of the original data.
#'
#' 29 rows of visit 35 have the date 2016-01-29, whereas the other rows of this visit are from 28 October to 1 November 2014. This is probably an error in the original data, which also affects month, year and seas_wmo.
#'
#' In 4 rows, the number of infected B. truncatus is larger than 0 although the total number is 0. The same applies to Bulinus in 3 of these rows and to B. forskalii in 1. When you analyse the infection rate, use only rows with a total number larger than 0.
#'
#' **Scaled variables:** Temp_Water, water_speed_ms, water_depth, pH, Cond, PPM and wmo_prec are not stored in their original units. They were divided by a constant (their root mean square) with \code{scale(x, center = FALSE)} and are matrices with one column. The original values can be restored with the constant, which is stored as an attribute, e.g. \code{as.vector(snails$pH) * attr(snails$pH, "scaled:scale")}. The units below refer to the restored values. All other variables are not scaled.
#'
#' **Task:**
#' Rabone et al., 2019 found differences for the species. Start with one species (total abundance + infection rate) and if you have time, go for other species.
#'
#' **Tip:**
#'
#' | Effects        | Variables                                                                              |
#' |------------------------|-----------------------------------------------|
#' | Response       | Bulinus_tot, BP_tot, BF_tot, BT_tot                                                    |
#' | Fixed effects  | Temp_Water, pH, water_speed_ms, water_depth, Cond, wmo_prec, locality, site_type, year |
#' | Random effects | locality, site_irn, coll_date                                                          |
#' | offset         | duration                                                                               |
#'
#' @format A data frame with 2928 observations of 43 variables. In the water variables (Temp_Air to PPM), 17 to 28 percent of the values are NA.
#' \describe{
#'  \item{locality}{Nearby village, 20 in total (character).}
#'  \item{site_irn}{Site code (factor, 91 levels).}
#'  \item{visit_no}{Number of the monthly survey, from 1 (July 2011) to 48 (January 2016) (factor).}
#'  \item{Bulinus_tot}{Number of collected snails of the genus Bulinus, all species (integer).}
#'  \item{Bulinus_pos_tot}{Number of these snails that were positive for infection (integer).}
#'  \item{coll_date}{Collection date (Date).}
#'  \item{month}{Month of collection (factor).}
#'  \item{BP_tot, BP_pos_tot}{Number of collected Biomphalaria pfeifferi, total and positive for infection (integer).}
#'  \item{BF_tot, BF_pos_tot}{Number of collected Bulinus forskalii, total and positive for infection (integer).}
#'  \item{BT_tot, BT_pos_tot}{Number of collected Bulinus truncatus, total and positive for infection (integer).}
#'  \item{BT_prev, BF_prev}{Prevalence of infection in B. truncatus and B. forskalii, positive / total * 100 (numeric); NA if no snails were collected.}
#'  \item{bp_pres, bt_pres, bf_pres}{Presence (1) or absence (0) of B. pfeifferi, B. truncatus and B. forskalii (factor, integer and factor).}
#'  \item{site_type}{Type of site: can.2 = secondary irrigation canal, canal.3 = tertiary irrigation canal, rice.p = rice paddy, pond, river, rivulet or spillway (character).}
#'  \item{L_tot}{Number of collected Lymnaea natalensis (integer; 1 NA).}
#'  \item{Temp_Air}{Air temperature in degrees Celsius (numeric).}
#'  \item{Temp_Water}{Water temperature in degrees Celsius (scaled).}
#'  \item{water_speed_ms}{Water speed in m per second (scaled).}
#'  \item{water_depth}{Water depth in m (scaled; the original data are in cm).}
#'  \item{pH}{pH of the water (scaled). The restored values range from 2.9 to 14, so there are probably measurement errors.}
#'  \item{Cond}{Conductivity of the water, according to the source in ppm (scaled).}
#'  \item{PPM}{Described in the source as "ppm water param data value" (scaled).}
#'  \item{Latitude.verb, Longitude.verb}{Coordinates as recorded in the field in decimal degrees (numeric; 2579 NAs).}
#'  \item{Stagnante}{No flow of the water, Y = yes, n = no (character; missing values are NA or an empty string).}
#'  \item{wmo_min_temp, wmo_max_temp, wmo_av_temp}{Minimum, maximum and average air temperature of the day at the weather station Niamey in degrees Celsius (numeric).}
#'  \item{wmo_prec}{Precipitation of the day at the weather station (scaled). According to the source in cm, but the restored values up to 67 suggest mm.}
#'  \item{seas_wmo}{Season, wet = May to September, dry = October to April (character).}
#'  \item{duration}{Duration of the sampling in minutes (numeric; 395 NAs).}
#'  \item{Heure}{Time of the survey (factor; 2772 NAs).}
#'  \item{water_level.v}{Water level as recorded: low, med, high, in flood or puddles (character; missing values are NA or an empty string).}
#'  \item{water_level3}{Water level edited to the 3 levels low, med and high (character; missing values are an empty string).}
#'  \item{tz}{Time zone, always Africa/Niger (character).}
#'  \item{year}{Year of collection (numeric).}
#'  \item{Latitude, Longitude}{Coordinates of the site in decimal degrees (numeric; 4 NAs).}
#' }
#'
#' @note
#'
#' * start with lme4 (model checks are easier because of conditional simulations and the plotting option for residuals ~ random effects to identify random slopes (`plot(model, fitted(.)~sTemp_Water | coll_date))`)
#' * check for underdispersion
#' * check for temporal or spatial trends/autocorrelation
#' * scale your variables
#'
#' @source \url{https://github.com/howlerMoonkey/Niger_snail_survey_data_analysis}
#' @references
#' Rabone, M., Wiethase, J. H., Allan, F., Gouvras, A. N., Pennance, T., Hamidou, A. A., ... & Rollinson, D. (2019). Freshwater snails of biomedical importance in the Niger River Valley: evidence of temporal and spatial patterns in abundance, distribution and infection with Schistosoma spp. Parasites & Vectors, 12, 498. \doi{10.1186/s13071-019-3745-8}
#'
#' @example inst/examples/snails.R
#'
#' @author Maximilian Pichler
"snails"


#### Rats ####

#' Hormone Therapy with Rats
#'
#' Growth of 50 rats after treatment with a drug that inhibits testosterone production, with up to 7 measurements per rat.
#'
#' @details This is data from a study on the effect of testosterone on rat growth. 50 rats (subject) were randomly assigned to either control, or low / high doses of Decapeptyl, which inhibits testosterone production. The assignment to groups is provided both as a single variable (group) and as dummy coding (control, low, high).
#'
#' The experiment started when rats were 45 days old, and size measurements of the head were taken with an x-ray at days 50 60 70 80 90 100 110, so that each rat was to be measured 7 times; only 22 rats have all 7 values.
#'
#' The dataset is originally from Molenberghs and Verbeke (2000), downloaded from Fahrmeir et al., 2013.
#'
#' @references Fahrmeir, L., Kneib, T., Lang, S., and Marx, B. (2013). Regression: Models, methods and applications. Springer Berlin Heidelberg doi:10.1007/978-3-642-34333-9.
#'
#' Molenberghs, G., and Verbeke, G. (2000). Linear mixed models for longitudinal data. Springer, New York, NY doi:10.1007/978-1-4419-0300-6.
#' @format A data frame with 350 observations of 12 variables (50 rats, 7 time points):
#' \describe{
#'  \item{subject}{Rat ID (integer).}
#'  \item{group}{Treatment: 1 = low dose, 2 = high dose, 3 = control (integer).}
#'  \item{response}{Head size measured by x-ray (numeric); 98 values are missing.}
#'  \item{time}{Age of the rat in days (integer).}
#'  \item{transf_time}{Transformed age, log(1 + (time - 45) / 10) (numeric).}
#'  \item{eff}{Not described in the source (numeric); missing where response is missing.}
#'  \item{low, high, control}{Dummy coding of group (integer).}
#'  \item{lowtime, hightime, controltime}{transf_time multiplied by the respective dummy variable (numeric).}
#' }
#' @source \url{https://www.uni-goettingen.de/de/551625.html}
#' @author Florian Hartig
#' @example inst/examples/rats.R
"rats"


#### GPA ####

#' GPA data
#'
#' The GPA (college grade point average) data is a simulated longitudinal data set in which 200 college students and their GPA have been followed 6 consecutive semesters. It is the example of the chapter on longitudinal data in Hox et al. (2017).
#'
#' @format A data frame with 1200 observations of 10 variables (200 students, 6 semesters):
#' \describe{
#'  \item{student}{Student ID (factor, 200 levels).}
#'  \item{occas}{Semester, from "year 1 semester 1" to "year 3 semester 2" (factor).}
#'  \item{gpa}{GPA of the student in this semester (numeric).}
#'  \item{job}{Hours worked in a job in this semester (factor). Only the levels 1 hour, 2 hours and 3 hours occur; the levels "no job" and "4 or more hours" are empty.}
#'  \item{sex}{Sex of the student, male or female (factor).}
#'  \item{highgpa}{High school GPA, one value per student (numeric).}
#'  \item{admitted}{Whether the student was admitted to university, yes or no (factor); NA for 64 students.}
#'  \item{year}{Year, 1 to 3 (numeric).}
#'  \item{semester}{Semester within the year, 1 or 2 (factor).}
#'  \item{occasion}{Semester as a number from 0 to 5 (numeric).}
#' }
#' year, semester and occasion are a re-coding of occas that was added for convenience.
#'
#' @references Hox, J. J., Moerbeek, M. and van de Schoot, R. (2017) Multilevel Analysis: Techniques and Applications. 3rd edition. Routledge. \doi{10.4324/9781315650982}
#' @example inst/examples/gpa.R
#'
#' @author Florian Hartig
"gpa"


#### Elephant ####


#' Elephant
#'
#' Species distribution and prediction data for the African elephant (Loxodonta africana), originally from Angelov (2020). The dataset was used in Ryo et al. (2021) to demonstrate the idea of explainable AI.
#'
#' @details The presences are records from the Global Biodiversity Information Facility (GBIF). The absences are not observed: they are randomly selected background points from the source script. 601 of the presences are repeats of other rows, i.e. their environmental values are identical. Take this into account when you split the data for validation.
#'
#' The environmental data consist of 19 bioclimatic variables, called bio1 through bio19 (see \url{https://www.worldclim.org/data/bioclim.html} for a description of the variables). For example, bio1 is the annual mean temperature. All variables were scaled to mean 0 and standard deviation 1 over the area of predictionData, so the values are not in the original units.
#'
#' @format A list with two elements:
#' \describe{
#'  \item{occurenceData}{A data.frame with 2991 rows and 20 variables: Presence (integer, 1 = presence (991 rows), 0 = background point (2000 rows)) and the environmental predictors bio1 to bio19.}
#'  \item{predictionData}{A RasterBrick (package raster) with the environmental predictors bio1 to bio19 for spatial predictions: 271 x 253 cells with a resolution of 1/6 degree, covering 2 degrees W to 40 degrees E and 34 degrees S to 11 degrees N.}
#' }
#'
#' @source Angelov, B. (2020) interpretable_sdm. Zenodo. \doi{10.5281/zenodo.4048271}
#' @references Ryo, M., Angelov, B., Mammola, S., Kass, J. M., Benito, B. M. and Hartig, F. (2021) Explainable artificial intelligence enhances the ecological interpretability of black-box species distribution models. Ecography 44, 199-205. \doi{10.1111/ecog.05360}
#' @example inst/examples/elephant.R
#'
#' @author Maximilian Pichler, Florian Hartig
"elephant"


#### Elemental ####

#' Elemental
#'
#' Elemental composition (e.g. nitrogen, phosphorus, carbon) of the leaves of four boreal plant species, sampled in 2016 and 2017 in forests in and around Terra Nova National Park, Newfoundland, Canada.
#'
#' @details The data were collected by the Terrestrial Ecology Research Group of the Memorial University of Newfoundland. The four sites are forest stands of different age. Geissinger et al. (2022) used the data to compare linear models of transformed proportions with beta regression.
#'
#' 107 combinations of plot and species were sampled in both years. These samples have the same SampleID and are not independent.
#'
#' @format A data frame with 524 observations of 27 variables. The units are those of the metadata of the data set, except for BiomassSum.
#' \describe{
#'  \item{X}{Row number (integer).}
#'  \item{SampleID}{Site, trap and species, e.g. BL_F5_ABBA. Not unique, see details (character).}
#'  \item{PlotName}{Site name and trap (character).}
#'  \item{Site}{Site: BL = Bloomfield, DP = Dunphys Pond, TN = Terra Nova North, UNI = Unicorn (character).}
#'  \item{TrapName}{Trap line and number of the plot in the sampling grid of the site (character).}
#'  \item{Species}{Species: ABBA = Abies balsamea (balsam fir), ACRU = Acer rubrum (red maple), BEPA = Betula papyrifera (white birch), VAAN = Vaccinium angustifolium (lowbush blueberry) (character).}
#'  \item{BiomassSum}{Estimated leaf biomass of the species in the plot in g per plot of 401.15 square metres (numeric). The metadata state g per square metre, but this does not fit Qty_C, Qty_N and Qty_P.}
#'  \item{Year}{Year of sampling, 2016 or 2017 (integer).}
#'  \item{N, P, K, Mg, Ca, C}{Content of nitrogen, phosphorus, potassium, magnesium, calcium and carbon in the sample in percent (numeric).}
#'  \item{N_dec, P_dec, C_dec}{N, P and C as proportions, i.e. divided by 100 (numeric).}
#'  \item{Qty_C, Qty_N, Qty_P}{Biomass of the element in g per square metre, i.e. BiomassSum multiplied by the proportion of the element and divided by the plot area of 401.15 square metres (numeric).}
#'  \item{Molar_C, Molar_N, Molar_P}{Qty_C, Qty_N and Qty_P divided by the molar mass of the element (numeric).}
#'  \item{CNRatio, CPRatio, NPRatio}{Molar ratios of the elements (numeric).}
#'  \item{N_arc}{Arcsine square root transformation of N_dec (numeric).}
#' }
#'
#' @references Geissinger, E. A., Khoo, C. L. L., Richmond, I. C., Faulkner, S. J. M. and Schneider, D. C. (2022) A case for beta regression in the natural sciences. Ecosphere 13(2), e3940. \doi{10.1002/ecs2.3940}
#'
#' Richmond, I. C. et al. (2021) Temporal variation and its drivers in the elemental traits of four boreal plant species. Journal of Plant Ecology 14(3), 398-413. \doi{10.1093/jpe/rtaa103}
#' @example inst/examples/elemental.R
#'
#' @author Florian Hartig
"elemental"


#### Elk ####

#' Elk
#'
#' Data of elk presence in Canada
#'
#' @details The dataset contains presence / absence data of elks in Canada. The original source of the data is not documented, nor is the way in which the absences were selected. There are as many absences as presences (1924 each), so predicted probabilities depend on this ratio and are not probabilities of occurrence.
#'
#' 533 of the rows are repeats of other rows with identical values in all variables, 508 of them presences.
#'
#' An interesting goal for an analysis is to examine the effect of roads on elk presence, where one can find effect sizes switching (Simpson's paradox) depending on what covariates are adjusted for.
#'
#' @format A data frame with 3848 observations of 6 variables:
#' \describe{
#'   \item{dist_roads}{Distance of the observation to the next road in m (numeric). The values are distances on a 30 m grid; 0 presumably means that the location is in a cell with a road.}
#'   \item{NDVI}{Normalised Difference Vegetation Index = greenness of the vegetation, proxy for vegetation health and productivity (integer). The values from 3700 to 8633 are not on the usual scale from -1 to 1, probably they are multiplied by 10000.}
#'   \item{ruggedness}{Unevenness of the terrain (numeric). The definition is not documented. The values are square roots of integers, which fits a terrain ruggedness index calculated as the square root of the summed squared differences in elevation to the neighbouring cells, presumably in m.}
#'   \item{dem}{Digital elevation model = elevation (integer), presumably in m.}
#'   \item{presence}{0 = absence / 1 = presence of elks at the location (numeric).}
#'   \item{habitat}{Factor with two levels: "forest","open".}
#' }
#'
#' @source The same file is used in the statistics course APES, \url{https://github.com/biometry/APES/tree/master/Data/Simone}
#' @example inst/examples/elk.R
#'
#' @author Florian Hartig
"elk"


#### Melanoma ####

#' Melanoma
#'
#' Survival from malignant melanoma
#'
#' In the period 1962-1977, 205 patients with malignant melanoma had a radical operation at Odense University Hospital, Denmark. All patients were followed until the end of 1977.
#'
#' The same 205 patients are in \code{boot::melanoma}, which does not contain the variables level, ici and ecel.
#'
#' @format A data frame with 205 observations of 9 variables:
#' \describe{
#'   \item{DC}{Death / censoring indicator; 1 = died from melanoma, 2 = still alive and 3 = died from causes unrelated to their melanoma.}
#'   \item{time}{Survival time in days since the operation, possibly censored.}
#'   \item{level}{Level of invasion, 0, 1 or 2.}
#'   \item{ici}{Inflammatory cell infiltration (ICI), 0, 1, 2 or 3.}
#'   \item{ecel}{Presence of epithelioid cells, 1 = no, 2 = yes.}
#'   \item{ulcer}{Indicator of ulceration; 1 = present, 0 = absent.}
#'   \item{thickness}{Tumour thickness in mm.}
#'   \item{sex}{The patient's sex; 1 = male, 0 = female.}
#'   \item{age}{Age in years at the time of the operation.}
#' }
#' @author Florian Hartig
#' @source Data sets of Andersen, P. K. and Skovgaard, L. T. (2010) Regression with Linear Predictors. Springer, \doi{10.1007/978-1-4419-7170-8}; originally downloaded from \url{http://publicifsv.sund.ku.dk/~linearpredictors/?page=datasets&dataset=Melanoma}.
#' @example inst/examples/melanoma.R
"melanoma"
