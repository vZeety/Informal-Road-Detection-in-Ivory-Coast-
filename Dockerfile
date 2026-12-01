# Analysis environment for the informal road detection project.
# GPU:  docker run --gpus all -p 8888:8888 -v "$PWD/data:/work/data" road-detection
# CPU:  docker run -p 8888:8888 -v "$PWD/data:/work/data" road-detection   (works, but training is slow)
FROM pytorch/pytorch:2.3.1-cuda12.1-cudnn8-runtime

ENV DEBIAN_FRONTEND=noninteractive PIP_NO_CACHE_DIR=1
RUN apt-get update && apt-get install -y --no-install-recommends unzip wget && rm -rf /var/lib/apt/lists/*

WORKDIR /work
COPY requirements.txt .
RUN pip install -r requirements.txt

COPY notebooks/ notebooks/
COPY scripts/ scripts/
COPY docs/ docs/
COPY results/ results/
COPY README.md Dataset_Links.txt ./

EXPOSE 8888
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root", "--NotebookApp.token=''"]
