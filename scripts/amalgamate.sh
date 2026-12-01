#!/usr/bin/env bash
mkdir -p tat

python3 ./thirdparty/combine.py \
    -r include \
    -r lib \
    -r vendor/vterm/include \
    -r vendor/vterm/src \
    -o tat/tat.h \
    misc/tat-in.h
