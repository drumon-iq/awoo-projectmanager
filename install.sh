#!/usr/bin/bash

local_bin="$HOME/.local/bin"

if ! [ -d ${local_bin} ]; then
    mkdir -p ${local_bin}
fi

cp awoo ${local_bin}
