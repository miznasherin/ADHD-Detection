import numpy as np
import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
from sklearn.model_selection import train_test_split
import os

from myapp.mfcc_fn import mfccfn

X = []
y = []
ls = os.listdir(r"E:\Regional\AUTISM\dataset")
j = 0
for i in ls:
    files = os.listdir(os.path.join(r"E:\Regional\AUTISM\dataset", i))

    for f in files:
        fn = os.path.join(r"E:\Regional\AUTISM\dataset", i, f)
        fe = mfccfn(fn)
        print(fn)
        X.append(fe)
        y.append(j)
    j = j + 1


# Convert to numpy
X = np.array(X, dtype=float)
y = np.array(y)

# Split dataset
X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.2, random_state=42
)

num_frames = 13
num_mfcc_coefficients = 60

# Add channel dimension
X_train = X_train.reshape(-1, num_frames, num_mfcc_coefficients, 1)
X_test = X_test.reshape(-1, num_frames, num_mfcc_coefficients, 1)

# --------------------------------
# CNN + LSTM MODEL
# --------------------------------
model = keras.Sequential([

    layers.TimeDistributed(
        layers.Conv2D(32, (3, 3), activation='relu'),
        input_shape=(num_frames, num_mfcc_coefficients, 1)
    ),

    layers.TimeDistributed(layers.MaxPooling2D((2, 2))),
    layers.TimeDistributed(layers.Conv2D(64, (3, 3), activation='relu')),
    layers.TimeDistributed(layers.MaxPooling2D((2, 2))),

    layers.TimeDistributed(layers.Flatten()),

    layers.LSTM(64, return_sequences=True),
    layers.LSTM(64),

    layers.Dense(64, activation='relu'),
    layers.Dense(1, activation='sigmoid')
])

model.compile(loss='binary_crossentropy', optimizer='adam', metrics=['accuracy'])

# Train model
model.fit(X_train, y_train, epochs=10, batch_size=32)

# Save the model
model.save("fake_audio_detector.h5")
print("Model saved successfully as fake_audio_detector.h5")

# Evaluate
loss, acc = model.evaluate(X_test, y_test)
print("Test Loss:", loss)
print("Test Accuracy:", acc)
