:: @echo off
setlocal enabledelayedexpansion

@REM 设置你想删除的目录
set WHAT_SHOULD_BE_DELETED=.idea;.gradle;.cxx;build

for /r . %%a in (!WHAT_SHOULD_BE_DELETED!) do (
  if exist %%a (
  echo "remove"%%a
  rd /s /q "%%a"
 )
)

del /S /Q *.aux *.log *.synctex.gz *.toc .DS_Store *.blg
