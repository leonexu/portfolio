@echo off
chcp 65001 >nul
echo 正在上传更新到线上网站...

for /f "delims=" %%t in ('gh auth token 2^>nul') do set "TOKEN=%%t"
if not defined TOKEN (
  echo 错误：没有找到 GitHub 登录信息，请先运行 gh auth login
  pause
  exit /b 1
)

git add -A
git commit -m "update site" >nul 2>&1
git push https://leonexu:%TOKEN%@ghfast.top/https://github.com/leonexu/portfolio.git main

echo.
echo 完成！过一两分钟刷新 https://leonexu.github.io/portfolio/ 即可看到更新。
pause
