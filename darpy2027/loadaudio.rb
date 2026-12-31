
@{<NOTE>
<TITLE>Loading data from an audio file</TITLE>
<HEAD1>Loading data from an audio file</HEAD1>
Data science applications like voice recognition works a lot with
audio data.  
<HEAD2>Audio to numbers</HEAD2>
<HEAD3>Loading audio from a wav/mp3/aiff/ogg/flac file</HEAD3>

<PY>
import soundfile as sf
import numpy as np
import pandas as pd

audio, sr = sf.read("audio.wav")

print("Sampling rate:", sr)
print("Shape:", audio.shape)
</PY>
Turning into a data frame:
<PY>
if audio.ndim == 1:
    df = pd.DataFrame({"Amplitude": audio})
else:
    df = pd.DataFrame(audio, columns=["Left", "Right"])

df.insert(0, "Time", np.arange(len(audio)) / sr)

print(df)

</PY>
<COMMENT>
<PY>
import librosa
import numpy as np
import pandas as pd

audio, sr = librosa.load(
    "audio.mp3",
    sr=None,
    mono=False
)

print("Sampling rate:", sr)
print("Shape:", audio.shape)
</PY>

<PY>
if audio.ndim == 1:
    df = pd.DataFrame({"Amplitude": audio})
else:
    df = pd.DataFrame(
        audio.T,
        columns=["Left", "Right"]
    )

df.insert(0, "Time", np.arange(len(audio.T) if audio.ndim > 1 else len(audio)) / sr)

import librosa
import numpy as np
import pandas as pd
import os

def load_audio(filename):

    audio, sr = librosa.load(
        filename,
        sr=None,
        mono=False
    )

    if audio.ndim == 1:
        df = pd.DataFrame({
            "Amplitude": audio
        })
    else:
        df = pd.DataFrame(
            audio.T,
            columns=["Left", "Right"]
        )

    df.insert(
        0, "Time",
        np.arange(len(audio.T) if audio.ndim > 1
                  else len(audio)) / sr
    )

    return df, sr

df, sr = load_audio("music.mp3")

print("Sampling rate:", sr)
print(df.head())
</PY>
</COMMENT>
<R>
install.packages("tuneR") #One-time
library(tuneR)

w = readWave("audio.wav")

print(w)
</R>

<R>
library(tuneR)

w = readMP3("audio.mp3")

print(w)

w@samp.rate    # Sampling rate
w@bit          # Bit depth
w@stereo       # TRUE if stereo
w@left         # Left channel samples
w@right        # Right channel samples

</R>
Turning into a data frame:
<R>
df = data.frame(
    Time = (0:(length(w@left)-1)) / w@samp.rate,
    Amplitude = w@left
)

df = data.frame(
    Time = (0:length(w@left)-1) / w@samp.rate,
    Left = w@left,
    Right = w@right
)

</R>

<COMMENT>
  <R>
library(tuneR)

load_audio = function(filename) {

    ext = tolower(tools::file_ext(filename))

    if (ext == "wav") {

        w = readWave(filename)

    } else if (ext == "mp3") {

        w = readMP3(filename)

    } else {

        stop("Unsupported audio format")
    }

    sr = w@samp.rate

    if (w@stereo) {

        n = length(w@left)

        df = data.frame(
            Time = (0:(n-1)) / sr,
            Left = w@left,
            Right = w@right
        )

    } else {

        n = length(w@left)

        df = data.frame(
            Time = (0:(n-1)) / sr,
            Amplitude = w@left
        )
    }

    return(list(
        data = df,
        sampling_rate = sr,
        bit_depth = w@bit
    ))
}

result = load_audio("music.mp3")

df = result$data

sr = result$sampling_rate

print(sr)
head(df)
  </R>
</COMMENT>
<HEAD2>Numbers to audio</HEAD2>

<PY>

import numpy as np
import pandas as pd
import soundfile as sf

def save_audio(df, filename, sampling_rate, bit_depth=16):

    # Extract audio samples from the data frame
    if "Amplitude" in df.columns:
        audio = df["Amplitude"].to_numpy()

    elif "Left" in df.columns and "Right" in df.columns:
        audio = df[["Left", "Right"]].to_numpy()

    else:
        raise ValueError("Expected Amplitude or Left/Right columns")

    # Convert integer PCM samples to normalized floating point.
    # Assumes the input is either normalized (-1 to +1)
    # or 16-bit signed integer PCM.
    if np.issubdtype(audio.dtype, np.integer):
        audio = audio.astype(np.float64) / 32768.0
    else:
        audio = audio.astype(np.float64)

    # Clip to valid normalized audio range
    audio = np.clip(audio, -1.0, 1.0)

    # Write WAV file
    subtype = {16: "PCM_16", 24: "PCM_24", 32: "PCM_32"}

    if bit_depth not in subtype:
        raise ValueError("Supported bit depths: 16, 24, 32")

    sf.write(
        filename,
        audio,
        sampling_rate,
        subtype=subtype[bit_depth]
    )

</PY>


<R>

library(tuneR)

save_audio = function(df, filename, sampling_rate,
                       bit_depth=16) {

    # Determine whether the data frame is mono or stereo
    if ("Amplitude" %in% names(df)) {

        left = df$Amplitude
        stereo = FALSE

    } else if (all(c("Left", "Right") %in% names(df))) {

        left = df$Left
        right = df$Right
        stereo = TRUE

    } else {

        stop("Expected Amplitude or Left/Right columns")
    }

    # Convert normalized floating-point amplitudes (-1 to +1)
    # into signed integer PCM values.
    maxval = 2^(bit_depth - 1) - 1
    minval = -2^(bit_depth - 1)

    left = round(left * maxval)
    left = pmax(minval, pmin(maxval, left))

    if (stereo) {
        right = round(right * maxval)
        right = pmax(minval, pmin(maxval, right))
    }

    # Create Wave object
    if (stereo) {

        w = Wave(
            left = as.integer(left),
            right = as.integer(right),
            samp.rate = sampling_rate,
            bit = bit_depth
        )

    } else {

        w = Wave(
            left = as.integer(left),
            samp.rate = sampling_rate,
            bit = bit_depth
        )
    }

    # Write WAV file
    writeWave(w, filename)
}
</R>

<HEAD3>Some examples</HEAD3>

<PY>
# ------------------------------------------------
# Example 1: Generate a simple 440 Hz sine wave
# ------------------------------------------------

sr = 44100
duration = 2.0

t = np.arange(int(sr * duration)) / sr

df = pd.DataFrame({
    "Time": t,
    "Amplitude": 0.5 * np.sin(2 * np.pi * 440 * t)
})

save_audio(df, "sine.wav", sr)


# ------------------------------------------------
# Example 2: Save an existing audio data frame
# ------------------------------------------------

# Mono:
# save_audio(df, "output.wav", sr)

# Stereo:
# save_audio(df, "stereo.wav", sr)

</PY>

<R>

# ------------------------------------------------
# Example 1: Generate a simple 440 Hz sine wave
# ------------------------------------------------

sr = 44100
duration = 2

t = (0:(sr * duration - 1)) / sr

df = data.frame(
    Time = t,
    Amplitude = 0.5 * sin(2 * pi * 440 * t)
)

save_audio(df, "sine.wav", sr)


# ------------------------------------------------
# Example 2: Save an existing audio data frame
# ------------------------------------------------

# Mono:
# save_audio(df, "output.wav", sr)

# Stereo:
# save_audio(stereo_df, "stereo.wav", sr)

</R>
<COMMENT>
Local variables:
  cust-comp-comm: "dobookpage"
End:
</COMMENT>
</NOTE>@}
