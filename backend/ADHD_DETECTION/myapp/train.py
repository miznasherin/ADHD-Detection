import numpy as np
import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
from sklearn.model_selection import train_test_split
import os
import librosa

# ------------------------------------------------------------
#               MFCC FUNCTION (CLEAN + PADDED)
# ------------------------------------------------------------
def mfccfn(audio_file):
    y, sr = librosa.load(audio_file)

    # Get 13 MFCCs with at least 60 time frames
    mfccs = librosa.feature.mfcc(y=y, sr=sr, n_mfcc=13)

    # Pad or trim to 60 frames
    mfccs = librosa.util.fix_length(mfccs, size=60, axis=1)

    print("MFCC shape:", mfccs.shape)   # (13, 60)

    return mfccs


# ------------------------------------------------------------
#               LOAD DATASET
# ------------------------------------------------------------
X = []
y = []

dataset_path = r"E:\Regional\AUTISM\dataset"
labels = os.listdir(dataset_path)

label_index = 0

for folder in labels:
    folder_path = os.path.join(dataset_path, folder)
    files = os.listdir(folder_path)

    for f in files:
        fn = os.path.join(folder_path, f)
        features = mfccfn(fn)
        X.append(features)
        y.append(label_index)

    label_index += 1


# Convert to numpy
X = np.array(X, dtype=float)     # shape → (samples, 13, 60)
y = np.array(y)

# Train-test split
X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.2, random_state=42
)

# Add channel dimension for CNN
X_train = X_train.reshape(-1, 13, 60, 1)
X_test = X_test.reshape(-1, 13, 60, 1)


# ------------------------------------------------------------
#               CNN + LSTM MODEL (NO SHAPE ERRORS)
# ------------------------------------------------------------
model = keras.Sequential([

    # CNN feature extractor
    layers.Conv2D(32, (3, 3), activation='relu', input_shape=(13, 60, 1)),
    layers.MaxPooling2D((2, 2)),

    layers.Conv2D(64, (3, 3), activation='relu'),
    layers.MaxPooling2D((2, 2)),

    layers.Flatten(),

    # Convert CNN output into sequence format for LSTM
    layers.RepeatVector(60),      # For 60 time steps

    # LSTM sequence model
    layers.LSTM(64, return_sequences=True),
    layers.LSTM(64),

    # Dense layers
    layers.Dense(64, activation='relu'),
    layers.Dense(1, activation='sigmoid')
])

model.compile(loss='binary_crossentropy', optimizer='adam', metrics=['accuracy'])

# ------------------------------------------------------------
#               TRAIN MODEL
# ------------------------------------------------------------
model.fit(X_train, y_train, epochs=10, batch_size=32)

# ------------------------------------------------------------
#               SAVE MODEL
# ------------------------------------------------------------
model.save("fake_audio_detector.h5")
print("Model saved as fake_audio_detector.h5")

# ------------------------------------------------------------
#               EVALUATE MODEL
# ------------------------------------------------------------
loss, acc = model.evaluate(X_test, y_test)
print("Test Loss:", loss)
print("Test Accuracy:", acc)
