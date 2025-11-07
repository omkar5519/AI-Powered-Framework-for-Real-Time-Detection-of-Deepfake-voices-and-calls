import tensorflow as tf
import os

# Paths
h5_path = "files/audio_cnn_rnn_model.h5"
saved_model_dir = "files/audio_cnn_rnn_model_tf"

# Create folder if it doesn't exist
os.makedirs("files", exist_ok=True)

# Load the .h5 model
model = tf.keras.models.load_model(h5_path, compile=False)

# Save as TensorFlow SavedModel inside files/
model.save(saved_model_dir)

print(f"Model successfully saved to {saved_model_dir}")
