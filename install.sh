#!/bin/bash
#
# Kali Linux Post-Install Setup Script (Safe Utilities Only)
# Recommended general tools for a fresh Kali installation.
#
# Author: unknownbrian008
# Version: 1.0
#
# This script installs ONLY non-offensive productivity, development,
# and system utilities. Offensive security tooling is NOT included.

set -e

# --- COLORS ---------------------------------------------------
GREEN="\e[32m"
YELLOW="\e[33m"
BLUE="\e[34m"
RESET="\e[0m"

# --- HEADER ---------------------------------------------------
echo -e "${GREEN}============================================${RESET}"
echo -e "${GREEN}   Kali Linux Post-Install Setup Script     ${RESET}"
echo -e "${GREEN}============================================${RESET}"

# --- UPDATE SYSTEM --------------------------------------------
echo -e "${BLUE}Updating system...${RESET}"
sudo apt update && sudo apt -y upgrade

# --- COMMON UTILITIES -----------------------------------------
echo -e "${BLUE}Installing general utilities...${RESET}"
sudo apt install -y \
  curl wget git vim tmux htop neofetch tree unzip tar \
  build-essential software-properties-common ca-certificates gnupg apt-transport-https

# --- NETWORK TOOLS --------------------------------------------
echo -e "${BLUE}Installing network utilities...${RESET}"
sudo apt install -y \
  net-tools nmap traceroute dnsutils iperf3

# --- PYTHON ENVIRONMENT ---------------------------------------
echo -e "${BLUE}Installing Python environment...${RESET}"
sudo apt install -y \
  python3 python3-pip python3-venv python3-dev

# --- DOCKER INSTALL -------------------------------------------
echo -e "${BLUE}Checking Docker installation...${RESET}"

if ! command -v docker >/dev/null 2>&1; then
    echo -e "${YELLOW}Docker not found. Installing Docker...${RESET}"

    sudo install -m 0755 -d /etc/apt/keyrings
    curl -fsSL https://download.docker.com/linux/debian/gpg \
        | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

    echo \
      "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
      https://download.docker.com/linux/debian $(lsb_release -cs) stable" \
      | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

    sudo apt update
    sudo apt install -y \
        docker-ce docker-ce-cli containerd.io \
        docker-buildx-plugin docker-compose-plugin

    sudo usermod -aG docker "$USER"
else
    echo -e "${GREEN}Docker already installed.${RESET}"
fi

# --- CLEANUP ---------------------------------------------------
echo -e "${BLUE}Cleaning up...${RESET}"
sudo apt -y autoremove

# --- FINISH ----------------------------------------------------
echo -e "${GREEN}All done! Log out and back in to activate Docker permissions.${RESET}"
