@echo off
chcp 65001 >nul
echo ==========================================
echo  BoraBilhete - Upload para GitHub
echo ==========================================
echo.

REM Verificar se está na pasta correta
if not exist "package.json" (
    echo ERRO: Você precisa estar na pasta do projeto!
    echo Pasta atual: %cd%
    echo.
    echo Arraste esta pasta para o terminal e execute novamente.
    pause
    exit /b 1
)

echo Verificando Git...
git --version >nul 2>&1
if errorlevel 1 (
    echo.
    echo ==========================================
    echo  GIT NAO ENCONTRADO!
    echo ==========================================
    echo.
    echo Instale o Git primeiro:
    echo https://git-scm.com/download/win
    echo.
    pause
    exit /b 1
)

echo.
echo ==========================================
echo  Configurando Git...
echo ==========================================
echo.

REM Configurar usuário (substitua com seus dados)
echo Digite seu nome de usuário do GitHub:
set /p GIT_USER=
echo Digite seu email do GitHub:
set /p GIT_EMAIL=

git config user.name "%GIT_USER%"
git config user.email "%GIT_EMAIL%"

echo.
echo ==========================================
echo  Inicializando repositório...
echo ==========================================
echo.

git init
git add .
git commit -m "Primeiro commit - BoraBilhete v1.0"

echo.
echo ==========================================
echo  Conectando ao GitHub...
echo ==========================================
echo.
echo Digite o URL do seu repositório GitHub:
echo Exemplo: https://github.com/SEU-USUARIO/borabilhete.git
set /p REPO_URL=

git remote add origin %REPO_URL%

echo.
echo ==========================================
echo  Enviando para GitHub...
echo ==========================================
echo.

git branch -M main
git push -u origin main

echo.
echo ==========================================
echo  PRONTO!
echo ==========================================
echo.
echo Seu projeto foi enviado para:
echo %REPO_URL%
echo.
pause
