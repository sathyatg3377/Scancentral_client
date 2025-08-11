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

set JAVA_CMD=%FORTIFY_HOME%\jre\bin\java.exe

if not exist "%JAVA_CMD%" (
	if ""=="%JAVA_HOME%" (
		set JAVA_CMD=java.exe
		goto Run
	) else (
		set JAVA_CMD=%JAVA_HOME%\bin\java.exe
		goto CheckJavaHome
	)
)

:CheckJavaHome
if not exist "%JAVA_CMD%" (
	echo ERROR: JAVA_HOME is set to an invalid directory: %JAVA_HOME%
	echo Please set the JAVA_HOME variable in your environment to match the
	echo location of your Java installation.
	exit /b 1
) else (
	goto Run
)

:Run

set ARGS=
:CollectArgsLoop
set ARGS=%ARGS% %1
shift
if not "%~1"=="" goto CollectArgsLoop

"%JAVA_CMD%" %SCANCENTRAL_VM_OPTS% -Dscancentral.installRoot="%FORTIFY_HOME%" -Dlog4j.dir="%SCANNER_LOG%" -jar "%FORTIFY_HOME%\Core\lib\exe\package-scanner-exe.jar" %ARGS%
