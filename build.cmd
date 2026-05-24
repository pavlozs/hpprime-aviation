@echo off
if "%1"=="clean" (
    if exist build rmdir /s /q build
    echo Cleaned.
) else (
    if not exist build mkdir build
    python ..\hpprime-pplcompile\src\ppl2hpprgm.py --project aviation.json
)
