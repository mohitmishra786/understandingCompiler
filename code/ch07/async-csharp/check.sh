#!/bin/sh
# Build Area.cs and run it. The program compares its results itself.
set -eu
work=$(mktemp -d)
cp "$(dirname "$0")"/csharp/* "$work"
cd "$work"
dotnet build -c Release -o out > build.log || { cat build.log; exit 1; }
dotnet out/area.dll
