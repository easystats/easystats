path <- c(
  "https://github.com/DominiqueMakowski/DominiqueMakowski.github.io/blob/master/content/authors/dominique-makowski/avatar.png?raw=true",
  "https://avatars.githubusercontent.com/u/26301769?v=4",
  "https://avatars.githubusercontent.com/u/35330040?v=4",
  "https://avatars.githubusercontent.com/u/11330453?v=4",
  "https://avatars.githubusercontent.com/u/4773225?v=4",
  "https://avatars.githubusercontent.com/u/13123390?v=4",
  # "https://www.uni.lu/wp-content/uploads/sites/8/2024/03/Etienne-Bacher.jpg",
  "https://avatars.githubusercontent.com/u/52219252?v=4"
)

img <- magick::image_read(path) |>
  magick::image_resize("400x") |>
  magick::image_annotate(c("Makowski", "Lüdecke", "Ben-Shashar", "Patil", "Wiernik", "Thiérault", "Bacher"),
    size = 30, color = "white", gravity = "South"
  )
img


img_h <- img |>
  magick::image_montage(geometry = "x400+0+0", tile = "7x1", shadow = FALSE)
img_h
magick::image_write(img_h, "maintainers.png", format = "png")

imh_v <- img |>
  magick::image_montage(geometry = "x400+0+0", tile = "1x7", shadow = FALSE)
imh_v
magick::image_write(imh_v, "maintainers_v.png", format = "png")
