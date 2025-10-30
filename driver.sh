#!/bin/bash
# Keiler Collier
# Small bash script designed to be run as `.driver.sh`
# Provides all the args needed for your template pipeline; edit for testing purposes


PREFIX=test
MESSAGE='Hello World!'
./OikosMap -m "$MESSAGE" -pre "$PREFIX"
