#!/bin/bash
# Copyright 2022 The Fuchsia Authors. All rights reserved.
# Use of this source code is governed by a BSD-style license that can be
# found in the LICENSE file.

if [ -z "$1" -o "$1" = "--help" ]; then
    echo "Usage: $0 PATH_TO_YAML_TO_EDIT"
    echo Sets all metric expiration dates in the given file to 1 year from today.
    exit 1
fi

set -ue

YAML_TO_EDIT=$1

ONE_YEAR_FROM_TODAY=$(printf "%s/%s" $(($(date +"%Y") + 1)) $(date +"%m/%d"))

sed -i "s|expiration_date: .*$|expiration_date: \"$ONE_YEAR_FROM_TODAY\"|" $YAML_TO_EDIT
