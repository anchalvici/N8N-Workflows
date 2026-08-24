# Test script for n8n AI Executive Email Assistant Workflow
param (
    [string]$WebhookUrl = "http://localhost:5678/webhook/email-inbound"
)

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host " [AI Executive Inbox Assistant & Smart Drafter Test Suite]" -ForegroundColor Cyan
Write-Host " Target Webhook: $WebhookUrl" -ForegroundColor Gray
Write-Host "============================================================" -ForegroundColor Cyan

# Test Case 1: 🔴 Urgent Client Production Outage
$email1 = @{
    from        = "marcus.vance@enterprise-client.com"
    sender_name = "Marcus Vance (VP of Technology)"
    subject     = "URGENT: Production API returning 500 errors across EU region"
    body        = "Hi Team, our production service just went down and users cannot process checkouts. We need immediate assistance from engineering leadership."
} | ConvertTo-Json

# Test Case 2: 💰 High-Intent Sales Inquiry
$email2 = @{
    from        = "clara.oswald@apexretail.io"
    sender_name = "Clara Oswald (Head of Operations)"
    subject     = "Enterprise Automation Pricing Inquiry for 50 Users"
    body        = "Hello, we loved your recent case study on CRM speed-to-lead automation. We have a team of 50 reps and want to explore onboarding pricing and timeline."
} | ConvertTo-Json

# Test Case 3: 🧾 Invoice / SaaS Receipt
$email3 = @{
    from        = "billing@cloudinfra-solutions.com"
    sender_name = "CloudInfra Billing"
    subject     = "Invoice #INV-2026-9812: Monthly Dedicated GPU Server Cluster - $1,450.00"
    body        = "Dear Customer, your invoice for the billing period Aug 1 - Aug 31 is attached. Total Amount Due: $1,450.00 USD. Due Date: September 15, 2026."
} | ConvertTo-Json

# Test Case 4: 📅 Meeting Request
$email4 = @{
    from        = "elena.rostova@venturepartner.co"
    sender_name = "Elena Rostova"
    subject     = "Coffee or 20-minute strategy call this Thursday?"
    body        = "Hi, following up on our LinkedIn conversation. Are you free for a quick 20-minute chat this Thursday afternoon to discuss strategic integration?"
} | ConvertTo-Json

# Test Case 5: ❄️ Cold Sales Pitch / Newsletter
$email5 = @{
    from        = "newsletter@growth-seo-hacks.biz"
    sender_name = "Growth SEO Hacks"
    subject     = "Boost your Google rank #1 in 7 days with bulk backlink packages"
    body        = "Hey there, we noticed your website ranking. We offer discounted guest posts, crypto backlinks, and high DA links. Unsubscribe at bottom."
} | ConvertTo-Json

function Send-Email {
    param (
        [string]$Name,
        [string]$Payload,
        [string]$Color
    )
    Write-Host "`n--> Processing Inbound Email: $Name..." -ForegroundColor $Color
    try {
        $response = Invoke-RestMethod -Uri $WebhookUrl -Method Post -Body $Payload -ContentType "application/json" -TimeoutSec 10
        Write-Host "  [SUCCESS] Email Delivered to n8n!" -ForegroundColor Green
        Write-Host "  [RESPONSE] $($response | ConvertTo-Json -Compress)" -ForegroundColor DarkGray
        Write-Host "  [TIP] Check your n8n canvas at http://localhost:5678 to inspect the generated draft and triage routing!" -ForegroundColor Yellow
    } catch {
        Write-Host "  [ERROR] Failed to deliver email to n8n: $_" -ForegroundColor Red
        Write-Host "  [TIP] Ensure n8n is running and 'Listen for test event' is active on '📧 Inbound Email Trigger' node." -ForegroundColor Yellow
    }
}

Write-Host "`nSelect an incoming email scenario to test:"
Write-Host " 1. 🔴 Urgent Client Outage (VIP Alert + Escalation Draft)"
Write-Host " 2. 💰 Sales Inquiry (Enterprise Pricing Draft + CRM Stage)"
Write-Host " 3. 🧾 Invoice / SaaS Receipt (Financial Extraction to Ledger)"
Write-Host " 4. 📅 Meeting Request (Calendar Coordination + 3 Slots)"
Write-Host " 5. ❄️ Cold Spam Pitch (Silent Archive & Daily Digest)"
Write-Host " 6. 🚀 Send ALL 5 Emails in Sequence"

$choice = Read-Host "`nEnter option (1-6) or press Enter for 6"
if ([string]::IsNullOrWhiteSpace($choice)) { $choice = "6" }

switch ($choice) {
    "1" { Send-Email -Name "🔴 Urgent Client Outage" -Payload $email1 -Color Red }
    "2" { Send-Email -Name "💰 High-Intent Sales Inquiry" -Payload $email2 -Color Yellow }
    "3" { Send-Email -Name "🧾 SaaS Billing Invoice ($1,450)" -Payload $email3 -Color Cyan }
    "4" { Send-Email -Name "📅 Strategy Call Meeting Request" -Payload $email4 -Color Green }
    "5" { Send-Email -Name "❄️ Cold SEO Pitch (Spam)" -Payload $email5 -Color DarkGray }
    "6" {
        Send-Email -Name "🔴 Urgent Client Outage" -Payload $email1 -Color Red
        Start-Sleep -Seconds 1
        Send-Email -Name "💰 High-Intent Sales Inquiry" -Payload $email2 -Color Yellow
        Start-Sleep -Seconds 1
        Send-Email -Name "🧾 SaaS Billing Invoice ($1,450)" -Payload $email3 -Color Cyan
        Start-Sleep -Seconds 1
        Send-Email -Name "📅 Strategy Call Meeting Request" -Payload $email4 -Color Green
        Start-Sleep -Seconds 1
        Send-Email -Name "❄️ Cold SEO Pitch (Spam)" -Payload $email5 -Color DarkGray
    }
    default { Write-Host "Invalid option." -ForegroundColor Red }
}

Write-Host "`n[Done] All email workflows processed. Check execution traces in n8n!" -ForegroundColor Green
