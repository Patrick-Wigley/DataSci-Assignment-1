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
    echo Made Environment
)
echo Installing Packages...
"virtualenv/Scripts/pip" install -r requirements.txt
exit