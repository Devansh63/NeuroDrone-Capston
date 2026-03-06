# Base image: NVIDIA TensorFlow 1 (Python 3)
FROM nvcr.io/nvidia/tensorflow:22.01-tf1-py3

# Install project dependencies
RUN pip install Keras==2.2.4 \
    opencv-python \
    msgpack-python \
    msgpack-rpc-python \
    airsim