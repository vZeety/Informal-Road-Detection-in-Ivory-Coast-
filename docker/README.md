# Running the project in a container

The container rebuilds the analysis environment (Python, PyTorch, segmentation_models_pytorch and the geospatial libraries) so the notebooks run the same way on any machine.

## Build
```bash
docker build -t road-detection .
```

## Run
Put the dataset (images, masks, masks_osm, tiles_log.csv) in `./data`, then:
```bash
# with an NVIDIA GPU (needs the NVIDIA Container Toolkit)
docker run --gpus all -p 8888:8888 -v "$PWD/data:/work/data" road-detection
# without a GPU (training is slow, scoring and charts are fine)
docker run -p 8888:8888 -v "$PWD/data:/work/data" road-detection
```
Open http://localhost:8888 and run `notebooks/Final_Experiments_FAST.ipynb`.
The notebooks were written for Google Colab: in the container, skip the Drive-mount cell and set the data path to `/work/data`.

## What is not inside
- Satellite images: not redistributed because of the imagery provider's terms. Re-export them with `scripts/road_tiles.py` in QGIS and the grid in `tile_grid.gpkg`.
- The QGIS toolbar itself runs inside QGIS (desktop), not in the container.
- Trained model weights (.pt): too large for the repository.
