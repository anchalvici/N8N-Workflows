#!/usr/bin/env bash

# Test script for n8n B2B Lead Routing Workflow (macOS / Linux / Bash)
WEBHOOK_URL="${1:-http://localhost:5678/webhook-test/lead-ingest}"

# ANSI Colors
CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
MAGENTA='\033[0;35m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${CYAN}=================================================${NC}"
echo -e "${CYAN} [n8n B2B Lead Routing Test Suite] (macOS/Linux)${NC}"
echo -e " Target Webhook: ${CYAN}${WEBHOOK_URL}${NC}"
echo -e "${CYAN}=================================================${NC}"

# Test Case 1: HOT Lead ($15,000 Budget, Urgent Timeline)
HOT_LEAD='{
  "full_name": "Sarah Jenkins",
  "company": "Apex Cloud Logistics",
  "company_size": 85,
  "email": "sjenkins@apexcloud.io",
  "phone": "+1-555-987-6543",
  "budget": 15000,
  "timeline": "urgent_this_week",
  "message": "We are looking to hire a team to automate our ERP-to-HubSpot data pipeline immediately. Please send a proposal or schedule a demo call.",
  "source": "Google Search Ads - Enterprise Lead Form"
}'

# Test Case 2: WARM Lead ($4,000 Budget, 30-day Timeline)
WARM_LEAD='{
  "full_name": "David Miller",
  "company": "Miller Consulting Group",
  "company_size": 15,
  "email": "david@millergroup.com",
  "phone": "+1-555-321-7654",
  "budget": 4000,
  "timeline": "within_month",
  "message": "Interested in learning more about your automation packages for small business consulting teams.",
  "source": "LinkedIn Organic Post"
}'

# Test Case 3: COLD / Spam Lead ($200 Budget, Guest Post Pitch)
COLD_LEAD='{
  "full_name": "Alex Guest",
  "company": "SEO Boost Pro",
  "company_size": 2,
  "email": "promo@cheapbacklinks.net",
  "phone": "N/A",
  "budget": 200,
  "timeline": "someday_exploring",
  "message": "Hey, we offer high quality guest post seo services and crypto link building discounts.",
  "source": "Website Footer Form"
}'

send_lead() {
  local name="$1"
  local payload="$2"
  local color="$3"

  echo -e "\n${color}--> Sending ${name}...${NC}"

  response=$(curl -sS -X POST "${WEBHOOK_URL}" \
    -H "Content-Type: application/json" \
    -d "${payload}" 2>&1)

  if [ $? -eq 0 ]; then
    echo -e "  ${GREEN}[SUCCESS] Response Status: Success${NC}"
    echo -e "  [RESPONSE] ${response}"
  else
    echo -e "  ${RED}[ERROR] Failed to deliver lead: ${response}${NC}"
    echo -e "  ${YELLOW}[TIP] Ensure n8n is running and 'Listen for test event' or 'Active' toggle is enabled on the Webhook node.${NC}"
  fi
}

echo -e "\nSelect an option to test:"
echo -e " 1. Send ${YELLOW}HOT Lead ($15k Enterprise)${NC}"
echo -e " 2. Send ${CYAN}WARM Lead ($4k Consulting)${NC}"
echo -e " 3. Send ${MAGENTA}COLD Lead (Spam/Unqualified)${NC}"
echo -e " 4. Send ${GREEN}ALL 3 Leads in sequence${NC}"

read -p "Enter option (1-4) or press Enter for 4: " choice
choice="${choice:-4}"

case "${choice}" in
  1)
    send_lead "HOT Lead" "${HOT_LEAD}" "${YELLOW}"
    ;;
  2)
    send_lead "WARM Lead" "${WARM_LEAD}" "${CYAN}"
    ;;
  3)
    send_lead "COLD Lead" "${COLD_LEAD}" "${MAGENTA}"
    ;;
  4)
    send_lead "HOT Lead" "${HOT_LEAD}" "${YELLOW}"
    sleep 1
    send_lead "WARM Lead" "${WARM_LEAD}" "${CYAN}"
    sleep 1
    send_lead "COLD Lead" "${COLD_LEAD}" "${MAGENTA}"
    ;;
  *)
    echo -e "${RED}Invalid option.${NC}"
    ;;
esac

echo -e "\n${GREEN}[Done] Test complete. Check your n8n execution history at http://localhost:5678${NC}"
