@echo off
:menu
cls
echo =================MENU SAUT=================
echo 1.Compter de 1 à 20
echo 2.Afficher un message repete 5 fois
echo 3.Jeu:Deviner un nombre(entre 1 et 10)
echo 4.Calculatrice
echo 5.Quitter
echo ===========================================
set /p choix=Choisir un opotion :

if %choix%==1 goto option1
if %choix%==2 goto option2
if %choix%==3 goto option3
if %choix%==4 goto option4
if %choix%==5 goto fin
goto menu 

:option1
cls
echo --- Option 1 ---
for /l %%i in (1,1,20) do echo %%i
pause
goto menu

:option2
cls
echo --- Option 2 ---
for /l %%i in (1,1,5) do echo Ceci est message repete
pause
goto menu

:option3
cls
echo --- Option 3 ---
set /a nombre=%random% %%10 + 1

:deviner
set /p essai=Devinez le nombre(1-10) :

if %essai% LSS %nombre% echo Trop petit 
if %essai% GTR %nombre% echo Trop grand 
if %essai%==%nombre% goto gagne 

goto deviner

:gagne
echo Bravo ! Vous avez trouve le nombre !
pause
goto menu

:option4
cls
echo --- Option 4 ---
set /p a= donner premer nombre :
set /p b= donner premer nombre :

echo 1.Addition 
echo 2.Soustraction
echo 3.Multiplication
echo 4.Devesion

set /p op=Choisir operation:

if %op%==1 set /a res=%a% + %b%
if %op%==2 set /a res=%a% - %b%
if %op%==3 set /a res=%a% * %b%
if %op%==4 set /a res=%a% / %b%
 
echo Resultat = %res%
pause
goto menu
 

:fin
cls 
echo Au revoir !
pause
exit
