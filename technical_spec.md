# Watch Dogs — Technical Spec

## 1. Product summary
Watch Dogs is a lightweight alert-and-wishlist platform. Users track items they care about, get notified on price drops, stock changes, or availability updates, and can share wishlists with friends, family, or communities.

The product has two loops:

1. **Watch loop**: track item → detect change → notify user.
2. **Wishlist loop**: save item → organize list → share list → collaborate or gift.

The product should feel useful even with zero AI. AI is an assistant layer, not the core dependency.

---

## 2. Primary user stories

### Shopper
- Save an item from a retailer, marketplace, or manual link.
- Set target price, urgency, and alert channel.
- Receive alerts when the item drops, returns, or matches criteria.
- Share a wishlist via link, QR code, or messaging.

### Gifter
- Open a shared wishlist.
- See item priority, status, and price history.
- Reserve an item to avoid duplicate gifts.
- Mark an item as bought.

### Admin / operator
- Review failed scrapes.
- Monitor alert delivery.
- Override spam rules.
- Add sources and adjust tracking frequency.

---

## 3. Core features

### 3.1 Watchlists
- Create list
- Add item by URL, search, or manual entry
- Set target price and notes
- Track categories:
  - electronics
  - fashion
  - groceries
  - gaming
  - home goods
  - collectibles
  - travel
  - subscriptions / renewals

### 3.2 Sharing
- Public share link
- Private invite link
- QR code share
- “Reserve item” toggle
- Gift note field
- Duplicate purchase prevention

### 3.3 Alerts
- Price drop
- Back in stock
- New seller / new offer
- Coupon found
- Urgency reminder
- “Low confidence, verify manually” warning

### 3.4 AI layer
Use AI only where it adds leverage:
- classify product pages
- normalize messy item titles
- summarize what changed
- generate a friendly alert message
- suggest substitutes when the exact item is unavailable

### 3.5 Visual wishlist mode
A shareable list page should have:
- animated item cards
- progress rings / bars for target prices
- “still waiting” pulse state
- “reserved” badge
- confetti or subtle motion when an item is bought

This should be implemented as a separate frontend module so the core tracking system remains simple.

---

## 4. Recommended architecture

### 4.1 MVP stack
- Frontend: Next.js + Tailwind
- Backend: Supabase
- Scraping: Playwright
- Queue: BullMQ + Redis
- Alerts: Resend + Twilio/WhatsApp
- Payments: Stripe for premium plans
- Auth: Supabase Auth
- Storage: Supabase Storage or S3-compatible storage
- Analytics: PostHog

### 4.2 Alternative stack A: Python-first
- Frontend: Next.js or Remix
- API: FastAPI
- DB: PostgreSQL
- Queue: Celery + Redis
- Scraping: Playwright / BeautifulSoup
- Alerts: SendGrid + WhatsApp API
- Cache: Redis
- Search: Meilisearch or Postgres FTS

Best for: heavy scraping, fast iteration, Python team.

### 4.3 Alternative stack B: low-code / ops-heavy
- Orchestration: n8n
- DB: Airtable or Supabase
- Scraping: Apify
- Alerts: Make + email/SMS/WhatsApp
- Frontend: Webflow or simple Next.js front end

Best for: fastest market test, less engineering.

### 4.4 Alternative stack C: mobile-first consumer app
- App: React Native / Expo
- Backend: Supabase
- Tracking jobs: serverless workers
- Notifications: Firebase + WhatsApp/email fallback

Best for: social wishlist and viral sharing.

---

## 5. System flows

### 5.1 Add item flow
1. User pastes a URL.
2. Scraper fetches page.
3. Parser extracts title, price, image, availability, retailer.
4. AI normalizes title and category.
5. Record saved to DB.
6. Watch schedule created.

### 5.2 Change detection flow
1. Scheduler checks tracked items.
2. Scraper revisits source.
3. Compare current state to last snapshot.
4. If change matches user rules:
   - queue notification
   - update price history
   - update item timeline

### 5.3 Share wishlist flow
1. User marks list as shareable.
2. System generates public tokenized link.
3. Optional QR code rendered.
4. Gifter opens list.
5. Gifter reserves or buys item.
6. List state updates for everyone with access.

### 5.4 Reserve / buy flow
1. Gifter clicks reserve.
2. Item status changes to `reserved`.
3. Owner sees reserved badge.
4. Reservation expires after chosen TTL unless confirmed bought.

---

## 6. Data model

### users
- id
- name
- email
- phone
- created_at

### watchlists
- id
- owner_user_id
- title
- description
- visibility: private | shared | public
- share_token
- created_at

### watch_items
- id
- watchlist_id
- source_url
- source_type
- title
- normalized_title
- image_url
- current_price
- target_price
- currency
- category
- status: active | reserved | bought | removed
- last_checked_at
- last_changed_at

### price_snapshots
- id
- watch_item_id
- price
- availability
- seller_name
- captured_at

### notifications
- id
- watch_item_id
- user_id
- channel
- event_type
- body
- delivered_at
- status

### reservations
- id
- watch_item_id
- reserved_by_user_id
- expires_at
- status

### audit_events
- id
- entity_type
- entity_id
- event_type
- payload_json
- created_at

---

## 7. APIs

### Public
- `POST /api/watchlists`
- `POST /api/watchlists/{id}/share`
- `GET /api/shared/{token}`
- `POST /api/items`
- `POST /api/items/{id}/reserve`
- `POST /api/items/{id}/mark-bought`

### Internal
- `POST /api/jobs/scan-item`
- `POST /api/jobs/send-alert`
- `POST /api/jobs/reconcile-reservation`

---

## 8. Background jobs

### Scheduler cadence
- fast-moving items: every 30–60 minutes
- normal items: every 6–24 hours
- low-priority items: every 2–3 days

### Job types
- `scan_item`
- `refresh_metadata`
- `compare_snapshots`
- `send_notification`
- `expire_reservation`
- `generate_share_preview`

---

## 9. UI spec

### Main screens
- Home
- Add item
- Watchlist detail
- Shared wishlist
- Alerts inbox
- Price history
- Settings

### Shared wishlist page
- clean card layout
- item image
- current price vs target price
- status badge
- reserve button
- bought indicator
- subtle animation on new price drop

### Motion
Use restrained motion:
- item cards fade/slide in
- price drop pulse
- reserve badge soft glow
- bought state confetti or checkmark pop

---

## 10. AI prompts and guardrails

### Useful prompts
- “Extract the core product name and price from this page.”
- “Summarize the change since the last snapshot.”
- “Turn this item into a friendly alert message.”
- “Suggest 3 close substitutes if exact item is unavailable.”

### Guardrails
- Never invent stock or price.
- Never mark an item as bought without explicit user action.
- Never send duplicate alerts within the suppression window.
- Always show source and timestamp for each change.

---

## 11. Security and abuse prevention
- Tokenized public shares with revocation
- Rate limits on public pages
- Scrape source allowlist
- Spam detection on shares
- Audit log for item changes
- Reservation expiry to reduce abuse

---

## 12. Monetization hooks
- Free tier: limited watches and one shared list
- Pro tier: more items, faster checks, SMS/WhatsApp alerts
- Gift mode: premium share pages for events
- Affiliate revenue on converted purchases where legal and available
- B2B white-label wishlist widget for stores

---

## 13. Market alternatives

### Strongest initial markets
1. **Electronics and gaming**
   - clear price sensitivity
   - frequent deal hunting
   - easy value proposition

2. **Grocery and household staples**
   - recurring purchase behavior
   - high frequency
   - price comparison is sticky

3. **Fashion and streetwear**
   - social sharing is natural
   - wishlist gifting works
   - trend-sensitive discovery

### Secondary markets
4. **Collectibles / cards / hobby gear**
5. **Baby products**
6. **Travel deals**
7. **Subscriptions and renewals**
8. **Rental/property watchlists**
9. **Marketplace resale monitoring**

### Best fit for launch
Start with **electronics + gaming + South African retail** because the market already has active price-comparison behavior and alert-driven shopping patterns.

---

## 14. Build order

### Phase 0
- manual item save
- shared wishlist pages
- basic alerts

### Phase 1
- price tracking
- reservation flow
- alert history

### Phase 2
- AI extraction and summary
- seller/source normalization
- substitute suggestions

### Phase 3
- mobile app
- social discovery feed
- affiliate / premium monetization

---

## 15. Success metrics
- items saved per user
- list shares per user
- alert open rate
- reserve-to-buy conversion
- price-drop conversion
- retention at 7 / 30 / 90 days

---

## 16. Sources used for market shaping
- South African price comparison and alert behavior from PriceCheck and similar local deal platforms.
- Wishlist and alert patterns from Shopify wishlist app ecosystem.
- South African e-commerce growth and online retail expansion from 2025 industry reporting.
