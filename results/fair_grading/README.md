# Fairer-grading experiment (December 2026)

Produced by `notebooks/Fair_Grading.ipynb` on a Colab L4 GPU. Same data and splits as the main run, with one change: all 10 hand-corrected Bonoua squares are used as the test set (the main results use the original 6). OSM masks for the squares corrected after the first export were rebuilt from a newer Geofabrik extract (`rebuilt_osm_masks.json`).

What was tested, 3 seeds each, DeepLabV3+ with a ResNet-34 encoder, 40 epochs:
- **Old setup**: BCE + Dice, model chosen on pixel F1.
- **Fair selection**: same training, model chosen on centerline F1.
- **Width-tolerant loss**: no penalty within 2 m of a labelled road.
- **clDice**: adds a connectivity loss (Shit et al., CVPR 2021).
- **Both**, and the main settings again starting from the DeepGlobe model.

| Setup | F1 | Recall | Centerline F1 | Breaks per km |
|---|---|---|---|---|
| OSM itself | 0.847 | 0.797 | 0.799 | 1.9 |
| DeepGlobe only | 0.547 | 0.571 | 0.453 | 3.8 |
| Old setup | 0.548 | 0.650 | 0.442 | 5.5 |
| Fair selection | 0.530 | 0.647 | 0.434 | 5.4 |
| + width-tolerant loss | 0.524 | 0.685 | 0.416 | 4.3 |
| + clDice | 0.521 | 0.614 | 0.396 | 5.3 |
| + both | 0.498 | 0.629 | 0.380 | 4.9 |
| DeepGlobe start, fair selection | 0.564 | 0.644 | 0.471 | 4.2 |
| DeepGlobe start + both | **0.574** | **0.733** | **0.483** | **3.5** |

Against the old setup, the best setting gains 0.026 F1 (95% bootstrap CI 0.002 to 0.055) and 0.040 centerline F1 (CI 0.003 to 0.079). Against the DeepGlobe-only model, recall rises by 0.16 (CI 0.11 to 0.23), while the F1 gain (0.027, CI -0.003 to 0.066) is not significant. Starting from ImageNet, every fairer change lowered the scores. Several variants were tested, so this result should be confirmed on a new test area.

Files: `summary_by_setup.csv`, `significance.csv`, `all_runs.csv`, per-run configs and logs in `runs/`, OSM audit on 10 squares in `osm_score_per_town.csv` and `failure_types_per_town.csv`, charts in `figs/`. The example figure with satellite image crops is not included, since raw imagery is not redistributed.
