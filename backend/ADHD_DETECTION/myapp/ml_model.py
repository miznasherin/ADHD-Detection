import tensorflow as tf
import os

# Disable TensorFlow warnings
os.environ['TF_CPP_MIN_LOG_LEVEL'] = '2'


def check(path):
    # Read image
    image_data = tf.io.gfile.GFile(path, 'rb').read()

    # Load labels
    label_lines = [
        line.rstrip()
        for line in tf.io.gfile.GFile(
            r"C:\Users\mizna\OneDrive\Desktop\PROJECT\AUTISM_DETECTION\AUTISM_DETECTION\myapp\static\output_labels.txt"
        )
    ]

    # Load trained graph
    with tf.compat.v1.gfile.FastGFile(
        r"C:\Users\mizna\OneDrive\Desktop\PROJECT\AUTISM_DETECTION\AUTISM_DETECTION\myapp\static\output_graph.pb",
        'rb'
    ) as f:
        graph_def = tf.compat.v1.GraphDef()
        graph_def.ParseFromString(f.read())
        tf.import_graph_def(graph_def, name='')

    # Run prediction
    with tf.compat.v1.Session() as sess:
        softmax_tensor = sess.graph.get_tensor_by_name('final_result:0')

        predictions = sess.run(
            softmax_tensor,
            {'DecodeJpeg/contents:0': image_data}
        )

        top_index = predictions[0].argmax()
        predicted_label = label_lines[top_index]
        confidence = float(predictions[0][top_index])

    return predicted_label, confidence
