# Compile the template with XeLaTeX + BibTeX.
# Usage: .\compile.ps1
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $root
xelatex -interaction=nonstopmode template.tex
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
bibtex template
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
xelatex -interaction=nonstopmode template.tex
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
xelatex -interaction=nonstopmode template.tex
exit $LASTEXITCODE
