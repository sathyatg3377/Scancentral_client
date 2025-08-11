@echo off

rem *******************************************************************************************************************
rem Copyright 2008 - 2024 Open Text.
rem
rem The only warranties for products and services of Open Text and its affiliates and licensors ("Open Text") are as
rem may be set forth in the express warranty statements accompanying such products and services. Nothing herein should
rem be construed as constituting an additional warranty. Open Text shall not be liable for technical or editorial
rem errors or omissions contained herein. The information contained herein is subject to change without notice.
rem
rem Except as specifically indicated otherwise, this document contains confidential information and a valid license
rem is required for possession, use or copying. If this work is provided to the U.S. Government, consistent with FAR
rem 12.211 and 12.212, Commercial Computer Software, Computer Software Documentation, and Technical Data for
rem Commercial Items are licensed to the U.S. Government under vendor's standard commercial license.
rem *******************************************************************************************************************

setlocal

set FORTIFY_HOME=%~dp0..

:CheckJavaAtFortifyHome
set JAVA_CMD=%FORTIFY_HOME%\jre\bin\java.exe
if not exist "%JAVA_CMD%" (
    goto CheckJavaAtScanCentralJavaHome
) else (
    goto Run
)

:CheckJavaAtScanCentralJavaHome
if ""=="%SCANCENTRAL_JAVA_HOME%" (
    goto CheckAtJava17Home
)
set JAVA_CMD=%SCANCENTRAL_JAVA_HOME%\bin\java.exe
if not exist "%JAVA_CMD%" (
    goto ErrorMessage
) else (
    goto Run
)

:CheckAtJava17Home
if ""=="%JAVA_HOME_17_X64%" (
    goto CheckJavaAtJavaHome
)
set JAVA_CMD=%JAVA_HOME_17_X64%\bin\java.exe
if not exist "%JAVA_CMD%" (
    goto ErrorMessage
) else (
    goto Run
)

:CheckJavaAtJavaHome
if ""=="%JAVA_HOME%" (
    set JAVA_CMD=java.exe
    goto Run
)
set JAVA_CMD=%JAVA_HOME%\bin\java.exe
if not exist "%JAVA_CMD%" (
    goto ErrorMessage
) else (
    goto Run
)

:ErrorMessage
echo The Java version required to run ScanCentral could not be found.
echo.
echo ScanCentral looks for Java in the following order:
echo 1. SCANCENTRAL_JAVA_HOME
echo 2. JAVA_HOME_17_X64
echo 3. JAVA_HOME
echo 4. Java executable from PATH
echo.
echo If your project requires a Java version other than the version used to run ScanCentral:
echo   1. Set the JAVA_HOME variable in your environment to match the
echo      location of Java required for the project.
echo   2. Set the SCANCENTRAL_JAVA_HOME variable in your environment to match the
echo      location of Java 17.
exit /b 1

:Run
set ARGS=

:CollectArgsLoop
set ARGS=%ARGS% %1
shift
if not "%~1"=="" goto CollectArgsLoop

if not "%CLOUDSCAN_LOG%"=="" (
    echo CLOUDSCAN_LOG variable is no longer supported. Use SCANCENTRAL_LOG variable instead.
)

:RunClient
"%JAVA_CMD%" %SCANCENTRAL_VM_OPTS% -Dscancentral.installRoot="%FORTIFY_HOME%" -Dlog4j.dir="%SCANCENTRAL_LOG%" -jar "%FORTIFY_HOME%\Core\lib\scancentral-launcher-24.4.1.0002.jar" %ARGS%

:End
