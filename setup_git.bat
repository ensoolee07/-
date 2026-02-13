@echo off
chcp 65001 > nul
echo.
echo ========================================================
echo        오토마트 프로그램 - GitHub 클라우드 저장 도우미
echo ========================================================
echo.

:: Check Git
where git >nul 2>nul
if %errorlevel% neq 0 (
    echo [오류] Git이 설치되어 있지 않거나 경로에 없습니다.
    echo 컴퓨터를 재시작한 후 다시 시도해주세요.
    pause
    exit
)

echo [1단계] Git 사용자 정보 설정
echo --------------------------------------------------------
echo GitHub에 표시될 사용자 정보를 설정합니다.
echo (이미 설정되어 있다면 Enter를 누르세요)
echo.
set /p GIT_NAME="GitHub 사용자 이름 (또는 닉네임): "
if not "%GIT_NAME%"=="" git config user.name "%GIT_NAME%"

set /p GIT_EMAIL="GitHub 가입 이메일: "
if not "%GIT_EMAIL%"=="" git config user.email "%GIT_EMAIL%"

echo.
echo [2단계] 파일 저장소 초기화 및 저장
echo --------------------------------------------------------
if not exist .git (
    git init
    echo 저장소를 초기화했습니다.
) else (
    echo 이미 저장소가 초기화되어 있습니다.
)

git add .
git commit -m "프로그램 파일 저장 (자동 커밋)"

echo.
echo [3단계] GitHub 원격 저장소 연결
echo --------------------------------------------------------
echo 1. 웹브라우저에서 GitHub(https://github.com/new)에 접속하세요.
echo 2. 새로운 저장소(Repository)를 생성하세요.
echo    - 이름: automart (또는 원하는 이름)
echo    - 'Public' 또는 'Private' 선택
echo 3. 생성 후 주소창의 URL (예: https://github.com/사용자명/repo.git)을 복사하세요.
echo.

set /p REPO_URL="복사한 저장소 URL을 여기에 붙여넣으세요: "

if "%REPO_URL%"=="" (
    echo URL이 입력되지 않았습니다. 다시 실행해주세요.
    pause
    exit
)

git remote remove origin >nul 2>nul
git remote add origin %REPO_URL%

echo.
echo [4단계] 클라우드 업로드 (로그인 필요)
echo --------------------------------------------------------
echo 잠시 후 로그인 창이 뜨면 GitHub 아이디/비밀번호로 로그인해주세요.
echo (또는 브라우저 인증을 진해주세요)
echo.

git branch -M main
git push -u origin main

echo.
if %errorlevel% equ 0 (
    echo ========================================================
    echo        업로드 완료!
    echo ========================================================
    echo 이제 프로그램이 안전하게 저장되었습니다.
    echo 다른 컴퓨터에서 다운로드하려면 다음 명령어를 사용하세요:
    echo.
    echo git clone %REPO_URL%
) else (
    echo.
    echo [오류] 업로드에 실패했습니다.
    echo URL이 정확한지, 로그인이 되었는지 확인해주세요.
)

echo.
pause
