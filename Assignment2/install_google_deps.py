# Script is ran through SetupEnvironment.bat
# Downloads the runs and trainable nano models - Stored on google drive (these are larger and consuming on github 500MB)
# at: https://drive.google.com/file/d/1EmsHCDuPfAmKHpvFXKYmiu7q8wdex_Ww/view

import gdown


# RUNS & MODELS USED
URL_PREFIX = "https://drive.google.com/uc?/export=download&id="
RUNS_AND_MODELS = "1EmsHCDuPfAmKHpvFXKYmiu7q8wdex_Ww"
DATASET = "1DZu8Zh0jDtEnycIYNnKvJDHro_191B3O" #<-The refactored datasets (for YOLO & ROBOFLOW)    # "1lqgH4am3f30tv2FHZrHQNUCVyORB3PLb" #<- Original

# Runs and Models
gdown.download(URL_PREFIX + RUNS_AND_MODELS, output="./External/Sharepoint.zip")

# Dataset
gdown.download(URL_PREFIX + DATASET, output="./External/OPIXrays.zip")