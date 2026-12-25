#!/bin/sh
# The last version of Full multiplies instead of dividing, because PerBox is known by then.
set -eu
work=$(mktemp -d)
cp "$(dirname "$0")"/csharp/* "$work"
cd "$work"
dotnet build -c Release -o out >build.log || { cat build.log; exit 1; }
DOTNET_JitStdOutFile=$PWD/jit.txt DOTNET_JitDisasm=Full DOTNET_JitDisasmSummary=1 dotnet out/boxes.dll 7 >/dev/null
sed -n '/Full.*(Tier0)$/,/Total/p' jit.txt >first
sed -n '/Full.*(Tier1)$/,/Total/p' jit.txt >last
grep -q 'div' first
grep -q 'mul\|mull' last && ! grep -q 'div' last
echo ok
