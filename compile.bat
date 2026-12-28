@echo off
setlocal
pushd "%~dp0"
if errorlevel 1 exit /b %errorlevel%
latexmk -xelatex -interaction=nonstopmode -halt-on-error main.tex
set "BUILD_EXIT=%ERRORLEVEL%"
popd
exit /b %BUILD_EXIT%
