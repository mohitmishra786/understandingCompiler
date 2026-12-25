#!/bin/sh
# Send the job to Kaggle:  sh push.sh YOUR_USER_NAME
# The user name and the sources go into a copy, not into this folder.
set -eu
cd "$(dirname "$0")"
copy=$(mktemp -d)
sed "s/YOUR_USER_NAME/$1/" kernel-metadata.json > "$copy/kernel-metadata.json"
python3 - "$copy/job.py" <<'END'
import pathlib
import sys

names = ["saxpy.c", "saxpy.cu", "names.h", "bench.cu"]
files = {n: pathlib.Path(n).read_text() for n in names}
job = pathlib.Path("job.py").read_text()
pathlib.Path(sys.argv[1]).write_text(job.replace("FILES = {}", f"FILES = {files!r}", 1))
END
kaggle kernels push -p "$copy" --accelerator NvidiaTeslaT4 --timeout 1800
rm -r "$copy"
echo "When it is done: kaggle kernels output $1/one-loop-on-a-card -p OUT"
