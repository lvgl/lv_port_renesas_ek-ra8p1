#!/bin/sh

if [ "$OS" = "Windows_NT" ]; then
    "$(dirname "$0")/generate_ospi_srecord.bat" $1
else
    sh "$(dirname "$0")/generate_ospi_srecord.sh" $1
fi
