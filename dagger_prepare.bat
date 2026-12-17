@echo off
setlocal enabledelayedexpansion
REM Strip the `intervention` column from DAgger correction datasets, check they match
REM the base dataset, and merge everything into topor/three_objects_dagger_<round>.
REM Usage: dagger_prepare.bat <round> <name1> [<name2> ...]
REM   e.g. dagger_prepare.bat r1 r1_black r1_green r1_yellow

set BASE=three_objects_cup_20261208_150542
set HOME_DS=%USERPROFILE%\.cache\huggingface\lerobot\topor
set ROUND=%1
set OUT=three_objects_dagger_%ROUND%

if exist "%HOME_DS%\%OUT%" (
  echo %HOME_DS%\%OUT% already exists. Delete it first or use another round name.
  exit /b 1
)

set REPOS='topor/%BASE%'
set ROOTS=
shift
:loop
if "%~1"=="" goto done
set SRC=rollout_dagger_%~1
set DST=rollout_dagger_%~1_clean
if not exist "%HOME_DS%\!DST!\meta\info.json" (
  echo Removing intervention column: !SRC! -^> !DST!
  lerobot-edit-dataset ^
    --repo_id=topor/!SRC! ^
    --root=%HOME_DS%\!SRC! ^
    --new_repo_id=topor/!DST! ^
    --new_root=%HOME_DS%\!DST! ^
    --operation.type=remove_feature ^
    --operation.feature_names="['intervention']"
  if errorlevel 1 exit /b 1
)
set REPOS=!REPOS!, 'topor/!DST!'
set ROOTS=!ROOTS! "%HOME_DS%\!DST!"
shift
goto loop
:done

python check_features.py "%HOME_DS%\%BASE%" %ROOTS%
if errorlevel 1 (
  echo Feature/task check failed - not merging.
  exit /b 1
)

lerobot-edit-dataset ^
  --new_repo_id=topor/%OUT% ^
  --new_root=%HOME_DS%\%OUT% ^
  --operation.type=merge ^
  --operation.repo_ids="[%REPOS%]"
if errorlevel 1 exit /b 1

echo Merged into %HOME_DS%\%OUT%
