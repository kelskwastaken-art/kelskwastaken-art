@echo off
chcp 65001 >nul
title Criando Scanner de Vulnerabilidades

echo ╔═══════════════════════════════════════════════╗
echo ║         INSTALADOR DO SCANNER WEB             ║
echo ║                                               ║
echo ║  Criando aplicativo na Area de Trabalho       ║
echo ╚═══════════════════════════════════════════════╝
echo.

echo 🔍 Verificando Python...
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Python não encontrado!
    echo 📥 Baixe em: https://www.python.org/downloads/
    echo 💡 Marque a opcao "Add Python to PATH" durante a instalacao
    pause
    exit /b 1
)

echo ✅ Python encontrado!
echo.

echo 📦 Instalando dependencias...
pip install requests pyinstaller --quiet
echo ✅ Dependencias instaladas!
echo.

echo 🔨 Compilando scanner...
pyinstaller --onefile --console --name=WebScannerCMD scanner_cmd.py --noconfirm --clean
echo ✅ Compilacao concluida!
echo.

echo 📂 Copiando para Area de Trabalho...
if exist "dist\WebScannerCMD.exe" (
    copy "dist\WebScannerCMD.exe" "%USERPROFILE%\Desktop\WebScanner.exe"
    echo ✅ Scanner criado na Area de Trabalho!
    echo.
    echo 🎯 AGORA VOCE PODE USAR:
    echo   1. Abra o CMD
    echo   2. Navegue ate a Area de Trabalho: cd Desktop
    echo   3. Execute: WebScanner.exe
    echo   4. Ou use: WebScanner.exe http://exemplo.com
) else (
    echo ❌ Erro: Arquivo .exe nao foi criado!
)

echo.
echo 🗑️  Limpando arquivos temporarios...
if exist build rmdir /s /q build
if exist dist rmdir /s /q dist
if exist __pycache__ rmdir /s /q __pycache__
if exist scanner_cmd.spec del scanner_cmd.spec

echo.
echo ✅ Processo concluido!
echo 📍 Seu scanner esta na Area de Trabalho: WebScanner.exe
pause