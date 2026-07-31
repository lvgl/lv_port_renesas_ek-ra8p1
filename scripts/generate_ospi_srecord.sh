#!/usr/bin/env bash
set -e

PROJECT="$1"

if [ -z "$PROJECT" ]; then
    echo "Usage: $0 <project_name>"
    exit 1
fi

echo "Project $PROJECT"

rm -f "${PROJECT}.hex"
rm -f "${PROJECT}_no_OSPI_Data.srec"
rm -f "OSPI_Data.srec"
rm -f "OSPI_Data_swapped.srec"

llvm-objcopy "${PROJECT}.elf" \
    -O srec \
    -R __ospi0_cs1_readonly\$\$ \
    "${PROJECT}_no_OSPI_Data.srec"

llvm-objcopy \
    -O srec \
    -j __ospi0_cs1_readonly\$\$ \
    "${PROJECT}.elf" \
    "OSPI_Data.srec"

../srecord/srec_cat "OSPI_Data.srec" \
    -byte_swap \
    -o "OSPI_Data_swapped.srec"

rm -f "OSPI_Data.srec"
