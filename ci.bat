@echo off
cargo build --release
if errorlevel 1 exit /b 1
cargo test --release
if errorlevel 1 exit /b 1
if not exist dist mkdir dist
if errorlevel 1 exit /b 1
copy /Y target\release\hello.exe dist\hello.exe
if errorlevel 1 exit /b 1
dist\hello.exe
