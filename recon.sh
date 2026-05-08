#!/bin/bash

GREEN="\e[32m"
CYAN="\e[36m"
RED="\e[31m"
RESET="\e[0m"

typewriter() {
  text="$1"
  for ((i=0; i<${#text}; i++)); do
    echo -n "${text:$i:1}"
    sleep 0.02
  done
  echo
}

banner() {
  clear
  echo -e "${GREEN}"
  echo "======================================"
  echo "          ghostline-recon"
  echo "======================================"
  echo -e "${RESET}"
  typewriter "Hello, friend. Beginning local system recon..."
  echo ""
}

section() {
  echo -e "${CYAN}[+] $1${RESET}"
}

banner

section "Identity Check"
echo "User: $(whoami)"
echo "Host: $(hostname)"
echo ""

section "The Machine Behind the Mask"
uname -a
echo ""

section "Logged-in Users"
who
echo ""

section "Network Interfaces"
ip a
echo ""

section "Listening Doors"
ss -tuln
echo ""

section "Memory Vampires"
ps aux --sort=-%mem | head -n 10
echo ""

section "Disk Footprint"
df -h
echo ""

section "System Uptime"
uptime
echo ""

echo -e "${RED}"
typewriter "Recon complete. The system always leaves fingerprints."
echo -e "${RESET}"
#!/bin/bash

# ghostline-recon
# A small cyberpunk-style local system reconnaissance script.

GREEN="\e[32m"
CYAN="\e[36m"
RED="\e[31m"
YELLOW="\e[33m"
RESET="\e[0m"

typewriter() {
  text="$1"
  delay="${2:-0.06}"

  for ((i=0; i<${#text}; i++)); do
    echo -n "${text:$i:1}"
    sleep "$delay"
  done

  echo
}

loading_bar() {
  label="$1"

  echo -n -e "${YELLOW}$label ${RESET}"

  for i in {1..25}; do
    echo -n "█"
    sleep 0.04
  done

  echo -e " ${GREEN}complete${RESET}"
}

glitch_line() {
  echo -e "${GREEN}01010111 01000001 01001011 01000101${RESET}"
  sleep 0.2
  echo -e "${CYAN}signal detected...${RESET}"
  sleep 0.2
  echo -e "${GREEN}reconstructing identity layer...${RESET}"
  sleep 0.2
}

banner() {
  clear

  echo -e "${GREEN}"
  echo "======================================"
  echo "          ghostline-recon"
  echo "======================================"
  echo -e "${RESET}"

  glitch_line
  echo

  typewriter "Hello, friend. Beginning local system recon..." 0.06
  loading_bar "Initializing scan"
  echo
}

section() {
  echo
  echo -e "${CYAN}[+] $1${RESET}"
  echo "--------------------------------------"
}

banner

section "Identity Check"
echo "User: $(whoami)"
echo "Host: $(hostname)"

section "The Machine Behind the Mask"
uname -a

section "Logged-in Users"
who

section "Network Interfaces"
ip a

section "Listening Doors"
ss -tuln

section "Memory Vampires"
ps aux --sort=-%mem | head -n 10

section "Disk Footprint"
df -h

section "System Uptime"
uptime

echo
loading_bar "Finalizing report"

echo
echo -e "${RED}"
typewriter "Recon complete. The system always leaves fingerprints." 0.06
echo -e "${RESET}"
