# Creates the package logo (man/figures/logo.svg) and the favicons of the pkgdown site
# (pkgdown/favicon). Run from the package folder:
#   Rscript data-raw/logo.R
# Needs the package systemfonts, a TeX installation with the font below (found with kpsewhich)
# and a Chromium-based browser (Chrome or Edge), which renders the PNG files; set the
# environment variable CHROME if it is not found.
# Last run with R 4.6.2 on Windows.
#
# Motif: specimens as data points of a scatterplot on graph paper. The positions are decoration
#   and do not show a dataset. The favicons show only the axes and the butterfly.
# Font: TeX Gyre Schola Bold 2.005 (B. Jackowski and J. M. Nowacki, GUST Font License), part of
#   TeX Live and MiKTeX (package tex-gyre), https://www.gust.org.pl/projects/e-foundry/tex-gyre/schola.
#   It is converted to paths, so that the logo does not need the font.

logoFile <- "man/figures/logo.svg"
faviconDir <- "pkgdown/favicon"
fontFile <- system2("kpsewhich", "texgyreschola-bold.otf", stdout = TRUE)
if (length(fontFile) != 1) stop("Font texgyreschola-bold.otf not found; install the TeX package tex-gyre")

chrome <- Filter(file.exists, c(Sys.getenv("CHROME"), Sys.which(c("google-chrome", "chromium", "msedge")),
  "C:/Program Files/Google/Chrome/Application/chrome.exe", "C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe",
  "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"))[1]
if (is.na(chrome)) stop("No Chrome or Edge found; set the environment variable CHROME")

wood <- "#4B3A30"; dark <- "#3A2E27"; card <- "#F6F0E1"; grid <- "#DDD3BC"
moss <- "#6F7F4F"; rust <- "#A3603F"; slate <- "#5B7384"; ochre <- "#C09A4E"; plum <- "#7A4F5C"; tan <- "#C79A6B"

## SVG elements; the canvas is 866 x 1000 ---------------------------------------

num <- function(x) formatC(x, format = "f", digits = 1, drop0trailing = TRUE)
points2path <- function(x, y, close = TRUE)
  paste0("M", paste(num(x), num(y), collapse = "L"), if (close) "Z")
shape <- function(d, fill) sprintf('<path d="%s" fill="%s" fill-rule="evenodd"/>', d, fill)
stroke <- function(d, col, width, dash = "none") sprintf(
  '<path d="%s" fill="none" stroke="%s" stroke-width="%s" stroke-linecap="round" stroke-linejoin="round" stroke-dasharray="%s"/>',
  d, col, width, dash)
ellipse <- function(x, y, rx, ry, fill) sprintf('<ellipse cx="%s" cy="%s" rx="%s" ry="%s" fill="%s"/>', x, y, rx, ry, fill)
place <- function(symbol, x, y, scale, angle = 0, mirror = 1) c(
  sprintf('<g transform="translate(%s %s) rotate(%s) scale(%s %s)">', x, y, angle, mirror * scale, scale), symbol, "</g>")
hexagon <- function(r) {
  a <- pi / 180 * (seq(0, 300, 60) - 90)
  points2path(433 + r * cos(a), 500 + r * sin(a))
}
# content clipped to the hexagon, with the border drawn on top of it
hexSticker <- function(content, border) c(
  sprintf('<clipPath id="hex"><path d="%s"/></clipPath>', hexagon(499)),
  '<g clip-path="url(#hex)">', shape(hexagon(500), card), content, "</g>",
  shape(paste0(hexagon(500), hexagon(500 - border)), wood))
writeSVG <- function(file, content, viewBox = "0 0 866 1000") writeLines(c(
  sprintf('<svg xmlns="http://www.w3.org/2000/svg" viewBox="%s">', viewBox), content, "</svg>"), file)

# text as one path, centred at x and scaled to the given width
textPath <- function(text, x, y, width, fill) {
  s <- systemfonts::shape_string(text, path = fontFile, size = 200, res = 72)$shape
  o <- systemfonts::glyph_outline(s$index, path = fontFile, size = 200, tolerance = 0.2)
  o$x <- o$x + s$x_offset[o$glyph]
  k <- width / diff(range(o$x))
  o$x <- (o$x - min(o$x)) * k + x - width / 2
  o$y <- y - o$y * k
  shape(paste(vapply(split(o, list(o$contour, o$glyph), drop = TRUE), function(p) points2path(p$x, p$y), ""), collapse = ""), fill)
}

## Specimens, about 100 x 100, centred at 0 -------------------------------------

leaf <- c(shape("M0 40C-40 18 -34 -24 0 -52C34 -24 40 18 0 40Z", moss),
  stroke("M0 54V-40M0 24L-20 8M0 24L20 8M0 4L-20 -13M0 4L20 -13M0 -16L-13 -29M0 -16L13 -29", card, 4))
feather <- c(shape("M-6 34C-30 6 -20 -40 14 -56C32 -26 26 14 2 34L4 20L-4 24Z", slate),
  stroke("M-10 56C-4 20 2 -14 12 -44M-2 18L-15 6M1 0L-15 -13M5 -16L-7 -29M0 12L16 2M3 -4L20 -14M7 -20L21 -30", dark, 3))
beetle <- c(
  stroke("M-18 -8L-40 -20L-46 -34M18 -8L40 -20L46 -34M-22 10L-46 12M22 10L46 12M-18 28L-38 42L-40 54M18 28L38 42L40 54M-6 -44L-18 -58M6 -44L18 -58", dark, 4),
  ellipse(0, -38, 11, 10, dark), shape("M-20 -14C-22 -34 -10 -37 0 -37C10 -37 22 -34 20 -14Z", dark),
  shape("M0 -12C-34 -14 -32 44 0 52C32 44 34 -14 0 -12Z", moss), stroke("M0 -12V51", dark, 3.2),
  ellipse(c(-14, 14, -12, 12), c(6, 6, 28, 28), 4.6, 4.6, dark))
butterfly <- function(front, back) {
  wing <- c(shape("M2 -6C16 -46 48 -48 54 -36C58 -16 34 4 3 4Z", front), shape("M2 2C28 0 44 14 38 32C30 48 8 34 2 12Z", back),
    ellipse(c(38, 26), c(-28, 22), c(5, 4), c(5, 4), dark))
  c(wing, place(wing, 0, 0, 1, mirror = -1), stroke("M0 -20L-12 -42M0 -20L12 -42", dark, 2.6), ellipse(0, 3, 4.5, 26, dark))
}
shell <- local({                               # logarithmic spiral, the last turn is filled
  a <- seq(0, 6.2 * pi, 0.12)
  r <- 46 * exp(0.17 * (a - max(a)))
  x <- r * cos(a + 0.55); y <- r * sin(a + 0.55)
  x <- x - mean(range(x)); y <- y - mean(range(y))
  last <- a > max(a) - 2 * pi
  c(shape(points2path(x[last], y[last]), tan), stroke(points2path(x, y, close = FALSE), dark, 4.5))
})
lizard <- local({                              # width of the body along a curved line
  t <- seq(0, 1, 0.02)
  x <- 13 * sin(t * 6.2 + 0.4) * (0.25 + t); y <- -54 + 112 * t
  w <- 1.2 * approx(c(0, .05, .12, .18, .3, .45, .55, .75, 1), c(2, 7, 8.5, 5.5, 9.5, 9, 5, 3, 0.8), t)$y
  c(stroke("M4 -24L-18 -32L-24 -44M8 -24L26 -16L34 -28M0 -6L-20 2L-18 18M8 -6L24 8L18 22", plum, 6),
    shape(points2path(c(x - w, rev(x + w)), c(y, rev(y))), plum))
})

## Logo -------------------------------------------------------------------------

dir.create(dirname(logoFile), recursive = TRUE, showWarnings = FALSE)
writeSVG(logoFile, hexSticker(border = 23, c(
  stroke(paste0(c(sprintf("M%s 0V720", seq(33, 833, 50)), sprintf("M0 %sH866", seq(0, 700, 50))), collapse = ""), grid, 2.5),
  stroke("M133 270V690H733", dark, 9), stroke("M170 640L690 215", rust, 8, "1 20"),
  place(shell, 232, 603, 0.85), place(beetle, 262, 470, 0.95, -20), place(leaf, 372, 580, 1, 35),
  place(butterfly(ochre, rust), 400, 395, 1.2, 12), place(feather, 520, 480, 1.15, 10), place(lizard, 655, 412, 1.2, 15),
  place(butterfly(slate, plum), 585, 255, 1.3, -12),
  shape("M0 712H866V1000H0Z", wood), textPath("EcoData", 433, 820, 440, card))))

## Favicons; file names as expected by pkgdown ----------------------------------

dir.create(faviconDir, recursive = TRUE, showWarnings = FALSE)
favicon <- function(name) file.path(faviconDir, name)
motif <- c(stroke("M190 270V730H690", dark, 44), place(butterfly(ochre, rust), 460, 480, 4, 12))
writeSVG(favicon("favicon.svg"), hexSticker(motif, border = 60), "-67 0 1000 1000")
appleSVG <- tempfile(fileext = ".svg")         # iOS fills transparent areas with black and rounds the corners
writeSVG(appleSVG, c(shape("M-67 0H933V1000H-67Z", card), place(motif, -87, -100, 1.2)), "-67 0 1000 1000")

renderPNG <- function(svg, png, size) {
  html <- tempfile(fileext = ".html")
  writeLines(c("<style>body{margin:0}svg{display:block}</style>",
    sub("<svg", sprintf('<svg width="%s" height="%s"', size, size), readLines(svg))), html)
  png <- file.path(normalizePath(dirname(png), "/"), basename(png))
  unlink(png)                                  # so that a failed rendering is noticed
  system2(chrome, c("--headless", "--disable-gpu", "--hide-scrollbars", "--default-background-color=00000000",
    paste0("--user-data-dir=", shQuote(file.path(tempdir(), "chrome"))), sprintf("--window-size=%s,%s", size, size),
    paste0("--screenshot=", shQuote(png)), shQuote(paste0("file:///", utils::URLencode(normalizePath(html, "/"))))),
    stdout = FALSE, stderr = FALSE)
  stopifnot(file.exists(png))
}
renderPNG(favicon("favicon.svg"), favicon("favicon-96x96.png"), 96)
renderPNG(appleSVG, favicon("apple-touch-icon.png"), 180)

# an ICO file is a 22 byte header followed by a PNG
pngFile <- tempfile(fileext = ".png")
renderPNG(favicon("favicon.svg"), pngFile, 48)
png <- readBin(pngFile, "raw", file.size(pngFile))
con <- file(favicon("favicon.ico"), "wb")
writeBin(c(0L, 1L, 1L), con, size = 2, endian = "little")
writeBin(as.raw(c(48, 48, 0, 0)), con)
writeBin(c(1L, 32L), con, size = 2, endian = "little")
writeBin(c(length(png), 22L), con, size = 4, endian = "little")
writeBin(png, con)
close(con)

writeLines('{"name": "EcoData", "icons": [{"src": "favicon-96x96.png", "sizes": "96x96", "type": "image/png"}]}',
  favicon("site.webmanifest"))
