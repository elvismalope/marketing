# CES All Electrical: Partnership Pitch and 90-Day Rollout

**Client:** CES All Electrical (`https://www.cesallelectrical.co.za/`)  
**Location:** 2 Bahamas Cres, Cosmo City, Roodepoort, 2188  
**Partner Role:** Growth, Web & Operations Software Partner  

---

## 1. The Pitch to CES All Electrical

### How to Present It (Plain-English Summary)
> "I already manage your website, and I want to help you get to the same lead volume as top competitors like `appliancerepairs.co.za`—who get steady daily bookings from Google Reviews and local suburb pages.
>
> Instead of charging you an agency retainer upfront, I'm proposing a **free 90-day pilot**. I'll upgrade `cesallelectrical.co.za`, set up your Google Business Profile and review engine, and build a simple lead-tracking system so you can see every job that comes from the website.
>
> You only cover any third-party tool costs directly (like domain renewals or SMS/widget fees if needed), commit to calling leads back within 30 minutes and sending the WhatsApp review link after each job, and if we hit our agreed targets at Day 90, we switch to a fair, pre-agreed rate per completed job."

### Proposed Commercial Terms (Pre-Agreed on Day 1, Activated at Day 91)

| Service Category | Typical SA Job Value | Fair Partner Fee (Post-Pilot) | Notes |
| :--- | :--- | :--- | :--- |
| **Appliance Repairs & Small Electrical** | R1,200 – R2,500 | **R100 – R150 per completed job** | Protects technician margins on parts and travel |
| **Gate Motors, Electric Fence, CoCs, DB Boards** | R2,500 – R15,000 | **R250 – R500 per completed job** | Paid only on completed, invoiced jobs |
| **Solar & Battery Backup Installations** | R60,000 – R250,000+ | **2% – 3% of gross** (or 5%–8% of labour) | Protects 22%–28% hardware margins |
| **Optional Ops Platform Retainer (Phase 3+)** | — | **R1,500 – R3,000 / month** + lower per-job fee | Covers ongoing hosting, AI/WhatsApp automation, and quoting/invoicing tools |

### Key Guardrails for Both Sides
* **Pilot Success Gate (Day 90):** Agree upfront on a realistic target (e.g., 25+ Google reviews and 20+ tracked leads/month) that triggers the Day-91 pricing automatically.
* **Two-Way Commitment:** CES commits to a **15–30 minute callback SLA** during business hours and sending the **Google Review WhatsApp link** after every completed job.
* **Third-Party Costs:** CES pays any third-party subscriptions directly (domain, hosting, Google Ads if used, paid review widget). Sit together for 20 minutes during onboarding so you configure everything while they enter billing details.
* **IP Ownership:** CES keeps full ownership of `cesallelectrical.co.za` and their Google Business Profile. You retain full ownership of your custom booking/dispatch/automation software and license it to CES.

---

## 2. 90-Day Pilot Rollout Plan

### Phase 1: Days 1–30 — Trust, Reviews & Lead Capture
* **Google Business Profile (Week 1):**
  * Verify Cosmo City/Roodepoort address as a **Service-Area Business** covering Roodepoort, Randburg, Fourways, Johannesburg, and Pretoria.
  * Add relevant categories (*Electrician*, *Appliance Repair Service*, *Solar Energy Equipment Supplier*, *Security System Supplier*).
  * Upload 10–15 real photos (team, vans, DB boards, solar installs).
* **Drip Google Reviews (Weeks 1–4):**
  * Generate your direct Google Review link.
  * Send **5–10 WhatsApp review requests per day** to happy clients from the past 3–6 months (never blast 30+ in one day to avoid spam filters).
  * Ask clients to mention the service and suburb (e.g., *"fridge repair in Roodepoort"*).
* **Website Quick Wins (Weeks 2–4):**
  * Fix the *"Pretoia"* typo on `/contact`.
  * Replace the 2 static testimonials with a **live Google Reviews widget** once the first 10–15 Google reviews are live.
  * Update callback SLA copy from *"2 hours"* to **15–30 minutes** during business hours.
  * State exact workmanship warranty terms (e.g., 6 months) and call-out/diagnostic fee policy upfront.
  * Deploy the **Lead Logger + Magic-Link Status Updater** (see [Section 3](#3-technical-spec)).

### Phase 2: Days 31–60 — Local SEO & Conversion Optimization
* **Suburb Landing Pages (Unique Copy, No Copy-Paste):**
  * `/appliance-repairs-roodepoort/` (Cosmo City, Honeydew, Little Falls, Wilgeheuwel, Constantia Kloof)
  * `/appliance-repairs-randburg/` (Fairland, Northcliff, Ferndale, Blairgowrie, Linden)
  * `/electrician-coc-roodepoort/` and `/electrician-fourways/`
  * `/solar-installation-johannesburg/`
* **Appliance & Brand Pages:**
  * Dedicated pages for **Fridge & Freezer**, **Washing Machine**, and **Stove & Oven** repairs.
  * Brand-targeted sections/pages for **Defy, Samsung, LG, Bosch, Smeg**.
* **FAQ Sections:** Add clear FAQs on CoC compliance, inverter/battery sizing, same-day cutoffs, and call-out fees.
* **Weekly Attribution Check-In:** 5-minute Friday review of any `New` leads older than 48 hours to keep conversion data clean.

### Phase 3: Days 61–90 — Operations Automation & Commercial Review
* **WhatsApp Job Card & Quote Helper:**
  * Send formatted job cards to technicians with a Google Maps pin.
  * Add a lightweight digital quote/invoice builder that automatically marks `Quoted` or `Completed` and triggers the Google Review WhatsApp link.
* **Day-90 Review Meeting:**
  * Present the dashboard metrics: total leads by suburb/service, quote-to-complete rate, total tracked revenue, and Google review growth.
  * Activate the pre-agreed Day-91 compensation structure.

---

## 3. Technical spec

Moved to [../spec/lead-logger.md](../spec/lead-logger.md) and [../spec/schema.sql](../spec/schema.sql).

---

*Note: This document is a commercial and technical planning guide, not formal legal advice. Have a qualified legal professional review any final partnership or service agreement before signing.*
