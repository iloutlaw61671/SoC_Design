#!/bin/sh
set -eu

if ! command -v pdflatex >/dev/null 2>&1; then
    printf '%s\n' 'Install pdfLaTeX (TeX Live) to build the report.' >&2
    exit 1
fi

cd -- "$(dirname -- "$0")"
mkdir -p build

for pass in 1 2; do
    if ! pdflatex -interaction=nonstopmode -halt-on-error -file-line-error \
        -no-shell-escape -output-directory=build -jobname=SoC-Lab-Report main.tex; then
        printf 'LaTeX failed on pass %s. See %s/build/SoC-Lab-Report.log.\n' "$pass" "$PWD" >&2
        exit 1
    fi
done

printf '%s\n' "$PWD/build/SoC-Lab-Report.pdf"
