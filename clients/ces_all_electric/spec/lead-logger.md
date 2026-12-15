# Technical Spec: Lead-Attribution Logger and Magic-Link Workflow

Part of the 90-day pilot (see [../commercial/pilot-proposal.md](../commercial/pilot-proposal.md)). Database schema: [schema.sql](schema.sql).

## Architecture

- **Frontend:** `cesallelectrical.co.za` (booking form + tracked WhatsApp buttons).
- **Backend / API:** Lightweight Node/Next.js or serverless API + PostgreSQL (e.g., Supabase) hosted in a private repo.
- **Notifications:** Instant alert to the CES dispatcher/owner via WhatsApp (`wa.me` / WhatsApp Cloud API) or email/SMS with a **1-tap magic link** (no login for technicians).

## Lead status lifecycle

`New` → `Quoted` → `Completed` → `Review Sent` (or `Lost / Unreachable`)

## Endpoints

1. **`POST /api/leads`** (booking form submission)
   - Validates `customer_name`, `customer_phone`, `suburb`, `service_type`, `notes`, plus a honeypot and rate-limit check to block bots.
   - Generates `ref_code` (`CES-XXX`) and `magic_token`.
   - Inserts the record with `status = 'New'`.
   - Alerts the dispatcher with job details and the magic link: `https://ops.yourdomain.com/job/{magic_token}`

2. **`GET /go/whatsapp`** (tracked WhatsApp click)
   - Triggered from a 2-field modal (`Name`, `Suburb`, optional `Service`) or directly with a `source_page` query parameter.
   - Logs a `New` lead with a `ref_code`.
   - Redirects (`302`) to: `https://wa.me/27844846647?text=Hi%20CES%2C%20I%20need%20help%20with%20{service}%20in%20{suburb}.%20(Ref%3A%20{ref_code})`

3. **`GET /job/:magic_token`** (zero-login technician/owner view)
   - Shows `ref_code`, `customer_name`, `customer_phone` (tap-to-call), `suburb`, `service_type`, current `status`.
   - Four large mobile-friendly buttons:
     - **Mark Quoted** (input: `quoted_amount`)
     - **Mark Completed** (input: `final_amount`)
     - **Send Review Link** (opens `https://wa.me/{customer_phone}?text=...` pre-filled with the review message from [../reviews/whatsapp-templates.md](../reviews/whatsapp-templates.md), and sets status to `Review Sent`)
     - **Mark Lost** (optional reason)

4. **`POST /api/job/:magic_token/status`**
   - Validates `magic_token` and the status transition.
   - Updates `leads` (`status`, `quoted_amount`/`final_amount`, `updated_at`) and inserts an audit row into `lead_events`.

5. **`GET /admin/dashboard`** (partner and client reporting, password-protected)
   - Leads by status, breakdown by suburb and service type.
   - Stale lead alert (`status = 'New'` older than 48 hours).
   - Total completed revenue (R) and calculated partner fee (R) for monthly and Day-90 reconciliation.

## Open points

- The `magic_token` URL is a bearer credential. Decide on expiry and whether tokens are revoked once a lead is `Review Sent` or `Lost`.
- `ops.yourdomain.com` is a placeholder. Choose the real domain.
