#!/bin/bash -e

for x in $(sudo cephadm ls | jq '.[] | .systemd_unit' -r); do
  (set -x; sudo systemctl start $x)
done
