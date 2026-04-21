
## Setup and Repoducablity

### Environment
The required python version for ensuring compatability with the pypi packages is:
Python 3.11.0

I have created a bat file that automatically creates an virtual environment & installs the requirements.txt recursively.
Additionally, the trained runs and the used, refactored & preprocessed versions of the dataset can be automatically installed. This is made optional as can take upto 35 minutes. This is done with replicability & ease of future development. 


### Dataset
The dataset used within this implementation is the same XRay dataset investigated during the EDA. The OPIXray dataset is accessible here: **https://www.kaggle.com/datasets/huangandy05/opi-xray-dataset**


### Models 
YOLO nano & RF-DETR nano models are accessible at:
https://unimailderbyac-my.sharepoint.com/my?id=%2Fpersonal%2F100715281%5Funimail%5Fderby%5Fac%5Fuk%2FDocuments%2FLevel%206%2FData%20Science%20%26%20AI%2FAssignment%202%2FSharepoint%2FModels&viewid=b39b5fb7%2Df7fb%2D427a%2Db5da%2D1f2ebfeda0f4



### Seed
The seed set for both trained models is **72**




## Licensing & Attribution
This solution is licensed under the AGPL-3.0 License (please see LICENSE).

This solution utilizes the rfdetr pypi package (Nano version), which is distributed under the Apache License 2.0 (please see LICENSE-ROBOFLOW)

