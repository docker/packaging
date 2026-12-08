#!/bin/sh

# Copyright 2026 Docker Packaging authors
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

set -eu

distro=$1

apt-get update
apt-get install -y --no-install-recommends apt-utils bash ca-certificates curl devscripts equivs git lsb-release

# Recursive uutils chmod can overflow on Resolute armhf.
# https://bugs.launchpad.net/ubuntu/+source/rust-coreutils/+bug/2167794
if [ "$distro" = ubuntu2604 ] && [ "$(dpkg --print-architecture)" = armhf ]; then
  ln -s /usr/bin/gnuchmod /usr/local/bin/chmod
fi
