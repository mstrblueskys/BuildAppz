@echo off
REM Push the BuildAppz website to GitHub.
REM First time: a browser window will ask you to log in to GitHub - just do that.
cd /d C:\Github\BuildAppz
echo Pushing BuildAppz site to github.com/mstrblueskys/BuildAppz ...
echo.
git push -u origin main
if %errorlevel%==0 (
  echo.
  echo ============================================================
  echo  Push succeeded! One last step to publish the site:
  echo    1. Open  https://github.com/mstrblueskys/BuildAppz/settings/pages
  echo    2. Under "Source" pick: main branch, / (root)
  echo    3. Click Save.
  echo  Your site will be live at:
  echo    https://mstrblueskys.github.io/BuildAppz/
  echo ============================================================
) else (
  echo.
  echo Push did not complete - see the messages above.
  echo If it said "repository not found", create an EMPTY repo named
  echo "BuildAppz" on github.com first, then run this file again.
)
echo.
pause