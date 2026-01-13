@echo off

call premake\Windows\premake5.exe --file=standalone.lua vs2022 || (
  echo Make sure you added "premake\Windows\premake5.exe" version 5.0.0-beta6 or above.
  pause
)
