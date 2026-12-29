@echo off
chcp 65001 >nul
title May chu bai giang tuong tac Toan 12 (GV. Dong Van Dat)
cd /d "%~dp0"
echo =================================================================
echo   DANG KHOI DONG MAY CHU CUC BO DE KICH HOAT NHEP MIENG MP3 THAT
echo   Dia chi: http://localhost:8000/bai_giang_nguyen_ham_tuong_tac-v3.html
echo   (Nhan Ctrl+C hoac dong cua so nay khi day xong)
echo   (Neu truoc do da mo trang cu, hay nhan Ctrl+F5 tren trinh duyet)
echo =================================================================
where python >nul 2>nul
if %errorlevel%==0 (
    start "" /b cmd /c "timeout /t 2 /nobreak >nul && start http://localhost:8000/bai_giang_nguyen_ham_tuong_tac-v3.html"
    python -m http.server 8000
    goto :eof
)
where py >nul 2>nul
if %errorlevel%==0 (
    start "" /b cmd /c "timeout /t 2 /nobreak >nul && start http://localhost:8000/bai_giang_nguyen_ham_tuong_tac-v3.html"
    py -m http.server 8000
    goto :eof
)
echo [LOI] Khong tim thay Python tren may. Vui long cai Python 3.10+ tai https://python.org
pause
