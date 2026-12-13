@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%~dp0"
if errorlevel 1 goto error

rem OneDrive es la fuente de verdad. GitHub es el destino de publicacion.
rem Nunca integrar contenido remoto en la copia local ni hacer push forzado.
rem Evitar el mantenimiento automatico de Git dentro de OneDrive.
set "GIT=git -c gc.auto=0 -c maintenance.auto=false"
set "CHECKFILE=%TEMP%\mirada-nerd-publica-%RANDOM%-%RANDOM%.tmp"

%GIT% rev-parse --is-inside-work-tree >nul 2>&1
if errorlevel 1 goto no_repo
set "BRANCH="
for /f "delims=" %%B in ('git branch --show-current 2^>nul') do set "BRANCH=%%B"
if not "%BRANCH%"=="main" goto rama_incorrecta

rem No iniciar una publicacion si hay una operacion Git pendiente.
for /f "delims=" %%P in ('git rev-parse --git-path MERGE_HEAD --git-path CHERRY_PICK_HEAD --git-path REVERT_HEAD --git-path rebase-merge/head-name --git-path rebase-apply/head-name --git-path sequencer/todo') do if exist "%%P" goto operacion_pendiente

echo.
echo === Cambios locales ===
%GIT% status --short
if errorlevel 1 goto error
echo Se incluiran TODOS los archivos nuevos, modificados y borrados.
%GIT% add -A
if errorlevel 1 goto error
%GIT% diff --cached --quiet
if errorlevel 2 goto error
if errorlevel 1 goto commit
echo No hay cambios nuevos para un commit.
goto sincronizar

:commit
set "MSG="
set /p "MSG=Mensaje del commit: "
if not defined MSG goto mensaje_vacio
setlocal EnableDelayedExpansion
%GIT% commit -m "!MSG!"
if errorlevel 1 (
    endlocal
    goto error
)
endlocal

:sincronizar
call :comprobar_limpio
if errorlevel 1 goto error
rem Guardar el commit que representa exactamente la version local a publicar.
set "LOCAL="
for /f "delims=" %%H in ('git rev-parse HEAD') do set "LOCAL=%%H"
if not defined LOCAL goto error

echo.
echo === Consultando GitHub ===
rem Fetch actualiza las referencias, pero no modifica los archivos del sitio.
%GIT% fetch origin refs/heads/main:refs/remotes/origin/main
if errorlevel 1 goto error

rem Si GitHub ya es antecesor del commit local, basta un push normal.
%GIT% merge-base --is-ancestor origin/main HEAD
if errorlevel 2 goto error
if not errorlevel 1 goto verificar

rem GitHub tiene commits que no estan en la rama local.
echo.
echo === Commits remotos no incorporados ===
%GIT% --no-pager log --oneline HEAD..origin/main
if errorlevel 1 goto error
%GIT% diff --quiet origin/main HEAD --
if errorlevel 2 goto error
if not errorlevel 1 goto contenido_igual

echo.
echo === Diferencias que se publicaran: GitHub a OneDrive ===
%GIT% --no-pager diff --name-status origin/main HEAD --
if errorlevel 1 goto error
echo.
echo ATENCION: GitHub tiene cambios que no estan en el historial local.
echo OneDrive reemplazara el contenido remoto, incluso archivos remotos
echo que no existan en la copia local. No se fusionara ningun archivo.
echo Verifica que OneDrive este completamente sincronizado antes de seguir.
choice /C SN /N /M "Publicar la version local completa (S/N)? "
if errorlevel 2 goto cancelado
if not errorlevel 1 goto cancelado
goto integrar_historial

:contenido_igual
echo El contenido de GitHub y OneDrive ya coincide.
rem Si solo faltan commits remotos con el mismo contenido, avanzar sin merge.
%GIT% merge-base --is-ancestor HEAD origin/main
if errorlevel 2 goto error
if errorlevel 1 goto integrar_historial
call :comprobar_limpio
if errorlevel 1 goto error
%GIT% merge --ff-only origin/main
if errorlevel 1 goto error
goto verificar

:integrar_historial
call :comprobar_limpio
if errorlevel 1 goto error
echo.
echo === Incorporando el historial remoto sin cambiar el contenido local ===
rem -s ours conserva TODO el arbol local; no es lo mismo que -X ours.
rem Ambos historiales quedan registrados y el push puede ser normal.
%GIT% merge -s ours --no-ff -m "Sincronizar historial de GitHub conservando OneDrive" origin/main
if errorlevel 1 goto error

:verificar
rem Verificar que no se haya modificado el contenido versionado original.
%GIT% diff --quiet "%LOCAL%" HEAD --
if errorlevel 2 goto error
if errorlevel 1 goto contenido_modificado
call :comprobar_limpio
if errorlevel 1 goto error

echo.
echo === Publicando en GitHub ===
rem Si GitHub cambia otra vez despues del fetch, el push normal sera rechazado.
%GIT% push origin main
if errorlevel 1 goto error
echo.
echo GitHub acepto el push. El despliegue de GitHub Actions es independiente.
pause
exit /b 0

:comprobar_limpio
rem Detectar tambien archivos nuevos que aparezcan mientras OneDrive sincroniza.
%GIT% status --porcelain --untracked-files=normal > "%CHECKFILE%"
if errorlevel 1 (
    del /q "%CHECKFILE%" >nul 2>&1
    exit /b 1
)
set "DIRTY="
for %%F in ("%CHECKFILE%") do if not "%%~zF"=="0" set "DIRTY=1"
del /q "%CHECKFILE%" >nul 2>&1
if defined DIRTY (
    echo ERROR: Aparecieron cambios locales durante la publicacion.
    echo Espera a que OneDrive termine de sincronizar y revisa git status.
    exit /b 1
)
exit /b 0

:cancelado
echo.
echo Publicacion cancelada. Los commits locales se conservan.
echo No se hizo git push.
pause
exit /b 1

:contenido_modificado
echo ERROR: El contenido versionado cambio durante la sincronizacion.
echo No se publicara. Revisa git status y el historial.
goto error

:operacion_pendiente
echo ERROR: Hay una operacion Git pendiente. Revisa git status.
goto error

:mensaje_vacio
echo ERROR: No ingresaste un mensaje para el commit.
goto error

:rama_incorrecta
echo ERROR: La rama activa es "%BRANCH%". Se esperaba "main".
goto error

:no_repo
echo ERROR: No se encontro un repositorio Git en esta carpeta.
goto error

:error
echo.
echo Publicacion detenida. Revisa el error anterior.
pause
exit /b 1
