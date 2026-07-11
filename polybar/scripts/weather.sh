#!/bin/bash

# Get weather for Yangon
weather=$(curl -s "wttr.in/Yangon?format=%t")

if [ -n "$weather" ]; then
    echo " $weather"
else
    echo ""  # Error icon if no response
fi
