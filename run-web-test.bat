@echo off
echo ==============================
echo Running selected JUnit tests via Gradle
echo ==============================
gradlew.bat test  --tests "online.rabko.basketball.api.test.DashboardTest" ^
                  --tests "online.rabko.basketball.api.test.LoginTest" ^
                  --tests "online.rabko.basketball.api.test.OnBoardingTest" ^
                  --tests "online.rabko.basketball.api.test.ProjectTest"
IF %ERRORLEVEL% NEQ 0 (
    echo.
    echo Some tests failed! Check the output above for details.
    exit /b %ERRORLEVEL%
) ELSE (
    echo.
    echo All selected tests passed successfully!
)
pause
