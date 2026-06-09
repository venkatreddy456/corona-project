#!/bin/bash
set -e

N_ARGS=$#
if [ $N_ARGS -gt 0 ]; then
    exec $@
else 
    java -jar $MIDDLE_WARE/corona-1.0.jar 
fi