#!/bin/bash

# Update package list
apt-get update

# Install Chrome
apt-get install -y wget gnupg unzip
wget -q -O - https://dl.google.com/linux/linux_signing_key.pub | apt-key add -
sh -c 'echo "deb [arch=amd64] http://dl.google.com/linux/chrome/deb/ stable main" >> /etc/apt/sources.list.d/google-chrome.list'
apt-get update
apt-get install -y google-chrome-stable

# Install essential libs (Chrome dependencies)
apt-get install -y libnss3 libxss1 libappindicator1 libindicator7 libgbm1 libasound2 libatk-bridge2.0-0 libgtk-3-0

# Verify installation
google-chrome --version
