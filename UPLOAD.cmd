@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"
set "DAWN_REPO=%CD:\=/%"
echo 여명 웹사이트 업로드
echo.
echo GitHub 로그인이 나오면 seonghyeoghong521-droid 계정으로 로그인하세요.
git -c safe.directory="%DAWN_REPO%" fetch origin
if errorlevel 1 goto failed
git -c safe.directory="%DAWN_REPO%" show-ref --verify --quiet refs/remotes/origin/main
if errorlevel 1 goto settings
git -c safe.directory="%DAWN_REPO%" -c user.name="DAWN Web Build" -c user.email="dawn-build@localhost" merge --allow-unrelated-histories --no-edit origin/main
if not errorlevel 1 goto settings
git -c safe.directory="%DAWN_REPO%" diff --name-only --diff-filter=U > ".git\dawn-conflicts.txt"
findstr /v /x /c:"README.md" ".git\dawn-conflicts.txt" >nul
if not errorlevel 1 goto conflict
findstr /x /c:"README.md" ".git\dawn-conflicts.txt" >nul
if errorlevel 1 goto failed
git -c safe.directory="%DAWN_REPO%" checkout --ours -- README.md
if errorlevel 1 goto failed
git -c safe.directory="%DAWN_REPO%" add README.md
git -c safe.directory="%DAWN_REPO%" -c user.name="DAWN Web Build" -c user.email="dawn-build@localhost" commit --no-edit
if errorlevel 1 goto failed
:settings
echo.
echo 브라우저에서 Settings - Pages - Source를 GitHub Actions로 선택하세요.
start "" "https://github.com/seonghyeoghong521-droid/dawn-arena/settings/pages"
echo 설정했으면 이 창으로 돌아와 아무 키나 누르세요.
pause >nul
git -c safe.directory="%DAWN_REPO%" push -u origin main
if errorlevel 1 goto failed
echo.
echo 업로드 완료. Actions 작업이 초록색으로 완료되면 플레이할 수 있습니다.
echo 플레이 주소: https://seonghyeoghong521-droid.github.io/dawn-arena/
start "" "https://github.com/seonghyeoghong521-droid/dawn-arena/actions"
pause
exit /b 0
:conflict
echo 다른 수정 내용과 충돌했습니다. 기존 파일은 강제로 덮어쓰지 않았습니다.
echo 이 창 내용을 복사해서 보내주세요.
pause
exit /b 1
:failed
echo.
echo 업로드를 완료하지 못했습니다. 이 창 내용을 복사해서 보내주세요.
pause
exit /b 1
