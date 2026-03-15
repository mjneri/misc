#!/bin/bash

# Use lp --help to view the available options.
# Location of test pages are in /usr/share/cups/data

lp -d WiFi_HP_Ink_Tank_115 superink-printer-ink-test-4colors.pdf

# Note: superink-printer-ink-test-4colors.pdf is in the $PWD, and can be modified to poiint to any document