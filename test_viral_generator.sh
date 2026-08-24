#!/usr/bin/env bash

# Test script for n8n Viral Video & Script Generator (macOS / Linux / Bash)
WEBHOOK_URL="${1:-http://localhost:5678/webhook-test/viral-generate}"

# ANSI Colors
CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
MAGENTA='\033[0;35m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${MAGENTA}============================================================${NC}"
echo -e "${MAGENTA} [Viral Video & Reel Script Generator Test Suite] (macOS/Linux)${NC}"
echo -e " Target Webhook: ${CYAN}${WEBHOOK_URL}${NC}"
echo -e "${MAGENTA}============================================================${NC}"

# Payloads
TOPIC_1='{
  "topic": "How AI automation is replacing traditional SaaS tools",
  "niche": "Tech, AI and Productivity",
  "target_audience": "Freelancers, Creators and Solopreneurs",
  "tone": "High-energy, authoritative, curiosity-driven",
  "platform": "Instagram Reels and TikTok"
}'

TOPIC_2='{
  "topic": "How to land $2,000/month automation clients with zero coding",
  "niche": "Business and Side Hustles",
  "target_audience": "Aspiring Freelancers and Agency Owners",
  "tone": "Inspirational, practical, high-value",
  "platform": "Instagram Reels and TikTok"
}'

TOPIC_3='{
  "topic": "The 50/30/20 money rule is broken in 2026",
  "niche": "Personal Finance and Wealth",
  "target_audience": "Young Professionals (Gen Z and Millennials)",
  "tone": "Contrarian, urgent, educational",
  "platform": "YouTube Shorts and TikTok"
}'

send_topic() {
  local name="$1"
  local payload="$2"
  local color="$3"

  echo -e "\n${color}--> Generating Viral Script for: ${name}...${NC}"
  
  response=$(curl -sS -X POST "${WEBHOOK_URL}" \
    -H "Content-Type: application/json" \
    -d "${payload}" 2>&1)

  if [ $? -eq 0 ]; then
    echo -e "  ${GREEN}[SUCCESS] Generation Request Sent!${NC}"
    echo -e "  [RESPONSE] ${response}"
    echo -e "  ${YELLOW}[TIP] Check your n8n canvas at http://localhost:5678 to see the complete script and video!${NC}"
  else
    echo -e "  ${RED}[ERROR] Failed to deliver topic to n8n: ${response}${NC}"
    echo -e "  ${YELLOW}[TIP] Ensure n8n is running and 'Listen for test event' is active on 'Inbound Topic / Idea Trigger' node.${NC}"
  fi
}

echo -e "\nSelect an idea to generate a viral script for:"
echo -e " 1. ${CYAN}Tech and AI Automation ('AI replacing SaaS')${NC}"
echo -e " 2. ${GREEN}Freelance Business ('$2k/mo Automation Clients')${NC}"
echo -e " 3. ${YELLOW}Personal Finance ('The 50/30/20 Rule is Broken')${NC}"
echo -e " 4. ${MAGENTA}Custom Topic (Enter your own topic)${NC}"

read -p "Enter option (1-4) or press Enter for 1: " choice
choice="${choice:-1}"

case "${choice}" in
  1)
    send_topic "Tech and AI Automation" "${TOPIC_1}" "${CYAN}"
    ;;
  2)
    send_topic "Freelance Business" "${TOPIC_2}" "${GREEN}"
    ;;
  3)
    send_topic "Personal Finance" "${TOPIC_3}" "${YELLOW}"
    ;;
  4)
    read -p "Enter your custom topic: " custom_topic
    custom_payload=$(cat <<EOF
{
  "topic": "${custom_topic}",
  "niche": "General",
  "target_audience": "General Audience",
  "tone": "Engaging and Viral",
  "platform": "Instagram Reels and TikTok"
}
EOF
)
    send_topic "Custom: ${custom_topic}" "${custom_payload}" "${MAGENTA}"
    ;;
  *)
    echo -e "${RED}Invalid option.${NC}"
    ;;
esac

echo -e "\n${GREEN}[Done] Review the complete script and media breakdown inside your n8n workspace.${NC}"
