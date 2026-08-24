# ⚡ n8n AI Automation Suite: From Scratch to Production

A comprehensive, production-ready automation framework powered by **n8n (Self-Hosted via Docker)** and **xAI Grok**.

This suite includes two battle-tested automation engines:
1. 🎬 **Viral Instagram Reels & TikTok AI Video & Script Engine** (xAI Grok + 9:16 MP4 Video Renderer).
2. 💼 **B2B Inbound Lead Routing & Instant Speed-to-Lead Router** (Multi-tier scoring & instant sales alerts).

---

## 📑 Table of Contents
- [📁 Project Structure](#-project-structure)
- [⚙️ Prerequisites](#️-prerequisites)
- [🚀 1. Setup from Scratch (Docker Installation)](#-1-setup-from-scratch-docker-installation)
- [🎬 2. Workflow A: Viral Reel & TikTok AI Video Generator](#-2-workflow-a-viral-reel--tiktok-ai-video-generator)
- [💼 3. Workflow B: B2B Lead Routing & Speed-to-Lead Engine](#-3-workflow-b-b2b-lead-routing--speed-to-lead-engine)
- [🧪 4. Running Test Suites (macOS, Linux & Windows)](#-4-running-test-suites-macos-linux--windows)
- [🤖 5. Configuring AI Models & APIs (xAI Grok, ElevenLabs, Telegram)](#-5-configuring-ai-models--apis-xai-grok-elevenlabs-telegram)
- [💰 6. Freelancing & Client Deployment Blueprint](#-6-freelancing--client-deployment-blueprint)
- [🛠️ 7. Troubleshooting & FAQ](#️-7-troubleshooting--faq)

---

## 📁 Project Structure

| Component | File | Description |
| :--- | :--- | :--- |
| **Viral Video Generator** | [`viral_video_script_workflow.json`](file:///d:/n8n-work/viral_video_script_workflow.json) | xAI Grok-powered viral short-form script, hooks, and video generator for Instagram Reels & TikTok. |
| **Viral Test Suite (PowerShell)** | [`test_viral_generator.ps1`](file:///d:/n8n-work/test_viral_generator.ps1) | Windows PowerShell test script for viral generator. |
| **Viral Test Suite (macOS/Linux)** | [`test_viral_generator.sh`](file:///d:/n8n-work/test_viral_generator.sh) | macOS / Linux Bash test script for viral generator. |
| **AI Email Inbox Assistant** | [`email_assistant_workflow.json`](file:///d:/n8n-work/email_assistant_workflow.json) | Autonomous Chief of Staff: Intent classification, context-aware Gmail draft generation, invoice extraction, and VIP triage. |
| **Email Test Suite (PowerShell)** | [`test_email_assistant.ps1`](file:///d:/n8n-work/test_email_assistant.ps1) | Windows PowerShell test suite for 5 email scenarios (Urgent, Sales, Invoice, Meeting, Spam). |
| **Email Test Suite (macOS/Linux)** | [`test_email_assistant.sh`](file:///d:/n8n-work/test_email_assistant.sh) | macOS / Linux Bash test suite for 5 email scenarios. |
| **B2B Lead Routing Engine** | [`lead_routing_workflow.json`](file:///d:/n8n-work/lead_routing_workflow.json) | Speed-to-lead automated routing, AI lead scoring (0-100), and multi-tier prioritization. |
| **Lead Test Suite (PowerShell)** | [`test_leads.ps1`](file:///d:/n8n-work/test_leads.ps1) | Windows PowerShell simulated incoming leads ($15k, $4k, $200). |
| **Lead Test Suite (macOS/Linux)** | [`test_leads.sh`](file:///d:/n8n-work/test_leads.sh) | macOS / Linux Bash simulated incoming leads ($15k, $4k, $200). |

---

## ⚙️ Prerequisites

Before starting, ensure you have:
1. **Docker Desktop** installed and running on your machine ([Download Docker](https://www.docker.com/products/docker-desktop/)).
2. **Git** installed.
3. (Optional) **xAI Grok API Key** from [console.x.ai](https://console.x.ai).

---

## 🚀 1. Setup from Scratch (Docker Installation)

### Step 1: Start n8n Local Container
From the root project directory, run:
```bash
docker compose up -d
```
*This will pull the official `docker.n8n.io/n8nio/n8n:latest` image, create a persistent named volume `n8n_data` (so your workflows, credentials, and settings are never lost), and expose port `5678`.*

### Step 2: Verify Container Health
```bash
docker ps
```
*You should see `n8n_local` running with status `Up` on `0.0.0.0:5678->5678/tcp`.*

### Step 3: Create Your Owner Account
1. Open your web browser and navigate to:
   👉 **[http://localhost:5678](http://localhost:5678)**
2. Enter your **Email**, **First Name**, **Last Name**, and a **Password** to create your local administrator account.
3. Click **Get Started** to enter your n8n workspace.

---

## 🎬 2. Workflow A: Viral Reel & TikTok AI Video Generator

An automated content creation machine inspired by the viral Reddit automation trend.

```mermaid
flowchart LR
    A[Topic / Idea Input<br>Form / Script / Cron] --> B[🧠 1. Grok Script & Prompt AI<br>Generates Hooks & Script]
    B --> C[🎬 2. Video Prompt Engine<br>Formats 9:16 Video Prompt]
    C --> D[🎥 3. Start Grok Video<br>POST /v1/videos/generations]
    D --> E[⏳ 4. Poll Video Status<br>GET /v1/videos/{id}]
    E --> F[📥 5. Download MP4 Binary<br>Binary Video Stream]
    F --> G[📦 6. Playable Grok Video<br>Watch & Download in n8n]
```

### What this Workflow Produces:
* **3 High-Retention Psychological Hooks**: Curiosity gap, contrarian truth, and high-stakes before/after.
* **60-Second Video Script**: Timestamped from `0:00` to `0:60` with precise visual camera and subtitle cues.
* **Audio Voiceover Text**: Formatted for ElevenLabs or voice recording.
* **Playable 9:16 Vertical MP4 Video**: Rendered binary file playable directly inside n8n.
* **SEO Instagram & TikTok Caption**: Copy-paste caption with hashtag stacks and comment lead-magnet CTAs.

### How to Import:
1. Open [`viral_video_script_workflow.json`](file:///d:/n8n-work/viral_video_script_workflow.json), select all and copy (`Ctrl + A`, `Ctrl + C`).
2. In n8n (`http://localhost:5678`), click **Workflows** -> **Create Workflow**.
3. Click anywhere on the canvas and press **`Ctrl + V`** (or `Cmd + V` on macOS).
4. Click **Save** in the top right.

---

## 💼 3. Workflow B: B2B Lead Routing & Speed-to-Lead Engine

A high-value B2B automation that qualifies inbound leads and alerts sales reps in under 5 minutes.

```mermaid
flowchart TD
    A[Inbound Webhook<br>Website Form / Ads] --> B[AI Lead Scorer & Enricher<br>Evaluates Budget & Urgency]
    B --> C{Priority Tier}
    C -- "🔥 HOT Lead (Score >= 75)" --> D[Instant Discord/Slack Alert<br>+ Fast-Track CRM Sync]
    C -- "⚡ WARM Lead (40 - 74)" --> E[Standard CRM Log<br>+ Nurture Email Queue]
    C -- "❄️ COLD Lead (< 40)" --> F[Quiet Archive / Log]
```

### How to Import:
---

## 📧 4. Workflow C: Autonomous AI Executive Email Assistant & Smart Draft Engine

An autonomous Chief of Staff that classifies incoming emails, extracts financial invoices, coordinates meeting slots, and drafts hyper-personalized responses directly in Gmail Drafts (human-in-the-loop).

```mermaid
flowchart TD
    A[Inbound Email Trigger<br>Webhook / Gmail / Outlook] --> B[AI Intent & Sentiment Classifier<br>Grok / OpenAI / Claude]
    
    B -->|🔴 URGENT_VIP| C[1. Urgent Alert Builder<br>Telegram / Slack ping + Empathetic Draft]
    B -->|💰 SALES_INQUIRY| D[2. Knowledge Base RAG Drafter<br>Writes response in Gmail Drafts]
    B -->|🧾 INVOICE_RECEIPT| E[3. Financial Data Extractor<br>Vendor, Amount, Due Date -> Accounting Log]
    B -->|📅 MEETING_REQUEST| F[4. Smart Calendar Coordinator<br>Drafts reply with 3 open booking slots]
    B -->|❄️ NOISE_NEWSLETTER| G[5. Low-Priority Archive & Digest]
```

### What this Workflow Produces:
* **🔴 Urgent VIP Alerts**: Flags outages or VIP client queries and sends instant alerts with 1-click actions.
* **💰 Sales Inquiries**: Writes tailored objection-handling drafts and sets CRM stages.
* **🧾 Invoice & Receipt Extraction**: Extracts vendor, amount, due date, and logs into accounting.
* **📅 Smart Calendar Coordination**: Proposes 3 open meeting slots with booking links.
* **❄️ Noise & Newsletter Filtering**: Archives cold spam quietly into a daily digest.

### How to Import:
1. Open [`email_assistant_workflow.json`](file:///d:/n8n-work/email_assistant_workflow.json), select all and copy.
2. In n8n, create a new workflow, click the canvas, and press **`Ctrl + V`** (or `Cmd + V` on macOS).
3. Click **Save**.

---

## 🧪 4. Running Test Suites (macOS, Linux & Windows)

### Testing Workflow A (Viral Video Generator)

#### On macOS / Linux (Terminal / Bash / Zsh):
```bash
chmod +x test_viral_generator.sh
./test_viral_generator.sh
```

#### On Windows (PowerShell):
```powershell
.\test_viral_generator.ps1
```
*Select option `1` (Tech & AI), `2` (Freelance Business), `3` (Personal Finance), or `4` to type any custom topic.*

---

### Testing Workflow B (B2B Lead Router)

#### On macOS / Linux:
```bash
chmod +x test_leads.sh
./test_leads.sh
```

### Testing Workflow C (AI Executive Email Assistant)

#### On macOS / Linux:
```bash
chmod +x test_email_assistant.sh
./test_email_assistant.sh
```

#### On Windows (PowerShell):
```powershell
.\test_email_assistant.ps1
```
*Simulates incoming emails: 🔴 Urgent Client Outage, 💰 Enterprise Sales Inquiry, 🧾 $1,450 SaaS Invoice, 📅 Meeting Request, and ❄️ Cold Spam.*
*Simulates incoming $15k Enterprise leads, $4k Consulting leads, and $200 spam inquiries.*

---

## 🤖 5. Configuring AI Models & APIs

### 1. Setting Up xAI Grok Key
* Your workflow is pre-configured with the official xAI endpoint:
  * **Chat / Script Engine**: `https://api.x.ai/v1/chat/completions` (`model: grok-4.6`)
  * **Video Generation**: `https://api.x.ai/v1/videos/generations` (`model: grok-imagine-video`)
* If you need to update your key, double-click **`🧠 1. Grok Script & Prompt AI`** -> Under **Headers**, update `Authorization: Bearer YOUR_XAI_KEY`.

### 2. (Optional) Auto-Send Scripts to Telegram
1. In n8n, search and add the **Telegram** node at the end of the workflow.
2. Enter your Bot Token from `@BotFather` and your Chat ID.
3. Map message text to: `={{ $json.formatted_full_script_markdown }}`.

### 3. (Optional) Auto-Log into Notion Content Calendar
1. Add the **Notion** node.
2. Connect your Notion API token and select your Database.
3. Map columns: `Title = {{ $json.topic }}`, `Hook = {{ $json.hook }}`, `Status = Ready to Record`.

---

## 💰 6. Freelancing & Client Deployment Blueprint

### How to Package and Sell These Automations:

| Service | Target Client | Typical Pricing | Deliverables |
| :--- | :--- | :--- | :--- |
| **Instant Speed-to-Lead Engine** | B2B Agencies, Real Estate, SaaS, Med Spas | **$1,500 – $4,000** setup + $300/mo retainer | Inbound form webhook + Lead scoring + Slack/SMS instant alert + HubSpot/GoHighLevel sync. |
| **Done-For-You Viral Content Pipeline** | Creators, Coaches, Marketing Agencies | **$800 – $2,500** setup + $250/mo retainer | Daily trend scraper + Grok AI script writer + Notion calendar sync + Telegram alert. |

---

## 🛠️ 7. Troubleshooting & FAQ

#### Q: How do I access n8n after restarting my computer?
Run `docker compose up -d` in `d:\n8n-work`. Your workflows and data are safely persisted in Docker volume `n8n_data`.

#### Q: Webhook node shows "Waiting for test event" but nothing happens?
Make sure you ran the test script targeting the test URL (`/webhook-test/...`). When deploying to live production, toggle the workflow state to **Active** in the top right and use the production URL (`/webhook/...`).

#### Q: Where is the generated video stored?
In node **`📦 6. Playable Grok Video Output`**, click the **Binary** tab in the right-hand OUTPUT panel to play or download the generated `.mp4` file.
