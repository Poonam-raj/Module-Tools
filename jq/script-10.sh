#!/bin/bash

set -euo pipefail

# The input for this script is the scores.json file.
# TODO: Write a command to output the total of adding together all players' first scores.

jq  '.[] | .scores' scores.json | jq '.[0]' | jq -s add

# Your output should be exactly the number 54.


# jq  '.[] | .scores' scores.json -> grab the scores data structures from the file
# jq '.[0]' -> grab the first element from each data struc
# jq -s add -> "-s" combine the elements into one single array, and add