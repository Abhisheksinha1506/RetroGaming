@echo off
pushd "%~dp0"
echo Launching Mesen in fullscreen... > debuglog.txt
start "" "%cd%\Mesen.exe" "%cd%\Sonic The Hedgehog.nes" -fullscreen
echo Done launching >> debuglog.txt
popd
