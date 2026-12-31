
@{<NOTE>
<TITLE>Loading data from an image file</TITLE>
<HEAD1>Loading data from an image file</HEAD1>
An image file is like a matrix of small tiles
called <TERM>pixel</TERM>s (short for picture elements).
Each pixel is of a single colour.

<HEAD2>Image to numbers</HEAD2>

<PY>
from PIL import Image
import numpy as np

img = Image.open("photo.jpg")

# Convert to RGB (three channels)
img = img.convert("RGB")

# Extract pixel values
pixels = np.array(img)

print("Dimensions:", pixels.shape)
print(pixels)
</PY>

<PY>
import pandas as pd

height, width, channels = pixels.shape

df = pd.DataFrame(
    pixels.reshape(-1, 3),
    columns=["Red", "Green", "Blue"]
)

df.insert(0, "Y", np.repeat(np.arange(height), width))
df.insert(0, "X", np.tile(np.arange(width), height))

print(df)
</PY>

Some images have an alpha channel.

<EXR>Replace RGB with RGBA. And use 4 channels in that order.</EXR>
<PY>
from PIL import Image
import numpy as np
import pandas as pd

def load_image(filename, alpha=False):

    img = Image.open(filename)

    if alpha:
        img = img.convert("RGBA")
        names = ["Red", "Green", "Blue", "Alpha"]
    else:
        img = img.convert("RGB")
        names = ["Red", "Green", "Blue"]

    pixels = np.array(img)

    height, width, channels = pixels.shape

    df = pd.DataFrame(
        pixels.reshape(-1, channels),
        columns=names
    )

    df.insert(0, "Y", np.repeat(np.arange(height), width))
    df.insert(0, "X", np.tile(np.arange(width), height))

    return df

df = load_image("photo.jpg")

df = load_image("picture.png", alpha=True)


# Average red intensity
print(df["Red"].mean())

# Pixels with high red intensity
red_pixels = df[df["Red"] > 200]

# Average RGB values
print(df[["Red", "Green", "Blue"]].mean())

</PY>

<R>
install.packages("png")
install.packages("jpeg")

library(png)

pixels <- readPNG("picture.png")

dim(pixels)

library(jpeg)

pixels <- readJPEG("photo.jpg")

dim(pixels)

height <- dim(pixels)[1]
width  <- dim(pixels)[2]

df <- data.frame(
    X = rep(0:(width-1), times=height),
    Y = rep(0:(height-1), each=width),

    Red = as.vector(pixels[,,1]),
    Green = as.vector(pixels[,,2]),
    Blue = as.vector(pixels[,,3])
)

print(df)

load_image <- function(filename) {

    ext <- tolower(tools::file_ext(filename))

    if (ext == "png") {

        pixels <- png::readPNG(filename)

    } else if (ext %in% c("jpg", "jpeg")) {

        pixels <- jpeg::readJPEG(filename)

    } else {

        stop("Unsupported image format")
    }

    d <- dim(pixels)

    height <- d[1]
    width  <- d[2]

    if (length(d) == 2) {

        # Grayscale image
        df <- data.frame(
            X = rep(0:(width-1), times=height),
            Y = rep(0:(height-1), each=width),
            Gray = as.vector(t(pixels))
        )

    } else {

        channels <- d[3]

        names <- switch(as.character(channels),
            "3" = c("Red", "Green", "Blue"),
            "4" = c("Red", "Green", "Blue", "Alpha"),
            paste0("Channel", 1:channels)
        )

        df <- data.frame(
            X = rep(0:(width-1), times=height),
            Y = rep(0:(height-1), each=width)
        )

        for (i in seq_len(channels)) {
            df[[names[i]]] <- as.vector(t(pixels[,,i]))
        }
    }

    return(df)
}


df <- load_image("photo.jpg")

df <- load_image("picture.png")

      </R>

<HEAD2>Numers to image</HEAD2>
<PY>
from PIL import Image
import numpy as np

def save_image(df, filename, width, height):

    pixels = np.zeros((height, width, 3), dtype=np.uint8)

    x = df["X"].to_numpy(dtype=int)
    y = df["Y"].to_numpy(dtype=int)

    pixels[y, x, 0] = df["Red"]
    pixels[y, x, 1] = df["Green"]
    pixels[y, x, 2] = df["Blue"]

    img = Image.fromarray(pixels, mode="RGB")
    img.save(filename)

save_image(df, "reconstructed.png", width=640, height=480)
from PIL import Image
import numpy as np

def save_image(df, filename, width, height):

    if "Gray" in df.columns:

        pixels = np.zeros((height, width), dtype=np.uint8)

        pixels[df["Y"], df["X"]] = df["Gray"]

        img = Image.fromarray(pixels, mode="L")

    else:

        if "Alpha" in df.columns:
            names = ["Red", "Green", "Blue", "Alpha"]
            mode = "RGBA"
        else:
            names = ["Red", "Green", "Blue"]
            mode = "RGB"

        pixels = np.zeros(
            (height, width, len(names)),
            dtype=np.uint8
        )

        pixels[df["Y"], df["X"], :] = df[names].to_numpy()

        img = Image.fromarray(pixels, mode=mode)

    img.save(filename)
</PY>

<R>
library(png)

save_image <- function(df, filename, width, height) {

    pixels <- array(0, dim=c(height, width, 3))

    for (i in 1:nrow(df)) {

        x <- df$X[i] + 1
        y <- df$Y[i] + 1

        pixels[y, x, 1] <- df$Red[i] / 255
        pixels[y, x, 2] <- df$Green[i] / 255
        pixels[y, x, 3] <- df$Blue[i] / 255
    }

    writePNG(pixels, filename)
}

save_image(df, "reconstructed.png",
           width=640, height=480)
save_image <- function(df, filename, width, height) {

    if ("Gray" %in% names(df)) {

        pixels <- matrix(0, nrow=height, ncol=width)

        pixels[cbind(df$Y + 1, df$X + 1)] <- df$Gray / 255

    } else {

        if ("Alpha" %in% names(df)) {
            cols <- c("Red", "Green", "Blue", "Alpha")
        } else {
            cols <- c("Red", "Green", "Blue")
        }

        pixels <- array(
            0,
            dim=c(height, width, length(cols))
        )

        for (i in seq_len(nrow(df))) {

            x <- df$X[i] + 1
            y <- df$Y[i] + 1

            pixels[y, x, ] <- as.numeric(df[i, cols]) / 255
        }
    }

    png::writePNG(pixels, target=filename)
                              }
                              </R>
<COMMENT>
Local variables:
  cust-comp-comm: "dobookpage"
End:
</COMMENT>
</NOTE>@}
