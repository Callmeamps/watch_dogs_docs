# Watch Dogs — Business Plan

## 1. Executive summary
Watch Dogs is a consumer-first watchlist and deal-alert business with a social sharing layer. The product helps people track things they want, get notified when the timing is right, and share wishlists with others for buying, gifting, or coordinated purchasing.

The core bet is simple: people already track prices and save items. The business wins by making that behavior easier, more social, and more useful.

---

## 2. Problem
People lose money and time because:
- they forget items they wanted
- they miss price drops
- they cannot easily share what they want
- friends and family do not know what to buy
- gift buying is clumsy and duplicated
- deal alerts are scattered across stores and apps

In South Africa, price comparison and deal alerts are already part of shopping behavior, which means there is an existing habit to build on.

---

## 3. Solution
Watch Dogs solves this with:
- personal watchlists
- price-drop and stock alerts
- shareable wishlist pages
- reserve/bought status to stop duplicates
- optional AI summaries and substitute suggestions
- a visual “wishlist board” that feels fun to share

---

## 4. Market research summary
The best early signal is not a giant abstract TAM; it is the fact that price-alert and wishlist behavior already exists in active products.

Observed market signals:
- South African price comparison platforms already promote price alerts and wishlists.
- Local retail and online shopping behavior has grown strongly, with recent reporting placing South Africa’s online retail at around 10% of total retail and still expanding.
- Shopify’s app ecosystem shows that wishlist features such as guest wishlists, price-drop alerts, and shareable favorites are established conversion tools.

That suggests a product like Watch Dogs can be positioned as a consumer utility first, then monetized through premium alerts, affiliate conversion, and store integrations.

---

## 5. Target markets

### Primary market: South African retail shoppers
Best verticals:
- electronics
- gaming
- home appliances
- groceries
- fashion

Why:
- clear price sensitivity
- repeat behavior
- existing comparison habits
- easy to explain the value

### Secondary market: gifting and social shopping
Use cases:
- birthdays
- weddings
- baby showers
- holiday lists
- family coordination

Why:
- sharing is natural
- reserve/bought state reduces duplicate gifts
- the feature set becomes socially viral

### Tertiary market: collectors and hobbyists
Use cases:
- cards
- toys
- limited editions
- hobby tools
- streetwear

Why:
- scarcity and stock changes matter
- users track multiple sellers
- strong emotional attachment increases retention

### Alternative markets
- travel deals
- rental/property alerts
- subscription renewal tracking
- B2B purchasing and procurement watchlists
- resale and marketplace monitoring

---

## 6. Positioning
Watch Dogs should not look like a boring price tracker.

Position it as:
- a personal deal brain
- a social wishlist tool
- a gift coordination layer
- a lightweight shopping memory system

Simple pitch:
“Save what you want. Watch the price. Share the list. Get the thing.”

---

## 7. Revenue model

### Freemium
Free:
- a limited number of watches
- one shared list
- email alerts only

Pro:
- more watches
- faster refreshes
- WhatsApp/SMS alerts
- multiple shared lists
- reserve/expiry controls
- gift-mode pages

### Affiliate revenue
When legal and available:
- route purchases through tracked links
- take a referral share

### Store / merchant tools
- white-label wishlist widget
- deal-alert widget
- abandoned wishlist recovery tools
- analytics dashboard for merchants

### Premium events
- birthday / wedding / baby registry pages
- gift coordination pages
- seasonal lists

---

## 8. Why this can work
The product has three strong retention loops:

1. **Utility loop**
   - the item matters
   - alerts keep it alive in memory
   - user returns when something changes

2. **Social loop**
   - users share lists
   - friends reserve items
   - gifting creates repeat traffic

3. **Deal loop**
   - price drops create urgency
   - urgency triggers conversion
   - conversion creates trust

This is better than a pure watchdog because it combines alerting with a social object.

---

## 9. Competitive landscape
The market already proves demand:
- price comparison platforms
- wishlist apps for ecommerce stores
- alert-based shopping tools
- marketplace watchlist features

The opening is to unify them in one consumer-friendly layer with a better share flow and a more fun visual presentation.

---

## 10. Go-to-market

### Stage 1: niche launch
Start with:
- electronics and gaming
- South African shoppers
- one simple shareable wishlist

Acquisition channels:
- TikTok / short video demos
- Facebook groups
- local deal communities
- referral invites
- creator partnerships

### Stage 2: gifting expansion
Add:
- birthday pages
- family sharing
- “reserve item” flow
- bought confirmations

### Stage 3: merchant expansion
Offer stores:
- embedded wishlists
- alert capture
- abandoned wishlist recovery
- conversion analytics

---

## 11. Product roadmap

### MVP
- add item by URL
- track price
- send alerts
- share wishlist
- reserve item
- bought toggle

### V1
- AI item extraction
- substitute suggestions
- QR share
- price history chart
- multi-channel alerts

### V2
- mobile app
- social discovery feed
- curated lists
- retailer integrations
- merchant dashboard

---

## 12. Operating model
Keep the business lean:
- one small scraping engine
- one notification engine
- one shared database
- one clean frontend
- one admin panel

Avoid overbuilding a general-purpose “AI agent” layer too early. The core value is the watch + share loop.

---

## 13. Risks
- scraping failures
- retailer blocking
- notification spam
- low retention if watchlists feel empty
- weak monetization if only used as a utility

Mitigations:
- multi-source fallback
- rate limits
- clear value on shared pages
- social features
- premium alert tiers

---

## 14. Recommended stack options

### Best default stack
- Next.js
- Supabase
- Playwright
- Redis
- BullMQ
- Resend
- Twilio or WhatsApp API

### Best Python stack
- FastAPI
- PostgreSQL
- Celery
- Redis
- Playwright
- SendGrid / WhatsApp API

### Fastest test stack
- n8n
- Supabase
- Apify
- Make or Zapier
- email + WhatsApp

### Mobile-first stack
- Expo / React Native
- Supabase
- Firebase push
- serverless scrapers and jobs

---

## 15. Metrics to watch
- watchlists created
- items per watchlist
- shares per watchlist
- alert click-through rate
- reserve rate
- bought confirmation rate
- 7-day retention
- 30-day retention
- paid conversion rate

---

## 16. Financial assumptions
Basic assumption set:
- free users drive volume
- pro users pay for urgency and convenience
- affiliate revenue improves with conversion
- merchant tools become the higher-margin long-term play

The consumer product should prove demand first. Merchant tooling should come after sharing and alert behavior is established.

---

## 17. Recommendation
Launch the consumer version first in South Africa with:
- electronics
- gaming
- gifting
- price alerts
- shared wishlist pages

Then expand into:
- grocery price tracking
- fashion
- merchant widgets
- white-label wishlist software

That path gives the strongest mix of demand, shareability, and monetization.
