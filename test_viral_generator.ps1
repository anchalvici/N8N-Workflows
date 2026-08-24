# Test script for n8n Viral Instagram and TikTok Script Generator
param (
    [string]$WebhookUrl = "http://localhost:5678/webhook-test/viral-generate"
)

Write-Host "============================================================" -ForegroundColor Magenta
Write-Host " [Viral Video & Reel Script Generator Test Suite]" -ForegroundColor Magenta
Write-Host " Target Webhook: $WebhookUrl" -ForegroundColor Gray
Write-Host "============================================================" -ForegroundColor Magenta

# Topic 1: Tech and AI Automation
$topic1 = @{
    topic           = "How AI automation is replacing traditional SaaS tools"
    niche           = "Tech, AI and Productivity"
    target_audience = "Freelancers, Creators and Solopreneurs"
    tone            = "High-energy, authoritative, curiosity-driven"
    platform        = "Instagram Reels and TikTok"
} | ConvertTo-Json

# Topic 2: Business and Side Hustles
$topic2 = @{
    topic           = 'How to land $2,000/month automation clients with zero coding'
    niche           = "Business and Side Hustles"
    target_audience = "Aspiring Freelancers and Agency Owners"
    tone            = "Inspirational, practical, high-value"
    platform        = "Instagram Reels and TikTok"
} | ConvertTo-Json

# Topic 3: Finance and Investing
$topic3 = @{
    topic           = "The 50/30/20 money rule is broken in 2026"
    niche           = "Personal Finance and Wealth"
    target_audience = "Young Professionals (Gen Z and Millennials)"
    tone            = "Contrarian, urgent, educational"
    platform        = "YouTube Shorts and TikTok"
} | ConvertTo-Json

function Send-Topic {
    param (
        [string]$Name,
        [string]$Payload,
        [string]$Color
    )
    Write-Host "`n--> Generating Viral Script for: $Name..." -ForegroundColor $Color
    try {
        $response = Invoke-RestMethod -Uri $WebhookUrl -Method Post -Body $Payload -ContentType "application/json" -TimeoutSec 10
        Write-Host "  [SUCCESS] Generation Request Sent!" -ForegroundColor Green
        Write-Host "  [RESPONSE] $($response | ConvertTo-Json -Compress)" -ForegroundColor DarkGray
        Write-Host "  [TIP] Check your n8n canvas at http://localhost:5678 to see the complete script and caption!" -ForegroundColor Yellow
    } catch {
        Write-Host "  [ERROR] Failed to deliver topic to n8n: $_" -ForegroundColor Red
        Write-Host "  [TIP] Ensure n8n is running and 'Listen for test event' is active on 'Inbound Topic / Idea Trigger' node." -ForegroundColor Yellow
    }
}

Write-Host "`nSelect an idea to generate a viral script for:"
Write-Host " 1. Tech and AI Automation ('AI replacing SaaS')"
Write-Host " 2. Freelance Business ('$2k/mo Automation Clients')"
Write-Host " 3. Personal Finance ('The 50/30/20 Rule is Broken')"
Write-Host " 4. Custom Topic (Enter your own topic)"

$choice = Read-Host "`nEnter option (1-4) or press Enter for 1"
if ([string]::IsNullOrWhiteSpace($choice)) { $choice = "1" }

switch ($choice) {
    "1" { Send-Topic -Name "Tech and AI Automation" -Payload $topic1 -Color Cyan }
    "2" { Send-Topic -Name "Freelance Business" -Payload $topic2 -Color Green }
    "3" { Send-Topic -Name "Personal Finance" -Payload $topic3 -Color Yellow }
    "4" {
        $customTopic = Read-Host "Enter your custom topic"
        $customPayload = @{
            topic           = $customTopic
            niche           = "General"
            target_audience = "General Audience"
            tone            = "Engaging and Viral"
            platform        = "Instagram Reels and TikTok"
        } | ConvertTo-Json
        Send-Topic -Name "Custom: $customTopic" -Payload $customPayload -Color Magenta
    }
    default { Write-Host "Invalid option." -ForegroundColor Red }
}

Write-Host "`n[Done] Review the complete script and media breakdown inside your n8n workspace." -ForegroundColor Green
