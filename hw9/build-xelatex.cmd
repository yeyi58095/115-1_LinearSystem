@echo off
setlocal
pushd "%~dp0" || exit /b 1
call :compile linearSsytem_hw9.tex || goto failed
pushd week13_notes || goto failed
call :compile linearsys_w13_note_typeset.tex || goto failed
popd
popd
echo Both PDFs are ready in their respective build folders.
exit /b 0
:compile
if not exist build mkdir build
for /L %%i in (1,1,2) do (
  xelatex --disable-installer -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=build "%~1"
  if errorlevel 1 exit /b 1
)
exit /b 0
:failed
echo Compilation failed. See the log in build.
pause
exit /b 1
