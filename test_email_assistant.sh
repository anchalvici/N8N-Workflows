#!/usr/bin/env bash

# Test script for n8n AI Executive Email Assistant Workflow (macOS / Linux / Bash)
WEBHOOK_URL="${1:-http://localhost:5678/webhook/email-inbound}"

# ANSI Colors
CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
MAGENTA='\033[0;35m'
RED='\033[0;31m'
GRAY='\033[1;30m'
NC='\033[0m' # No Color

echo -e "${CYAN}============================================================${NC}"
echo -e "${CYAN} [AI Executive Inbox Assistant & Smart Drafter Test Suite] (macOS/Linux)${NC}"
echo -e " Target Webhook: ${CYAN}${WEBHOOK_URL}${NC}"
echo -e "${CYAN}============================================================${NC}"

EMAIL_1='{
  "from": "marcus.vance@enterprise-client.com",
  "sender_name": "Marcus Vance (VP of Technology)",
  "subject": "URGENT: Production API returning 500 errors across EU region",
  "body": "Hi Team, our production service just went down and users cannot process checkouts. We need immediate assistance from engineering leadership."
}'

EMAIL_2='{
  "from": "clara.oswald@apexretail.io",
  "sender_name": "Clara Oswald (Head of Operations)",
  "subject": "Enterprise Automation Pricing Inquiry for 50 Users",
  "body": "Hello, we loved your recent case study on CRM speed-to-lead automation. We have a team of 50 reps and want to explore onboarding pricing and timeline."
}'

EMAIL_3='{
  "from": "billing@cloudinfra-solutions.com",
  "sender_name": "CloudInfra Billing",
  "subject": "Invoice #INV-2026-9812: Monthly Dedicated GPU Server Cluster - $1,450.00",
  "body": "Dear Customer, your invoice for the billing period Aug 1 - Aug 31 is attached. Total Amount Due: $1,450.00 USD. Due Date: September 15, 2026."
}'

EMAIL_4='{
  "from": "elena.rostova@venturepartner.co",
  "sender_name": "Elena Rostova",
  "subject": "Coffee or 20-minute strategy call this Thursday?",
  "body": "Hi, following up on our LinkedIn conversation. Are you free for a quick 20-minute chat this Thursday afternoon to discuss strategic integration?"
}'

EMAIL_5='{
  "from": "newsletter@growth-seo-hacks.biz",
  "sender_name": "Growth SEO Hacks",
  "subject": "Boost your Google rank #1 in 7 days with bulk backlink packages",
  "body": "Hey there, we noticed your website ranking. We offer discounted guest posts, crypto backlinks, and high DA links. Unsubscribe at bottom."
}'

send_email() {
  local name="$1"
  local payload="$2"
  local color="$3"

  echo -e "\n${color}--> Processing Inbound Email: ${name}...${NC}"
  
  response=$(curl -sS -X POST "${WEBHOOK_URL}" \
    -H "Content-Type: application/json" \
    -d "${payload}" 2>&1)

  if [ $? -eq 0 ]; then
    echo -e "  ${GREEN}[SUCCESS] Email Delivered to n8n!${NC}"
    echo -e "  [RESPONSE] ${response}"
    echo -e "  ${YELLOW}[TIP] Check your n8n canvas at http://localhost:5678 to inspect the generated draft!${NC}"
  else
    echo -e "  ${RED}[ERROR] Failed to deliver email to n8n: ${response}${NC}"
    echo -e "  ${YELLOW}[TIP] Ensure n8n is running and 'Listen for test event' is active on '📧 Inbound Email Trigger' node.${NC}"
  fi
}

echo -e "\nSelect an incoming email scenario to test:"
echo -e " 1. ${RED}🔴 Urgent Client Outage (VIP Alert + Escalation Draft)${NC}"
echo -e " 2. ${YELLOW}💰 Sales Inquiry (Enterprise Pricing Draft + CRM Stage)${NC}"
echo -e " 3. ${CYAN}🧾 Invoice / SaaS Receipt (Financial Extraction to Ledger)${NC}"
echo -e " 4. ${GREEN}📅 Meeting Request (Calendar Coordination + 3 Slots)${NC}"
echo -e " 5. ${GRAY}❄️ Cold Spam Pitch (Silent Archive & Daily Digest)${NC}"
echo -e " 6. ${MAGENTA}🚀 Send ALL 5 Emails in Sequence${NC}"

read -p "Enter option (1-6) or press Enter for 6: " choice
choice="${choice:-6}"

case "${choice}" in
  1)
    send_email "🔴 Urgent Client Outage" "${EMAIL_1}" "${RED}"
    ;;
  2)
    send_email "💰 High-Intent Sales Inquiry" "${EMAIL_2}" "${YELLOW}"
    ;;
  3)
    send_email "🧾 SaaS Billing Invoice ($1,450)" "${EMAIL_3}" "${CYAN}"
    ;;
  4)
    send_email "📅 Strategy Call Meeting Request" "${EMAIL_4}" "${GREEN}"
    ;;
  5)
    send_email "❄️ Cold SEO Pitch (Spam)" "${EMAIL_5}" "${GRAY}"
    ;;
  6)
    send_email "🔴 Urgent Client Outage" "${EMAIL_1}" "${RED}"
    sleep 1
    send_email "💰 High-Intent Sales Inquiry" "${EMAIL_2}" "${YELLOW}"
    sleep 1
    send_email "🧾 SaaS Billing Invoice ($1,450)" "${EMAIL_3}" "${CYAN}"
    sleep 1
    send_email "📅 Strategy Call Meeting Request" "${EMAIL_4}" "${GREEN}"
    sleep 1
    send_email "❄️ Cold SEO Pitch (Spam)" "${EMAIL_5}" "${GRAY}"
    ;;
  *)
    echo -e "${RED}Invalid option.${NC}"
    ;;
esac

echo -e "\n${GREEN}[Done] All email workflows processed. Check execution traces in n8n!${NC}"
