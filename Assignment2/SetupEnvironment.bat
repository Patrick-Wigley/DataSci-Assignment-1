@echo off

@rem Get python executable
SET py_exe="notfound"

for %%P in ("py -3.11") do (
    
    %%~P --version
    if not errorlevel 1 (
        set py_exe=%%~P
        GOTO :build_env
    )
    else (
        echo Please install python version 3.11, which is compatible for requiring packages
        exit
    )
)


:build_env
@rem Automatically Create venv & Install requirements.txt  
if not exist "virtualenv\Scripts\python" (
    %py_exe% -m venv virtualenv
    echo Environment Made
)
if not exist "virtualenv\EverythingInstalled" (
    echo Installing Packages...
    "virtualenv\Scripts\python" -m pip install --upgrade pip
    "virtualenv/Scripts/pip" install -r requirements.txt
    echo Success > virtualenv\EverythingInstalled
)
echo Pypi Packages Installed


:: Optionally collect dataset and trained runs (dependencies collected and generated for this solution)
SET /p "ans=Do you want to download the dataset & trained runs, This will take roughly up to 35 minutes (Y/N): "
if /i "%ans%"=="Y" goto :DownloadLargeFiles
if /i "%ans%"=="y" goto :DownloadLargeFiles
if /i "%ans%"=="Yes" goto :DownloadLargeFiles
if /i "%ans%"=="YES" goto :DownloadLargeFiles

echo Finishing without downloading trained runs and dataset.
exit

:DownloadLargeFiles
:: Download best weights from trained runs/checkpoints - These are stored publicly on google drive
IF not EXIST "./External" (
    mkdir External
)
IF not EXIST "./Datasets/" (
    mkdir Datasets
)
IF EXIST "./Datasets/OPIXray" (
    :: Clear contents 
    echo Clearing Dataset
    dir "./Datasets/OPIXray"
    rmdir -r "./Datasets/OPIXray"
) 

echo Downloading runs and models from shared google drive at: https://drive.google.com/file/d/1EmsHCDuPfAmKHpvFXKYmiu7q8wdex_Ww/view
"virtualenv/Scripts/python.exe" install_google_deps.py

echo Successfully downloaded
echo Unzipping contents
tar -xf External/Sharepoint.zip -C "./External/"
:: Tar doesn't seem to work well with this large zip, although works well through powershell
powershell -Command "Expand-Archive -Path 'External/OPIXrays.zip' -DestinationPath './Datasets/' -Force" 

echo Runs and Models downloaded - Full Environment Successfully Setup

exit