@echo off
set input_file=%1
set output_file=%2

if "%input_file%"=="" (
  echo Podaj nazwę pliku Markdown jako pierwszy argument.
  goto end
)

if "%output_file%"=="" (
  set output_file=output.pdf
)

pandoc %input_file% -o %output_file% --pdf-engine=xelatex -V geometry:left=1.5cm,right=3cm,top=2cm,bottom=2cm

echo Konwersja zakonczona: %output_file%

:end
pause
