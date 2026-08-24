# Test script for n8n B2B Lead Routing Workflow
param (
    [string]$WebhookUrl = "http://localhost:5678/webhook-test/lead-ingest"
)

Write-Host "=================================================" -ForegroundColor Cyan
Write-Host " [n8n B2B Lead Routing Test Suite]" -ForegroundColor Cyan
Write-Host " Target Webhook: $WebhookUrl" -ForegroundColor Gray
Write-Host "=================================================" -ForegroundColor Cyan

# Test Case 1: HOT Lead ($15,000 Budget, Urgent Timeline)
$hotLead = @{
    full_name    = "Sarah Jenkins"
    company      = "Apex Cloud Logistics"
    company_size = 85
    email        = "sjenkins@apexcloud.io"
    phone        = "+1-555-987-6543"
    budget       = 15000
    timeline     = "urgent_this_week"
    message      = "We are looking to hire a team to automate our ERP-to-HubSpot data pipeline immediately. Please send a proposal or schedule a demo call."
    source       = "Google Search Ads - Enterprise Lead Form"
} | ConvertTo-Json

# Test Case 2: WARM Lead ($4,000 Budget, 30-day Timeline)
$warmLead = @{
    full_name    = "David Miller"
    company      = "Miller Consulting Group"
    company_size = 15
    email        = "david@millergroup.com"
    phone        = "+1-555-321-7654"
    budget       = 4000
    timeline     = "within_month"
    message      = "Interested in learning more about your automation packages for small business consulting teams."
    source       = "LinkedIn Organic Post"
} | ConvertTo-Json

# Test Case 3: COLD / Spam Lead ($200 Budget, Guest Post Pitch)
$coldLead = @{
    full_name    = "Alex Guest"
    company      = "SEO Boost Pro"
    company_size = 2
    email        = "promo@cheapbacklinks.net"
    phone        = "N/A"
    budget       = 200
    timeline     = "someday_exploring"
    message      = "Hey, we offer high quality guest post seo services and crypto link building discounts."
    source       = "Website Footer Form"
} | ConvertTo-Json

function Send-Lead {
    param (
        [string]$Name,
        [string]$Payload,
        [string]$Color
    )
    Write-Host "`n--> Sending $Name..." -ForegroundColor $Color
    try {
        $response = Invoke-RestMethod -Uri $WebhookUrl -Method Post -Body $Payload -ContentType "application/json" -TimeoutSec 10
        Write-Host "  [SUCCESS] Response Status: Success" -ForegroundColor Green
        Write-Host "  [RESPONSE] $($response | ConvertTo-Json -Compress)" -ForegroundColor DarkGray
    } catch {
        Write-Host "  [ERROR] Failed to deliver lead: $_" -ForegroundColor Red
        Write-Host "  [TIP] Ensure n8n is running and 'Listen for test event' or 'Active' toggle is enabled on the Webhook node." -ForegroundColor Yellow
    }
}

Write-Host "`nSelect an option to test:"
Write-Host " 1. Send HOT Lead ($15k Enterprise)"
Write-Host " 2. Send WARM Lead ($4k Consulting)"
Write-Host " 3. Send COLD Lead (Spam/Unqualified)"
Write-Host " 4. Send ALL 3 Leads in sequence"

$choice = Read-Host "`nEnter option (1-4) or press Enter for 4"
if ([string]::IsNullOrWhiteSpace($choice)) { $choice = "4" }

switch ($choice) {
    "1" { Send-Lead -Name "HOT Lead" -Payload $hotLead -Color Yellow }
    "2" { Send-Lead -Name "WARM Lead" -Payload $warmLead -Color Cyan }
    "3" { Send-Lead -Name "COLD Lead" -Payload $coldLead -Color Magenta }
    "4" {
        Send-Lead -Name "HOT Lead" -Payload $hotLead -Color Yellow
        Start-Sleep -Seconds 1
        Send-Lead -Name "WARM Lead" -Payload $warmLead -Color Cyan
        Start-Sleep -Seconds 1
        Send-Lead -Name "COLD Lead" -Payload $coldLead -Color Magenta
    }
    default { Write-Host "Invalid option." -ForegroundColor Red }
}

Write-Host "`n[Done] Test complete. Check your n8n execution history at http://localhost:5678" -ForegroundColor Green
