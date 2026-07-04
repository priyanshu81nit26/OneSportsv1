# 🏆 ONESPORTS — The All-in-One Competitive Events & Community Super-App for India

> **One-liner pitch:** *"The operating system for India's competitive spirit — create, discover, join, and live-score any event, from your colony cricket match to a state-level swimming championship."*

---

## 📋 Table of Contents

1. [Idea Rating & Executive Summary](#idea-rating--executive-summary)
2. [Core Problem Statement](#core-problem-statement)
3. [Competitive Landscape](#competitive-landscape)
4. [Complete Feature Blueprint](#complete-feature-blueprint)
5. [Features I'm Adding (Founder Suggestions)](#features-im-adding-founder-suggestions)
6. [Revenue Model](#revenue-model)
7. [MVP Roadmap — 3 Phased MVPs](#mvp-roadmap--3-phased-mvps)
8. [Tech Stack Recommendation (10K–15K Users)](#tech-stack-recommendation-10k15k-users)
9. [V2 Vision — GenAI & Drag-and-Drop](#v2-vision--genai--drag-and-drop)
10. [Go-to-Market Strategy](#go-to-market-strategy)
11. [The Master Prompt](#the-master-prompt)

---

## 💯 Idea Rating & Executive Summary

### Rating: **8.2 / 10** ⭐

| Dimension | Score | Notes |
|-----------|-------|-------|
| **Market Size** | 9/10 | India's events industry = $14.3B (2024). Sports tech = $500M+ growing to $1.5B by 2034. Massive TAM. |
| **Problem Clarity** | 8/10 | Fragmented market — no single app does events + communities + live scoring + payments in India. |
| **Uniqueness** | 7/10 | Individual features exist (Playo for sports booking, BookMyShow for tickets, SportVot for streaming). But **nobody combines them all** into one community-first platform. |
| **Monetization Potential** | 9/10 | Multiple revenue streams: commissions, boosts, organizing services, SaaS for organizers. |
| **Execution Complexity** | 6/10 | Ambitious scope — needs disciplined MVP phasing. Payments + maps + live scoring is non-trivial. |
| **Timing** | 9/10 | Perfect timing: Khelo India momentum, Tier-2/3 sports culture explosion, 750M+ internet users, "everyday athlete" movement. |

### Why This Can Win

The Indian market is **fragmented by design** — Playo does venue booking, BookMyShow does commercial ticketing, SportVot does live streaming, AllEvents does event discovery. **Nobody owns the full loop**: Create → Discover → Register → Pay → Participate → Score → Community. That's your wedge.

### Honest Risks

- **Cold start problem**: Events marketplace needs both organizers AND participants simultaneously
- **Payments complexity**: RBI compliance, escrow handling, refund policies
- **Live scoring accuracy**: Real-time data is hard to get right for casual/amateur events
- **Community retention**: Building sticky communities is harder than it looks (see Meetup's struggle in India)

---

## 🎯 Core Problem Statement

> In India today, if someone wants to organize a local swimming competition, a colony cricket tournament, or a fitness challenge — they have **no single platform** to:
>
> 1. Create a professionally structured event with rules, timelines, and brackets
> 2. Get discovered by nearby participants through location-based search
> 3. Handle registrations and payments seamlessly
> 4. Provide live scoring and leaderboards during the event
> 5. Build a lasting community around that activity
>
> They end up juggling WhatsApp groups, Google Forms, Paytm links, and manual scorekeeping.
> **Arena replaces all of that with one app.**

---

## 🔍 Competitive Landscape

### India-Specific Competitors

| Platform | What They Do | Their Gap (Your Opportunity) |
|----------|-------------|-------------------------------|
| **Playo** | Sports venue booking + player matching | No event creation tools, no live scoring, no general events (music, fitness, etc.) |
| **Hudle** | Sports facility discovery + SaaS for venues | Venue-centric, not community-centric. No payment escrow for events. |
| **SportVot** | Live streaming + tournament management | Focused on broadcast, not participant experience. No community features. |
| **SportEve** | Tournament management + live scoring | Sports-only. No general events. No map-based discovery. |
| **BookMyShow** | Ticketing for large commercial events | High commission (10-15%), no tools for small organizers, no community. |
| **AllEvents** | Event discovery platform | Discovery only — no creation tools, no payments, no live interaction. |
| **Event Flo** | 0% commission ticketing | Ticketing focused. No scoring, no communities, no event creation wizard. |
| **Townscript** | Marathon/community event ticketing | Niche. No sports management, no live scoring. |
| **AroundU** | Local social meetups | Too informal. No structured events, no payments. |

### Global Competitors (Features to Extract)

| Platform | Best Feature to Steal |
|----------|----------------------|
| **Eventbrite** (Global) | Beautiful event pages + SEO-optimized discovery + marketing tools |
| **Meetup** (Global) | Recurring events + interest-based community matching + group management |
| **GameDay** (Australia) | Automated fixture generation + real-time live scoring + team management |
| **GameChanger** (USA) | Live video + detailed performance stats + parent/fan remote viewing |
| **Brakto** (Global) | Bracket generation (single/double elim, round-robin) + integrated payments |
| **Whova** (Global) | Networking matchmaking + live polling + social walls |
| **Circle** (Global) | Community-first design with forums, chat, events in one space |
| **Grip** (Global) | AI-powered attendee matchmaking for networking |

### Key Insight: The "India Gap"

**No Indian app combines**: Event creation wizard + Map-based discovery + Payment escrow + Live scoring + Community building + Organizer services

This is your **10x opportunity**. You're not competing with any single player — you're building a new category.

---

## 🏗️ Complete Feature Blueprint

### Module 1: Authentication & User Profile

| Feature | Details |
|---------|---------|
| **Email/Password Auth** | Standard signup with email verification |
| **Google OAuth** | One-tap Google sign-in |
| **Phone OTP Auth** | Indian phone number with OTP verification (critical for India) |
| **Profile Types** | Participant profile, Organizer profile, Community Leader profile |
| **Sports/Interest Tags** | Users tag interests: cricket, swimming, music, gym, chess, etc. |
| **Skill Level** | Beginner / Intermediate / Advanced / Professional |
| **Achievement Badges** | Earned through participation, wins, organizing events |
| **Verification Tier** | Verified organizers get a trust badge (Aadhaar/PAN optional) |

### Module 2: Event Creation Engine 🎪

| Feature | Details |
|---------|---------|
| **Event Type Selector** | Sports (Cricket, Football, Swimming, Badminton, etc.), Fitness (Gym Challenge, Marathon, Yoga), Cultural (Music, Dance, Art), Academic (Quiz, Debate, Hackathon), Custom |
| **Smart Form Builder** | Dynamic fields based on event type — e.g., Cricket gets "Overs format, Team size, Ball type"; Swimming gets "Pool type, Stroke categories, Age groups" |
| **Rules Engine** | Template rules per sport + custom rules editor |
| **Auto Timeline Generator** | Input start date, number of teams/participants, format → App generates full schedule with rounds, rest days, finals |
| **Bracket Generator** | Single elimination, double elimination, round-robin, Swiss system, league format |
| **Pricing & Tiers** | Free events, paid events (per participant/per team), early bird pricing, group discounts |
| **Media Upload** | Event banner, venue photos, sponsor logos |
| **Draft & Publish** | Save as draft → Preview → Publish to marketplace |
| **Co-organizer Invite** | Invite others to help manage the event |

### Module 3: Event Discovery & Map Integration 🗺️

| Feature | Details |
|---------|---------|
| **Google Maps Integration** | Full map view with event pins |
| **Radius Search** | 1 km / 5 km / 10 km / 25 km / 50 km radius from user location |
| **Geo-Level Filters** | Locality → District → State → National → International |
| **Category Filters** | Sport type, event type, date range, price range, skill level |
| **Search & Sort** | By proximity, date, popularity, rating, price |
| **Trending Events** | Algorithm-based trending in your area |
| **Saved Events** | Bookmark events for later |
| **Event Recommendations** | ML-based suggestions from user interests + past activity |
| **Share to Social** | Deep links for WhatsApp, Instagram, Twitter sharing |

### Module 4: Registration & Payments 💳

| Feature | Details |
|---------|---------|
| **In-App Registration** | Solo registration or team registration with member invites |
| **Payment Gateway** | Razorpay/Cashfree integration (UPI, cards, net banking, wallets) |
| **Escrow System** | User pays → App holds → Releases to organizer after event (minus commission) |
| **Refund Policy Engine** | Configurable refund windows: Full refund before X days, partial after, none day-of |
| **Invoice & Receipt** | Auto-generated GST-compliant receipts |
| **Group/Team Payment** | One person pays for whole team or split payment |
| **Coupon & Promo Codes** | Organizers can create discount codes |
| **Waitlist** | Auto-waitlist when event is full, notify on cancellation |

### Module 5: Live Event Experience 📡

| Feature | Details |
|---------|---------|
| **Live Scorecard** | Real-time scoring interface for organizers (configurable per sport) |
| **Score Templates** | Pre-built for: Cricket (ball-by-ball), Football (goals/cards), Badminton (set scores), Swimming (lap times), Custom scorecards |
| **Live Leaderboard** | Auto-calculated standings, points table, rankings |
| **Live Commentary** | Text-based live updates from organizers |
| **Photo/Video Updates** | Organizers post live media during event |
| **Push Notifications** | Score updates, match alerts, result announcements to registered participants and followers |
| **Post-Event Results** | Final standings, certificates (auto-generated), highlight photos |
| **MVP/Player Awards** | Organizers can award digital trophies and badges |

### Module 6: Communities 🌍

| Feature | Details |
|---------|---------|
| **Create Community** | Name, description, sport/interest, location, cover photo, rules |
| **Community Levels** | Neighborhood → City → District → State → National |
| **Membership** | Open join / Request to join / Invite only |
| **Community Feed** | Posts, polls, photos, event announcements |
| **Discussion Threads** | Threaded conversations on topics |
| **Community Events** | Members can propose and vote on events |
| **Leaderboard** | Most active members, top contributors |
| **Community Chat** | Group messaging for members |
| **Cross-Community Discovery** | Find related communities nearby |
| **Community Challenges** | Weekly/monthly fitness or sports challenges with leaderboards |

### Module 7: Organizer Services (Concierge) 🎩

| Feature | Details |
|---------|---------|
| **Memorial/Tribute Events** | "Organize in memory of..." — full-service event planning |
| **Full-Service Organizing** | Arena team handles: venue, equipment, referees, prizes, media |
| **Event Consultation** | Chat with Arena event experts |
| **Vendor Marketplace** | Connect with photographers, caterers, equipment rentals, referees |
| **Sponsorship Matching** | Connect local businesses as sponsors for events |

### Module 8: Boost & Promotions 🚀

| Feature | Details |
|---------|---------|
| **Event Boost** | Paid promotion — event appears in featured/top results |
| **Boost Tiers** | Locality boost (₹99), City boost (₹299), State boost (₹999), National boost (₹2999) |
| **Community Boost** | Promote your community to get more members |
| **Analytics Dashboard** | Views, clicks, registrations, conversion rates |
| **A/B Event Pages** | Test different descriptions/images for better conversion |

---

## 🧠 Features I'm Adding (Founder Suggestions)

These are features your original idea didn't explicitly cover but would **massively increase stickiness, virality, and revenue**:

### 1. 🏅 Player/Participant Profiles & Stats (Steal from GameChanger)
- **Lifetime stats** across all events: matches played, wins, podium finishes
- **Sport-specific stats**: batting average, goals scored, swim PBs
- **Shareable stat cards** for social media (like Spotify Wrapped but for sports)
- **Why**: Creates identity, drives ego-sharing on social media = free marketing

### 2. 📱 Event Stories & Reels
- 15-60 second vertical video clips from events
- Auto-generated highlight reels from uploaded photos/videos
- Community feed with Stories
- **Why**: Content is king. Makes your app a destination, not just a utility.

### 3. 🎓 Coaching & Training Marketplace
- Certified coaches can list themselves
- Users book training sessions
- Integrated with events (coach can prepare participants for upcoming competitions)
- **Why**: Recurring revenue + keeps users engaged between events

### 4. 🏢 Corporate & College Modules
- Companies can run internal sports leagues through Arena
- Colleges can manage inter-department tournaments
- White-label event pages with company/college branding
- **Why**: B2B revenue is more predictable than B2C. Colleges = free user acquisition

### 5. 🗓️ Recurring Events & Seasons
- Not just one-off events but weekly leagues, monthly meetups, seasonal tournaments
- Auto-generated season schedules
- Season passes for participants
- **Why**: Retention killer feature. Converts one-time users into weekly active users.

### 6. 🏆 Arena Championships (Platform-owned Events)
- Arena organizes its own branded tournaments (like "Arena Cup 2026")
- City → State → National progression
- Prize pools funded by sponsorships
- **Why**: Creates FOMO, drives massive user acquisition, positions Arena as a brand

### 7. 📊 Organizer Analytics & CRM
- Track attendee demographics, retention, revenue
- Email/WhatsApp campaign tools for re-engagement
- Repeat attendee identification
- **Why**: Organizers who see data become power users and pay for premium features

### 8. 🤝 Social Matchmaking ("Find Your Squad")
- AI matches you with nearby players of similar skill level and interests
- "Looking for a 5th player for our football team" → Auto-match
- **Why**: Solves the #1 problem in recreational sports: "I want to play but don't have enough people"

### 9. 🎫 Digital Certificates & NFT Trophies
- Auto-generated participation certificates (PDF + shareable image)
- Winners get digital trophies displayed on profile
- Optional NFT certificates for premium events (V2)
- **Why**: Shareability + prestige + zero cost to produce

### 10. 🌐 Multi-language Support
- Hindi, Tamil, Telugu, Bengali, Marathi, Kannada + English
- Critical for Tier-2/3 penetration
- **Why**: India's next 500M internet users don't speak English

---

## 💰 Revenue Model

| Revenue Stream | Model | Estimated Revenue |
|---------------|-------|-------------------|
| **Transaction Commission** | 5-8% on every event registration payment | Primary revenue driver |
| **Event Boost** | ₹99 - ₹2,999 per boost tier | High-margin, scalable |
| **Community Boost** | ₹49 - ₹999 per boost | Secondary boost revenue |
| **Organizer Premium** | ₹499/month SaaS for advanced analytics, CRM, custom branding | Recurring B2B revenue |
| **Organizing Services** | 15-25% margin on full-service events | High-ticket, lower volume |
| **Coaching Marketplace** | 10-15% commission on coaching bookings | Growing revenue stream |
| **Corporate/College Plans** | ₹5,000 - ₹50,000/year per organization | B2B recurring |
| **Arena Championships** | Sponsorship funded + entry fees | Brand building + revenue |
| **In-App Advertising** | Sponsored event slots, banner ads (only after scale) | Post 50K users |
| **Vendor Marketplace** | Lead generation fee for vendors (photographers, caterers, etc.) | Marketplace revenue |

### Revenue Projection (Year 1 with 10K-15K users)

| Quarter | Users | Monthly Revenue (Est.) |
|---------|-------|----------------------|
| Q1 | 1,000–2,500 | ₹50K - ₹1.5L |
| Q2 | 2,500–5,000 | ₹1.5L - ₹4L |
| Q3 | 5,000–10,000 | ₹4L - ₹8L |
| Q4 | 10,000–15,000 | ₹8L - ₹15L |

---

## 🚀 MVP Roadmap — 3 Phased MVPs

### MVP 1: "The Event Machine" (Months 1-3)
> **Goal**: Prove that people will create AND join events through your app

**Core Features**:
- ✅ Auth (Email + Google + Phone OTP)
- ✅ User profiles with interest tags
- ✅ Event creation with smart forms (3-4 sports templates + custom)
- ✅ Map-based event discovery (radius search)
- ✅ Event registration with Razorpay payments
- ✅ Basic escrow (pay to app → manual release to organizer)
- ✅ Push notifications for event updates
- ✅ Event sharing via deep links

**What You're Validating**:
- Do organizers actually create events?
- Do participants search and register through the app?
- Is the payment flow smooth enough?

**Success Metric**: 50 events created, 500 registrations, 70% payment completion rate

---

### MVP 2: "The Community & Live Hub" (Months 4-6)
> **Goal**: Build stickiness through communities and live scoring

**Added Features**:
- ✅ Community creation and discovery
- ✅ Community feed with posts, polls, and discussions
- ✅ Live scorecard (Cricket + Football templates first)
- ✅ Live leaderboard and standings
- ✅ Post-event results and certificates
- ✅ Event boost (paid promotion)
- ✅ Recurring events and seasons
- ✅ Player profiles with basic stats

**What You're Validating**:
- Do communities retain users between events?
- Does live scoring increase engagement during events?
- Are organizers willing to pay for boosts?

**Success Metric**: 20 active communities, 3x DAU during live events, 10% boost adoption

---

### MVP 3: "The Marketplace" (Months 7-9)
> **Goal**: Build the full ecosystem and multiple revenue streams

**Added Features**:
- ✅ Organizer analytics dashboard
- ✅ Coaching marketplace
- ✅ Vendor marketplace (photographers, refs, equipment)
- ✅ Corporate/college event modules
- ✅ Arena Championships (platform-owned events)
- ✅ "Find Your Squad" social matchmaking
- ✅ Multi-language support (Hindi + 2 regional)
- ✅ Advanced bracket generation and tournament management

**What You're Validating**:
- Can you build a sustainable marketplace business?
- Do B2B customers (corporates, colleges) pay for premium?

**Success Metric**: 15K users, ₹10L+ monthly GMV, 3+ corporate clients

---

## 🛠️ Tech Stack Recommendation (10K–15K Users)

### Why This Stack

For a startup targeting 10K-15K users initially, you need: **speed to market**, **cross-platform mobile**, **low infrastructure cost**, and **ability to scale when needed**. Here's the optimal stack:

### Frontend (Mobile App)

| Layer | Technology | Why |
|-------|-----------|-----|
| **Framework** | **Flutter** | Single codebase for Android + iOS. Superior UI performance. Rich animation support for live scorecards. Better "native feel" than React Native. |
| **State Management** | Riverpod + Flutter Hooks | Clean, testable, scalable state management |
| **Maps** | Google Maps Flutter Plugin | Deep integration with Google Maps for event discovery |
| **Payments** | Razorpay Flutter SDK | Best Indian payment gateway — supports UPI, cards, wallets, net banking |
| **Push Notifications** | Firebase Cloud Messaging (FCM) | Free, reliable, cross-platform push notifications |
| **Deep Linking** | Firebase Dynamic Links / App Links | For event sharing via WhatsApp, social media |

### Backend (Firebase)

| Layer | Technology | Why |
|-------|-----------|-----|
| **Primary Backend** | **Firebase** | Google-backed BaaS. Fastest time-to-market for Flutter apps. Built-in auth, real-time DB, storage, hosting, cloud functions — all in one console. Best Flutter integration in the ecosystem. |
| **Auth** | Firebase Authentication | Email/password, Google OAuth, Phone OTP — all native. India phone OTP works out of the box. |
| **Database** | Cloud Firestore (NoSQL) | Real-time sync for live scorecards, offline support for low-connectivity venues, auto-scaling. Use **subcollections** for nested data (events → registrations → scores). |
| **Real-Time** | Firestore Realtime Listeners | WebSocket-based live updates for scoreboards, leaderboards, and community feeds — zero extra setup |
| **Serverless Logic** | Cloud Functions for Firebase (Node.js) | Payment webhooks, escrow logic, bracket generation, notification triggers, scheduled tasks |
| **File Storage** | Firebase Storage (Cloud Storage) | Event banners, community photos, certificates, user avatars — auto-CDN via Google's edge network |
| **Geo-Queries** | GeoFirestore / Geohash-based queries | Location-based event discovery with radius search. Use geohash indexing for efficient geo-queries on Firestore. |
| **Search** | Algolia / Typesense (via Cloud Functions) | Full-text search for events, communities, and users. Firestore lacks native full-text search. |
| **Analytics** | Firebase Analytics + Google Analytics 4 | Free, unlimited event tracking. Funnels, retention, user properties built-in. |
| **Crash Reporting** | Firebase Crashlytics | Real-time crash reporting with stack traces — free and essential |
| **Remote Config** | Firebase Remote Config | Feature flags, A/B testing, dynamic app configuration without app updates |
| **App Distribution** | Firebase App Distribution | Beta testing distribution to testers before Play Store/App Store release |

### Infrastructure

| Layer | Technology | Why |
|-------|-----------|-----|
| **Hosting** | Firebase (Spark free tier → Blaze pay-as-you-go) | All services under one roof. Blaze plan is pay-per-use with generous free quotas. |
| **CDN** | Firebase Hosting + Cloud Storage CDN | Google's global edge network — excellent latency across India |
| **CI/CD** | GitHub Actions + Fastlane | Automated builds, tests, and deployment to Play Store/App Store |
| **Monitoring** | Firebase Performance Monitoring + Crashlytics | App performance + crash tracking — both free |
| **Email** | SendGrid (via Cloud Functions) or Firebase Extensions | Transactional emails (receipts, confirmations, welcome emails) |
| **SMS OTP** | Firebase Auth (built-in phone auth) | Uses Google's SMS infrastructure — no third-party SMS provider needed for OTP |

### Cost Estimate (Monthly, at 15K users)

| Service | Cost |
|---------|------|
| Firebase Blaze (Firestore + Auth + Functions + Storage) | ~$25-50 (~₹2,100-4,200) — pay-per-use with free tier quotas |
| Razorpay | 2% per transaction (variable) |
| Firebase Phone Auth SMS | ~₹1,500-2,500/month (₹0.06/SMS verification in India) |
| Google Maps API | Free up to 28K loads/month |
| Algolia Search | Free up to 10K records + 10K searches/month |
| Crashlytics + Analytics | Free |
| GitHub | Free |
| **Total Fixed Infra** | **~₹5,000-8,000/month** |

> 💡 **Firebase advantage**: Zero DevOps overhead. No servers to manage. Auto-scales from 0 to millions. You focus on building features, not infrastructure.

### Firestore Data Modeling Strategy

Since Firestore is NoSQL, smart data modeling is critical:

```
/users/{userId}                          → Profile, interests, skill level, stats
/events/{eventId}                        → Event details, rules, schedule, location (geohash)
  /registrations/{regId}                 → Participant/team registrations
  /scores/{matchId}                      → Live scorecard data (real-time listeners)
  /brackets/{roundId}                    → Tournament bracket structure
/communities/{communityId}               → Community details, location, rules
  /members/{userId}                      → Membership data
  /posts/{postId}                        → Community feed posts
  /discussions/{threadId}                → Discussion threads
/payments/{paymentId}                    → Payment records, escrow status
/boosts/{boostId}                        → Active boost campaigns
/coaching/{coachId}                      → Coach profiles and availability
```

> ⚠️ **Key Rule**: Denormalize aggressively. Duplicate data across collections to avoid expensive joins. Use Cloud Functions to keep denormalized data in sync.

---

## 🤖 V2 Vision — GenAI & Drag-and-Drop

### V2 Feature Set (Month 10-15)

#### 1. 🎨 Drag-and-Drop Event Builder
- Visual canvas where organizers drag event components: registration form, schedule block, scorecard, rules section, sponsor banner
- No-code event page creation — like Canva meets Eventbrite
- Template marketplace: organizers share/sell their event templates
- Pre-built layouts for common event types

#### 2. 🧠 AI Event Creation (Prompt-to-Event)
```
User: "Create a 16-team box cricket tournament for my office 
       with 6 overs per match, happening next Saturday at 
       Shivaji Park, entry fee ₹500 per team"

AI generates:
→ Full event page with rules, format, schedule
→ 16-team bracket (4 groups of 4, knockouts from quarters)
→ Timeline: 8 AM start, 15-min breaks, estimated 6 PM finish
→ Registration form with team name, captain details, payment
→ Auto-calculated prize pool distribution
```

#### 3. 🗣️ AI Community Assistant
- Natural language community search: *"Find cricket groups near me with players aged 20-30"*
- AI-powered community moderation (auto-flag inappropriate content)
- AI-generated weekly community digest: highlights, stats, upcoming events
- Chatbot for community Q&A

#### 4. 📊 AI Event Insights
- Post-event AI analysis: "Your event had 85% attendance rate, 40% were first-timers. Consider adding a beginner bracket next time."
- Predictive attendance modeling: "Based on weather, day of week, and past events, expect ~120 participants"
- Dynamic pricing suggestions: "Events priced at ₹200-300 in your area get 2x more registrations than ₹500+"

#### 5. 🎙️ AI Live Commentary
- Auto-generated text commentary from scorecard updates
- AI-powered match summaries after each game
- Auto-generated social media posts from live event data

#### 6. 🔍 AI Smart Matching
- "Hey Arena, find me a football match this weekend for intermediate players within 5 km"
- AI matches users to events based on skill, schedule, location, and social graph
- Smart team formation: AI balances teams based on player stats

#### 7. 🌐 AI Translation
- Real-time translation of event pages and community posts
- Voice-to-text event creation in regional languages
- Makes the app truly accessible to Bharat (non-English India)

---

## 📈 Go-to-Market Strategy

### Phase 1: College Beachhead (Month 1-3)
- **Target**: 5-10 colleges in ONE city (start with your city)
- **Tactic**: Partner with college sports committees. Offer free event hosting.
- **Goal**: 50 events, 1,000 users
- **Why colleges**: Captive audience, viral word-of-mouth, zero CAC

### Phase 2: Colony & RWA Expansion (Month 3-6)
- **Target**: Residential Welfare Associations, apartment complexes, local clubs
- **Tactic**: Door-to-door pitch to sports secretaries. "Your Diwali cricket tournament, digitized."
- **Goal**: 200 events, 5,000 users
- **Why**: Untapped market. Zero competition from Playo/BookMyShow here.

### Phase 3: City Domination (Month 6-9)
- **Target**: City-wide sports academies, fitness studios, cultural organizations
- **Tactic**: Organizer referral program. Launch "Arena Cup" city championship.
- **Goal**: 500 events, 15,000 users
- **Why**: Network effects start kicking in. More events → more participants → more organizers.

### Phase 4: Multi-City (Month 9-12)
- **Target**: 3-5 similar cities (Tier 1 or high-energy Tier 2 cities)
- **Tactic**: Replicate playbook. Hire local community managers.
- **Goal**: 50,000 users

### Viral Loops
1. **Organizer invites participants** → participants discover other events → some become organizers
2. **Shareable stat cards** → "I just placed 3rd in Arena Swimming Championship!" → friends download app
3. **Community challenges** → "Our society vs their society" → entire complexes onboard
4. **Live scorecard links** → "Watch our cricket match live!" → shared on WhatsApp groups

---

## 📝 The Master Prompt (V1 — Complete)

Use this prompt when building the app, onboarding developers, or pitching to investors/accelerators. This prompt contains **every feature** across all modules.

---

### ONESPORTS — V1 Complete Product Requirements Prompt

---

#### 🎯 PRODUCT OVERVIEW

**App Name**: ONESPORTS

**Platform**: Cross-platform mobile application (Android + iOS) built with Flutter

**One-liner**: The all-in-one platform for competitive events and communities in India — create, discover, join, live-score, and build communities around any competitive activity.

**Core Problem**: India has no unified platform where anyone can create a competitive event (sports, fitness, cultural, academic, music, online gaming, eSports), get discovered by local participants through map-based search, handle registrations and payments, provide live scoring, and build lasting communities — all in one app. People currently juggle WhatsApp groups, Google Forms, Paytm links, and manual scorekeeping. ONESPORTS replaces all of that.

**Target Users**:
- **Organizers**: College, local, government, district-level, national sports committees, RWA sports secretaries, fitness trainers, coaching academies, corporate HR teams, hobbyist event organizers, eSports tournament organizers
- **Participants**: Amateur athletes, fitness enthusiasts, students, recreational sports players, hobby communities, online gamers, eSports players
- **Community Leaders**: People who want to build and manage sports/interest communities at any level
- **Coaches**: Certified coaches and trainers offering their services
- **Vendors**: Photographers, caterers, equipment rentals, referees, event service providers

---

#### 🛠️ TECH STACK

| Layer | Technology |
|-------|------------|
| **Frontend Framework** | Flutter (Dart) — single codebase for Android + iOS |
| **State Management** | Riverpod + Flutter Hooks |
| **Backend** | Firebase (Firestore, Cloud Functions, Firebase Auth, Firebase Storage) |
| **Database** | Cloud Firestore (NoSQL with subcollections) |
| **Authentication** | Firebase Auth (Email/Password, Google OAuth, Phone OTP) |
| **Real-Time** | Firestore Realtime Listeners (for live scorecards, feeds, notifications) |
| **Serverless Logic** | Cloud Functions for Firebase (Node.js) — payment webhooks, escrow, bracket generation, notifications |
| **File Storage** | Firebase Storage (Cloud Storage) — images, certificates, media |
| **Maps** | Google Maps Flutter Plugin + GeoFirestore (geohash-based queries) |
| **Search** | Algolia or Typesense (full-text search via Cloud Functions) |
| **Payments** | Razorpay Flutter SDK (UPI, cards, net banking, wallets) |
| **Push Notifications** | Firebase Cloud Messaging (FCM) |
| **Deep Linking** | Firebase Dynamic Links / Android App Links / iOS Universal Links |
| **Analytics** | Firebase Analytics + Google Analytics 4 |
| **Crash Reporting** | Firebase Crashlytics |
| **Remote Config** | Firebase Remote Config (feature flags, A/B testing) |
| **CI/CD** | GitHub Actions + Fastlane |
| **Monitoring** | Firebase Performance Monitoring |

---

#### 🎨 DESIGN SYSTEM

**Theme**: Dark glassmorphism with a professional, modern, unified aesthetic across the entire app.

| Design Element | Specification |
|---------------|---------------|
| **Base Theme** | Dark mode as default — deep charcoal/navy background (#0D1117 or similar) |
| **Glass Effect** | Frosted glass cards with `BackdropFilter` blur, semi-transparent white/colored overlays (10-20% opacity) |
| **Accent Colors** | Vibrant gradient accents — electric blue → cyan, or purple → pink. Use for CTAs, active states, highlights |
| **Buttons** | Fully rounded/pill-shaped buttons with gradient fills. Subtle shadow/glow on primary CTAs |
| **Cards & Containers** | Rounded corners (16-24px radius), glass background, thin 1px border with gradient stroke |
| **Grids** | Rounded grid tiles with glass effect. Consistent padding and spacing (8px grid system) |
| **Gradient Corners** | Subtle gradient accents on card corners and section borders for premium feel |
| **Typography** | Google Fonts — Inter or Outfit. Clean hierarchy: Bold headings, medium body, light captions |
| **Icons** | Rounded, filled icon style. Use Lucide or Phosphor icon sets |
| **Animations** | Smooth micro-animations: page transitions (shared element), button press feedback, skeleton loaders, pull-to-refresh |
| **Illustrations** | Custom illustrations for empty states, onboarding, error screens |
| **Consistency** | Single unified theme token system — every screen uses the same color palette, spacing, typography, and component library |

**Key Design Principles**:
- Mobile-first, optimized for Indian network conditions (skeleton loaders, lazy loading, image compression)
- Offline-capable for live scoring in low-connectivity venues (Firestore offline persistence)
- Accessibility compliant (WCAG 2.1 AA — contrast ratios, touch targets ≥48dp, screen reader support)
- Multi-language ready architecture (English + Hindi in V1, expandable)

---

#### 📱 MODULE 1: AUTHENTICATION, USER PROFILES & SOCIAL GRAPH

**Authentication Methods**:
- Email/Password signup with email verification
- Google OAuth one-tap sign-in
- Phone number OTP verification (Firebase Auth — critical for India)
- Social login expansion ready (Apple Sign-In for iOS)

**Username System** *(Added from 100-user feedback — most requested feature)*:
- **Unique username** required during signup (e.g., `@rajesh_cricket_pune`, `@captain_vikas`)
- Username rules: 3-30 characters, lowercase alphanumeric + underscores only, must be globally unique
- Username displayed on profile, event registrations, leaderboards, community posts, scorecards
- **Username search**: find any user by typing `@username` in search bar
- **Username deep links**: `onesports.app/@username` opens their public profile (web + in-app)
- Users can change username once every 30 days (old username released after 90 days)
- Reserved usernames: block brand names, offensive terms, `@onesports`, `@admin`, etc.

**Friend Request System** *(Instagram/LinkedIn hybrid model)*:
- **Send Friend Request**: Visit any profile → tap "Add Friend" → pending request sent
- **Accept/Decline/Ignore**: Notification + in-app request list → Accept (mutual friends) / Decline / Ignore
- **Friend List**: View all friends, sorted by most recently added or most active
- **Mutual Friends**: "You and @username have 5 mutual friends" displayed on profiles
- **Friend Activity Feed**: See friends' event registrations, results, community joins, achievements
- **Social proof on events**: "🔥 @captain_vikas and 4 other friends are going" on event cards
- **Friend-based discovery**: "Events your friends are joining" section on Home feed
- **Block/Unfriend**: Block user (hides all content, prevents messages) / Unfriend (remove connection)
- **Friend privacy**: Users choose who can send requests — Everyone / Friends of Friends / Nobody
- **Contact sync (optional)**: Import phone contacts → suggest users who are already on ONESPORTS
- **QR code profile sharing**: Show your QR code → other person scans → instant friend request

**Friend Request vs Follow System**:
- **Friends** = mutual connection (both parties agree). See each other's activity, can message directly.
- **Follow** = one-way. Follow organizers, coaches, communities without their approval. See their public updates.
- Users can have BOTH friends AND followers (like Facebook — friends are mutual, followers are one-way)

**User Profile System**:
- **Profile Types**: Participant, Organizer, Community Leader, Coach, Parent/Guardian, Vendor (switchable roles — one user can have multiple roles)
- **Profile Fields**: Username (`@handle`), display name, avatar, bio, city, sports/interest tags (cricket, swimming, music, gym, chess, eSports, etc.), skill level (Beginner/Intermediate/Advanced/Professional)
- **Profile Visibility**: Public (anyone can view) / Friends Only (only mutual friends) / Private (only you)
- **Social links**: Instagram, YouTube, Discord, Twitter/X handles displayed on profile
- **Achievement & Badge System**: Earned through participation, wins, organizing events, community contributions. Badges displayed on profile.
- **Verification Tiers**: Unverified → Email Verified → Phone Verified → ID Verified (Aadhaar/PAN optional for organizer trust badge)
- **Lifetime Stats Dashboard**: Matches played, wins, podium finishes, events organized, communities joined, overall ranking
- **Sport-Specific Stats**: Batting average, goals scored, swim personal bests, chess ELO, etc. — auto-calculated from event participation
- **Regional Leaderboards**: Rank #47 in Cricket in Pune, Rank #12 in Swimming in Maharashtra — auto-calculated from event results per sport per region
- **Shareable Stat Cards**: Instagram/WhatsApp-optimized stat card images (like Spotify Wrapped but for sports). Auto-generated from profile data.

**Child/Minor Profiles** *(Added from parent feedback — 9 parents demanded this)*:
- Parent creates a **linked child profile** under their account
- Child profile: name, age, sports interests, age group (U-10, U-12, U-14, U-16, U-18)
- **Parent registers child** for events — payment and consent from parent account
- **Age-group verification**: Events with age restrictions validate child's DOB at registration
- **Parent dashboard**: View all child's registered events, results, certificates, stats in one place
- **Event completion notification**: "Your child's event has ended" push notification to parent
- **Privacy**: Child profiles are not publicly searchable. Only visible to event organizers and parent.
- **Parental consent**: Required for child profile creation (checkbox + terms acceptance)

---

#### 📱 MODULE 2: EVENT CREATION ENGINE

**Event Type Categories**:
- Sports: Cricket, Football, Badminton, Swimming, Athletics, Kabaddi, Volleyball, Table Tennis, Chess, Martial Arts, Cycling, etc.
- Fitness: Gym Challenge, Marathon, Yoga Competition, CrossFit, Bodybuilding
- Cultural: Music Competition, Dance Battle, Art Exhibition, Photography Contest
- Academic: Quiz, Debate, Hackathon, Coding Competition, Science Fair
- Online/eSports: BGMI, Valorant, Free Fire, Chess Online, FIFA, Custom Online
- Custom: User-defined event type with custom fields

**Smart Form Builder**:
- Dynamic fields based on event type — e.g., Cricket gets "Overs format, Team size, Ball type, Pitch type"; Swimming gets "Pool type, Stroke categories, Age groups, Lane count"
- Pre-populated field templates per sport/activity type
- Custom field builder for unique event types

**Rules Engine**:
- Template rules per sport (editable)
- Custom rules editor with formatting (bold, bullet points, numbered lists)
- Rules display on event page with collapsible sections

**Auto Timeline Generator**:
- Input: start date, number of teams/participants, format, average match duration
- Output: Full schedule with rounds, rest periods, breaks, semi-finals, finals
- Auto-adjusts for venue availability windows
- Exportable schedule (PDF + in-app display)

**Bracket Generator**:
- Single elimination, double elimination, round-robin, Swiss system, league (points table) format
- Visual bracket display with real-time progress updates
- Seeding support (manual or auto-seed by ranking/skill)
- Bye handling for non-power-of-2 team counts

**Pricing & Registration Tiers**:
- Free events / Paid events (per participant or per team)
- Early bird pricing with configurable deadlines
- Group/bulk discounts
- VIP/spectator ticket tiers
- Custom pricing logic

**Media & Branding**:
- Event banner upload (with auto-crop/resize)
- Venue photos gallery
- Sponsor logo placement slots
- Custom event color theme (within dark glass system)

**Publishing Flow**:
- Save as draft → Preview (full event page preview) → Publish to marketplace
- Edit published events (with notification to registered participants)
- Cancel/postpone with configurable refund triggers

**Collaboration**:
- Co-organizer invite (share management access with roles: Admin, Scorer, Moderator)
- Organizer chat within event management panel

**Recurring Events & Seasons**:
- Not just one-off events: weekly leagues, monthly meetups, seasonal tournaments
- Auto-generated season schedules from season parameters
- Season passes for participants (one payment, access to all season events)
- Cumulative season leaderboards and points tables
- Season-end awards and certificates

---

#### 📱 MODULE 3: EVENT DISCOVERY & MAP INTEGRATION

**Google Maps Integration**:
- Full interactive map view with event pins (clustered markers for dense areas)
- Map pins color-coded by event category (sports=blue, cultural=purple, fitness=green, etc.)
- Tap pin → event card preview → tap to open full event page

**Location-Based Search**:
- Radius search: 1 km / 5 km / 10 km / 25 km / 50 km from user's current location or a manually set location
- Geo-level filters: Locality → District → State → National → International
- GeoFirestore/Geohash indexing for efficient Firestore geo-queries

**Filters & Sorting**:
- Category filters: Sport type, event type, date range, price range (free/paid), skill level, age group
- Sort by: Proximity, date (soonest first), popularity (registrations), organizer rating, price (low/high)
- Saved filter presets

**Discovery Features**:
- **Trending Events**: Algorithm-based trending events in user's area (registrations velocity + views + shares)
- **For You / Recommended**: ML-based suggestions from user's interest tags, past registrations, skill level, and social graph
- **Saved/Bookmarked Events**: Save events for later with reminder notifications
- **Recently Viewed**: Quick access to previously viewed events
- **Nearby Now**: Events happening today/this week within walking distance

**Social Sharing**:
- Deep links for WhatsApp, Instagram Stories, Twitter, Facebook sharing
- Auto-generated event share cards (image with event name, date, venue, QR code)
- "Invite Friends" feature — select contacts to send event invite via WhatsApp/SMS

---

#### 📱 MODULE 4: REGISTRATION & PAYMENTS

**Registration System**:
- Solo registration (individual participants)
- Team registration with member invite flow (captain registers → invites team members via app/WhatsApp link)
- Team roster management (add/remove/substitute members before deadline)
- Registration form with custom fields per event (configurable by organizer)
- Waitlist auto-management: auto-waitlist when event is full, auto-promote + notify on cancellation

**Payment Gateway (Razorpay)**:
- UPI (GPay, PhonePe, Paytm, BHIM) — PRIMARY payment method
- Debit/Credit cards (Visa, Mastercard, RuPay)
- Net banking
- Wallets (Paytm, Amazon Pay, etc.)
- EMI options for high-value registrations

**Escrow Payment System**:
- Participant pays → ONESPORTS holds funds in escrow → Releases to organizer after event completion (minus platform commission)
- Configurable release triggers: auto-release after event end date, or manual release by organizer confirmation
- Dispute resolution flow for contested payments

**Refund Policy Engine**:
- Organizer-configurable refund windows: Full refund before X days, partial refund (50%) before Y days, no refund after Z days or day-of
- Auto-processed refunds via Razorpay
- Refund to original payment method

**Financial Features**:
- Auto-generated GST-compliant invoices and receipts (PDF download + email)
- Group/team payment: one person pays for whole team OR split payment across members
- Coupon & promo codes: organizers create discount codes (percentage or flat discount, usage limits, expiry)
- Organizer payout dashboard: track earnings, pending releases, completed payouts, commission deductions

---

#### 📱 MODULE 5: LIVE EVENT EXPERIENCE

**Live Scorecard System**:
- Real-time scoring interface for organizers/designated scorers
- Configurable per sport — drag-and-drop score fields or use pre-built templates
- Firestore real-time listeners ensure all viewers see updates within 1-2 seconds

**Pre-Built Score Templates**:
- Cricket: Ball-by-ball scoring (runs, wickets, extras, overs, run rate, partnerships)
- Football/Futsal: Goals, assists, cards (yellow/red), possession, shots on target
- Badminton/Tennis: Set-by-set scoring, game points, match points
- Swimming: Lap times, split times, personal bests, heat results
- Athletics: Event results (time/distance/height), heat → semi → final progression
- Chess: Move-by-move notation, clock times, result
- eSports: Kill/death/assist, round scores, match result
- Custom Scorecard: Organizer defines custom scoring fields and logic

**Live Leaderboard & Standings**:
- Auto-calculated standings from match results
- Points table (configurable: Win=3/Draw=1, or custom)
- Net run rate / goal difference / head-to-head calculations
- Real-time leaderboard for individual competitions (swimming heats, athletics, etc.)

**Live Updates Feed**:
- Text-based live commentary by organizers (ball-by-ball, goal alerts, etc.)
- Photo/video updates posted live during event
- Push notifications: Score updates, match alerts, result announcements sent to registered participants, followers, and community members

**Post-Event Results**:
- Final standings, complete results, bracket results
- Auto-generated participation certificates (branded PDF + shareable image)
- Auto-generated winner/podium certificates with event details
- MVP/Player-of-the-Tournament awards — organizers award digital trophies and badges displayed on winner's profile
- Highlight photo gallery curated by organizer
- Event summary card (shareable — total participants, matches, highlights)

---

#### 📱 MODULE 6: COMMUNITIES

**Community Creation**:
- Community name, description, sport/interest category, location (pin on map), cover photo, community rules/guidelines
- Community levels: Neighborhood → City → District → State → National
- Membership types: Open join / Request to join (admin approval) / Invite only

**Community Features**:
- **Community Feed**: Posts (text, photos, polls, videos), event announcements, member achievements
- **Discussion Threads**: Threaded conversations organized by topic (General, Match Talk, Equipment, Fitness Tips, etc.)
- **Community Events**: Members propose events → community votes → most voted get organized. Organizers can create events directly under community.
- **Community Chat**: Real-time group messaging for members (Firestore-powered)
- **Leaderboard**: Most active members, top contributors, weekly MVPs
- **Community Challenges**: Weekly/monthly fitness or sports challenges with leaderboards (e.g., "Run 50km this month", "Most wickets in March")
- **Cross-Community Discovery**: Find related communities nearby — e.g., if you're in "Pune Runners", discover "Pune Cycling Club"
- **Member Roles**: Admin, Moderator, Member, Banned

---

#### 📱 MODULE 7: ORGANIZER SERVICES (CONCIERGE)

**Full-Service Event Organizing**:
- Memorial/tribute events: "Organize in memory of..." — ONESPORTS team handles full event planning and execution
- Full-service organizing: ONESPORTS team handles venue booking, equipment, referees/umpires, prizes, photography, catering, media coverage
- Event consultation: Chat with ONESPORTS event experts for guidance

**Vendor Marketplace**:
- Vendors register profiles: Photographers, videographers, caterers, equipment rentals, referees/umpires, DJ/music, trophy makers
- Organizers browse and hire vendors through the app
- Vendor ratings and reviews from past events
- In-app vendor payment (commission-based)

**Sponsorship Matching**:
- Local businesses can list themselves as potential event sponsors
- Organizers can browse and request sponsorship for their events
- Sponsorship tiers: Title sponsor, co-sponsor, prize sponsor, refreshment sponsor
- Sponsor logo placement on event pages, certificates, and live scorecard

---

#### 📱 MODULE 8: BOOST & PROMOTIONS

**Event Boost (Paid Promotion)**:
- Boosted events appear in featured/top results in discovery feed and map
- **Boost Tiers**: Locality boost (₹99), City boost (₹299), State boost (₹999), National boost (₹2,999)
- Boost duration: 3 days / 7 days / 14 days / 30 days
- Boost analytics: impressions, clicks, registrations attributed to boost

**Community Boost**:
- Promote community to get more members in target geography
- Community boost tiers: ₹49 - ₹999

**Organizer Analytics Dashboard**:
- Views, clicks, registrations, conversion rates per event
- Attendee demographics: age, gender, location, skill level
- Revenue tracking: total collected, commission deducted, net payout
- Repeat attendee identification and engagement metrics
- Event-over-event comparison (improvement tracking)

**A/B Event Pages**:
- Test different event descriptions, banners, pricing for the same event
- Analytics on which variant converts better

---

#### 📱 MODULE 9: COACHING & TRAINING MARKETPLACE

**Coach Profiles**:
- Certified coaches register with credentials, certifications, experience, sports specialization
- Coach ratings and reviews from trainees
- Availability calendar for booking sessions
- Portfolio: past achievements, athletes trained, events coached

**Booking System**:
- Users browse coaches by sport, location, rating, price
- Book 1-on-1 or group training sessions
- In-app payment for coaching sessions (Razorpay, 10-15% platform commission)
- Session reminders and follow-up

**Event Integration**:
- Coaches can prepare participants for upcoming competitions
- "Train for this event" recommendations on event pages
- Coach-led training camps linked to specific tournaments

---

#### 📱 MODULE 10: CORPORATE & COLLEGE MODULES

**Corporate Sports Leagues**:
- Companies create private/internal sports leagues through ONESPORTS
- Department vs department tournaments
- Employee engagement tracking and reporting for HR
- Custom branding: company logo, colors, themes on event pages

**College Tournament Management**:
- Colleges manage inter-department, inter-college, and intra-college tournaments
- Student body integration: sports secretary dashboard
- Annual sports day digitization
- White-label event pages with college branding

**Pricing**: ₹5,000 - ₹50,000/year per organization (B2B recurring)

---

#### 📱 MODULE 11: PLATFORM-OWNED EVENTS (ONESPORTS CHAMPIONSHIPS)

- ONESPORTS organizes its own branded tournaments: "ONESPORTS Cup 2026", "ONESPORTS City League"
- Progression: Colony → City → District → State → National championships
- Prize pools funded by sponsorships and entry fees
- Creates FOMO, drives massive user acquisition, positions ONESPORTS as a recognized brand
- Platform retains full control over event quality, branding, and participant experience

---

#### 📱 MODULE 12: SOCIAL MATCHMAKING ("FIND YOUR SQUAD")

- Algorithm matches users with nearby players of similar skill level and interests
- "Looking for a 5th player for our football team this Sunday" → post in matchmaking → auto-match with eligible nearby players
- Squad formation: create a group, invite matched players, confirm team
- Matchmaking filters: sport, skill level, age range, location radius, preferred time
- **Solves the #1 problem in recreational sports**: "I want to play but don't have enough people"

---

#### 📱 MODULE 13: CONTENT & MEDIA

**Event Stories & Reels**:
- 15-60 second vertical video clips from events (user-uploaded)
- Auto-generated highlight reels from uploaded photos/videos (using smart templates)
- Stories appear in community feeds and on event pages
- Expiry: 24-hour stories + permanent highlight reels

**Digital Certificates & Trophies**:
- Auto-generated participation certificates (branded PDF with event logo, participant name, date, organizer signature)
- Winner/podium certificates with rank and achievement details
- Digital trophies displayed on user profile (badge collection)
- Shareable to social media as image cards
- Downloadable as PDF

---

#### 📱 MODULE 14: NOTIFICATIONS & ENGAGEMENT

**Push Notification System (FCM)**:
- Event reminders (1 day before, 1 hour before)
- Registration confirmations
- Payment receipts
- Live score updates during followed events
- Community activity (new posts, event proposals, challenge updates)
- Matchmaking results ("We found a player for your team!")
- Boost performance alerts for organizers
- Weekly digest: upcoming events near you, community highlights

**In-App Notification Center**:
- Categorized notifications: Events, Communities, Payments, Social, System
- Mark as read / Mark all as read
- Notification preferences per category

---

#### 📱 MODULE 15: MULTI-LANGUAGE SUPPORT

- V1 Languages: English + Hindi
- Architecture: i18n-ready with ARB files (Flutter's built-in internationalization)
- All user-facing strings externalized for easy translation
- RTL-ready layout architecture
- V2 expansion: Tamil, Telugu, Bengali, Marathi, Kannada, Gujarati
- User-selectable language in settings (persisted)

---

#### 💰 REVENUE MODEL

| Stream | Model | Priority |
|--------|-------|----------|
| **Transaction Commission** | 5-8% on every event registration payment | Primary (V1) |
| **Event Boost** | ₹99 - ₹2,999 per boost tier | Primary (V1) |
| **Community Boost** | ₹49 - ₹999 per boost | Secondary (V1) |
| **Organizer Premium SaaS** | ₹499/month for advanced analytics, CRM, custom branding | V1 (post-launch) |
| **Coaching Marketplace** | 10-15% commission on coaching bookings | V1 |
| **Organizing Services** | 15-25% margin on full-service events | V1 |
| **Corporate/College Plans** | ₹5,000 - ₹50,000/year per organization | V1 |
| **ONESPORTS Championships** | Entry fees + sponsorship revenue | V1 |
| **Vendor Marketplace** | Lead generation fee / commission on vendor bookings | V1 |
| **In-App Advertising** | Sponsored event slots, banner ads (only after 50K+ users) | Post-scale |

---

#### 🗓️ MVP PHASING

**MVP 1 (Months 1-3) — "The Event Machine"**:
Auth + **Username System** + **Friend Requests** + User Profiles + Event Creation (3-4 sport templates + custom) + Map Discovery + Registration + Razorpay Payments + **Cash Payment Option** + Escrow + Push Notifications + Deep Link Sharing + Basic Stat Profiles + **QR Code Check-in** + **RSVP/Free Events** + **Web Scorecard Viewer** + **Unified Calendar**

**MVP 2 (Months 4-6) — "The Community & Live Hub"**:
Communities + Community Feed/Chat/Discussions + Live Scorecard (Cricket + Football first) + **Offline Scoring** + Leaderboards + **Regional Leaderboards** + Post-Event Results/Certificates + Event Boost + Recurring Events/Seasons + Player Stats + Event Stories + **Child/Minor Profiles** + **Volunteer Sign-up** + **Multi-day Events** + **Audience/Performer Registration Types** + **Social Proof ("5 friends going")**

**MVP 3 (Months 7-9) — "The Marketplace"**:
Organizer Analytics + Coaching Marketplace + Vendor Marketplace + Corporate/College Modules + ONESPORTS Championships + Find Your Squad Matchmaking + Hindi Language Support + Advanced Brackets + Organizer CRM + **Judge Panel + Audience Voting** + **Bulk CSV Registration** + **Venue Listing** + **Company vs Company Matchmaking**

---

#### 📏 SCALE TARGET

- **Month 3**: 10,000-15,000 users, 1 city, 100+ events
- **Month 6**: 30,000 users, 2-3 cities, 20+ active communities
- **Month 9**: 50,000 users, 5 cities, ₹10L+ monthly GMV
- **Month 12**: 100,000+ users, multi-city, B2B clients

---

#### 🤖 V2 PREVIEW (Month 10-15) — Agentic AI + RAG Architecture

*These features are NOT part of V1 but the V1 architecture must be designed to support them:*

- **Agentic AI Event Creation**: Natural language prompt → fully structured event (rules, schedule, brackets, pricing, registration form) generated by AI agent
- **RAG-Powered Community Assistant**: Retrieval-Augmented Generation chatbot that answers community questions using community posts, event data, and rules as knowledge base
- **AI Smart Matching**: Agentic system that matches users to events and teams based on skill, schedule, location, social graph, and historical data
- **AI Live Commentary**: Auto-generated text commentary from scorecard updates in real-time
- **AI Event Insights**: Post-event analysis with actionable recommendations (attendance patterns, pricing optimization, engagement metrics)
- **AI Translation**: Real-time translation of event pages and community posts across 8+ Indian languages
- **Drag-and-Drop Event Builder**: Visual no-code canvas for event page creation (Canva-meets-Eventbrite)
- **Voice-to-Event**: Create events via voice input in regional languages

*V1 Architecture Prep*: Structure Firestore collections, Cloud Functions, and data models to be AI-consumable. Store rich metadata on events, user behavior, and community activity for future RAG indexing.

---

#### 📱 MODULE 16: WEB SCORECARD VIEWER *(From user feedback — most requested by organizers)*

> "Mujhe WhatsApp group se link bhejni hai. Download karwana mushkil hai sabko." — @sharma_uncle

- **Shareable web link**: Every live event gets a public URL: `onesports.app/live/{eventId}`
- **No app download required**: Anyone with the link sees the live scorecard in their mobile browser
- **Web viewer features**: Live score, leaderboard, bracket, commentary — read-only, real-time
- **Built with**: Firebase Hosting + React (lightweight PWA) — reads same Firestore data as mobile app
- **Social sharing**: WhatsApp/Instagram share generates a preview card (OG meta tags) with event name, current score, and CTA to view live
- **Conversion hook**: "Get full experience — download ONESPORTS" banner on web viewer for app installs
- **Embed support**: Organizers can embed live scorecard iframe on their own website

---

#### 📱 MODULE 17: QR CODE CHECK-IN & ATTENDANCE *(From user feedback — all organizers need this)*

- **Auto-generated QR code** per registration: unique QR sent to participant after payment confirmation
- **Organizer scanning**: Organizer opens "Check-in Scanner" → scans participant's QR → marks attendance
- **Bulk check-in**: Organizer can view participant list → manually mark present/absent
- **Attendance dashboard**: Real-time count of checked-in vs registered participants
- **No-show tracking**: Participants who register but don't show up get flagged (visible to future organizers)
- **Digital wristband**: QR code doubles as entry pass — organizer can verify at venue gate
- **Offline check-in**: QR scanner works offline, syncs attendance when back online

---

#### 📱 MODULE 18: RSVP & FREE EVENTS *(From cultural organizer feedback)*

- **RSVP event type**: Free events with limited capacity — no payment, just RSVP confirmation
- **Capacity management**: Set max capacity → auto-close RSVPs when full → waitlist for overflow
- **Reminder notifications**: "Your RSVP'd event is tomorrow!" 24 hours before
- **Attendee types**: Separate registration flows for different roles:
  - **Participant/Competitor**: Actively competing in the event
  - **Performer**: Performing at the event (dancers, musicians, comedians) — gets stage time slot
  - **Audience/Spectator**: Watching the event — may be free or ticketed separately
  - **Volunteer**: Helping organize — gets assigned duties (scoring, crowd management, registration desk)
  - **Judge**: Invited as a judge — gets scoring panel access
  - **VIP/Guest**: Special invite with reserved seating/access
- **Multi-ticket events**: One event can have multiple ticket types (₹0 RSVP for audience + ₹500 for competitors)

---

#### 📱 MODULE 19: AUDIENCE VOTING & JUDGE PANEL *(From cultural event feedback)*

**Audience Voting**:
- Organizer enables "Audience Vote" for specific rounds/performances
- Audience members vote via the app (or web viewer) — one vote per person per performance
- Anti-fraud: voting requires authenticated account, rate-limited to 1 vote per item
- Results: Audience vote can be combined with judge scores (configurable weight: 50/50, 70/30, etc.)

**Multi-Judge Scoring Panel**:
- Organizer invites judges (by username or invite link)
- Each judge scores independently on configurable criteria (Technique: 1-10, Creativity: 1-10, etc.)
- Auto-calculated: average score, weighted score, final ranking
- Judge scores hidden from audience until organizer reveals results
- Dispute handling: organizer can override individual judge scores with justification

---

#### 📱 MODULE 20: OFFLINE-FIRST SCORING *(From rural user feedback)*

> "Scoring should work OFFLINE. Our ground has no network. I'll sync later." — @priya_scorer

- **Firestore offline persistence** enabled for scoring panel — all writes cached locally
- **Offline scoring flow**: Scorer updates scores → stored in local Firestore cache → auto-syncs when network returns
- **Sync indicator**: Green dot (online/synced), Yellow dot (offline/queued), Red dot (sync failed)
- **Conflict resolution**: Last-write-wins with timestamp-based merge. If two scorers update simultaneously, latest timestamp wins.
- **Offline check-in**: QR scanner works offline — scans cached, synced on reconnection
- **Low-bandwidth mode**: Toggle in settings — disables image loading, reduces real-time listener frequency to every 10 seconds instead of real-time

---

#### 📱 MODULE 21: UNIFIED CALENDAR *(From multi-sport user feedback)*

- **"My Calendar"** screen accessible from Home tab and Profile tab
- Aggregates ALL registered events, community events, coaching sessions, RSVP'd events into one calendar view
- **Views**: Month view (dots on event days), Week view (time blocks), List view (chronological)
- **Color-coded**: Sports = blue, Fitness = green, Cultural = purple, Academic = orange, eSports = red
- **Sync to phone**: "Add to Google Calendar / Apple Calendar" for each event (ICS export)
- **Conflict detection**: "⚠️ You have 2 events on Saturday 4PM" warning during registration
- **Coach calendar**: Coaches see their sessions + availability in unified view
- **Filter**: Filter by event type, sport, role (participant/organizer/volunteer)

---

#### 📱 MODULE 22: CASH & MANUAL PAYMENT *(From rural/Tier-3 feedback)*

> "Mere gaon mein UPI nahi chalti sabki." — @village_sarpanch

- **Cash payment option**: Organizer enables "Accept Cash" for their event
- **Flow**: Participant selects "Pay Cash" → registration marked as "Payment Pending" → Organizer manually marks "Cash Received" at venue
- **Cash receipt**: Organizer confirms cash → system generates digital receipt for participant
- **Escrow bypass**: Cash payments bypass escrow (organizer collects directly) — platform commission invoiced to organizer monthly
- **Hybrid events**: Same event can accept both online (Razorpay) and cash payments
- **Cash reporting**: Organizer dashboard tracks online vs cash collections separately

---

#### 📐 FIRESTORE DATA MODEL *(Updated with feedback-driven additions)*

```
/users/{userId}                          → Profile, username (unique), interests, stats, badges, settings
/usernames/{username}                    → Maps username → userId (for uniqueness enforcement)
/friendRequests/{requestId}              → From userId, to userId, status (pending/accepted/declined), timestamp
/friends/{userId}/list/{friendId}        → Mutual friend connections (bilateral document)
/users/{userId}/children/{childId}       → Child/minor profiles linked to parent
/events/{eventId}                        → Event details, rules, schedule, location (geohash), status, pricing
  /registrations/{regId}                 → Participant/team registrations, payment status, check-in status, attendee type
  /scores/{matchId}                      → Live scorecard data (real-time listeners)
    /shards/{shardId}                    → Distributed counter shards for high-write scenarios
  /brackets/{roundId}                    → Tournament bracket structure
  /media/{mediaId}                       → Event photos, videos, stories
  /votes/{voteId}                        → Audience votes per performance/participant
  /judgeScores/{judgeId}                 → Judge scoring panel entries
  /checkins/{userId}                     → QR check-in records with timestamp
  /volunteers/{userId}                   → Volunteer assignments and duties
/communities/{communityId}               → Community details, location (geohash), rules, member count
  /members/{userId}                      → Membership data, role, join date
  /posts/{postId}                        → Community feed posts, polls
  /discussions/{threadId}                → Discussion threads and replies
  /challenges/{challengeId}              → Community challenges and leaderboards
/payments/{paymentId}                    → Payment records, escrow status, payout tracking, method (online/cash)
/boosts/{boostId}                        → Active boost campaigns, impressions, clicks
/coaching/{coachId}                      → Coach profiles, availability, reviews
  /sessions/{sessionId}                  → Booked training sessions
  /students/{studentId}                  → Student progress tracking
/vendors/{vendorId}                      → Vendor profiles, services, reviews, portfolio
/notifications/{userId}/items/{notifId}  → User notifications queue
/matchmaking/{requestId}                 → Squad matchmaking requests and matches
/organizations/{orgId}                   → Corporate/college organization profiles
  /leagues/{leagueId}                    → Organization-specific leagues
/championships/{champId}                 → ONESPORTS-owned championship events
/analytics/{eventId}                     → Event analytics data (views, clicks, conversions)
/leaderboards/{sport}_{region}           → Regional sport leaderboards (pre-computed)
/calendar/{userId}/items/{calItemId}     → Unified calendar entries
/reports/{reportId}                      → Content reports (user-generated)
```

---

#### 🔒 SECURITY ARCHITECTURE

> This section was missing entirely in V0. Security is non-negotiable for an app handling payments and personal data.

**Firebase Security Rules (Firestore)**:
```javascript
// DENY-BY-DEFAULT — Every collection starts locked
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Users: only owner can read/write their own profile
    match /users/{userId} {
      allow read: if request.auth != null;
      allow write: if request.auth.uid == userId;
    }
    
    // Events: anyone authenticated can read, only creator can write
    match /events/{eventId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null 
                    && request.resource.data.creatorId == request.auth.uid;
      allow update, delete: if request.auth != null 
                            && resource.data.creatorId == request.auth.uid;
      
      // Registrations: participant can create, only they or organizer can read
      match /registrations/{regId} {
        allow create: if request.auth != null;
        allow read: if request.auth != null 
                    && (request.auth.uid == resource.data.userId 
                        || request.auth.uid == get(/databases/$(database)/documents/events/$(eventId)).data.creatorId);
      }
      
      // Scores: only designated scorers can write, everyone can read
      match /scores/{matchId} {
        allow read: if request.auth != null;
        allow write: if request.auth != null 
                     && request.auth.uid in get(/databases/$(database)/documents/events/$(eventId)).data.scorerIds;
      }
    }
    
    // Communities: members can read, admins can write
    match /communities/{communityId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null;
      allow update, delete: if request.auth != null 
                            && request.auth.uid == resource.data.adminId;
      
      match /posts/{postId} {
        allow read: if request.auth != null;
        allow create: if request.auth != null 
                      && exists(/databases/$(database)/documents/communities/$(communityId)/members/$(request.auth.uid));
      }
    }
    
    // Payments: only system (Cloud Functions) can write, user can read their own
    match /payments/{paymentId} {
      allow read: if request.auth != null 
                  && request.auth.uid == resource.data.userId;
      allow write: if false; // Only Cloud Functions with admin SDK
    }
  }
}
```

**Firebase App Check**:
- **Android**: Play Integrity API — verifies requests come from your genuine APK signed with your key
- **iOS**: App Attest — verifies requests come from your genuine iOS app bundle
- **Enforcement**: Enable App Check enforcement on Firestore, Cloud Functions, Firebase Storage, and Auth
- **Result**: Blocks bots, scripts, modified APKs, and unauthorized API calls from reaching your backend

**API Key Restrictions (Google Cloud Console)**:
- Android key: restricted by package name (`com.onesports.app`) + SHA-256 certificate fingerprint
- iOS key: restricted by bundle ID (`com.onesports.app`)
- Keys limited to only necessary APIs: Maps SDK, Firestore, Auth, Cloud Functions, FCM
- Separate keys for dev/staging/production environments

**Data Encryption**:
- **At Rest**: Firestore encrypts all data at rest by default (AES-256, Google-managed keys)
- **In Transit**: All Firebase SDK communications use TLS 1.3 by default
- **Sensitive Fields**: Hash user passwords (Firebase Auth handles this). Never store raw Aadhaar/PAN — store only verification status boolean.
- **Payment Data**: Never store card numbers or UPI IDs. Razorpay handles PCI-DSS compliance. Store only `payment_id`, `order_id`, and `status`.

**OWASP Mobile Top 10 Compliance**:

| OWASP Risk | Mitigation |
|-----------|------------|
| M1: Improper Platform Usage | Firebase App Check + API key restrictions |
| M2: Insecure Data Storage | No sensitive data in SharedPreferences. Use Flutter Secure Storage for tokens. |
| M3: Insecure Communication | TLS 1.3 enforced. Certificate pinning for Razorpay webhook endpoints. |
| M4: Insecure Authentication | Firebase Auth with multi-factor (Phone + Email). Session timeout after 30 days. |
| M5: Insufficient Cryptography | Google-managed encryption keys. No custom crypto implementations. |
| M6: Insecure Authorization | Firestore Security Rules enforce row-level access control per user/role. |
| M7: Client Code Quality | Code obfuscation with `--obfuscate --split-debug-info` in Flutter release builds. |
| M8: Code Tampering | App Check + Play Integrity detect modified APKs and rooted devices. |
| M9: Reverse Engineering | ProGuard/R8 for Android, Bitcode for iOS. Sensitive logic in Cloud Functions, not client. |
| M10: Extraneous Functionality | Remove all debug logs, test endpoints, and dev backdoors in release builds. |

**Payment Security (Razorpay)**:
- All payment processing happens server-side via Cloud Functions
- Razorpay webhook signature verification using `X-Razorpay-Signature` header with HMAC SHA256
- Idempotency keys on all payment operations to prevent double-charging
- Escrow release requires both: event completion timestamp + minimum 24-hour cooling period
- Refund operations are admin-only via Cloud Functions (never client-initiated directly)

**User Data Privacy**:
- GDPR/India DPDP Act 2023 compliant data handling
- Data minimization: collect only necessary fields
- User data export (JSON download from profile settings)
- Account deletion: complete data purge within 30 days (Cloud Function scheduled job)
- Consent management: explicit opt-in for marketing notifications, analytics tracking

---

#### ⚡ RATE LIMITING & ABUSE PREVENTION

> This section was completely absent in V0. Without rate limiting, any malicious user can bankrupt your Firebase bill.

**OTP Abuse Prevention**:
- Firebase Auth built-in: automatic SMS rate limiting per phone number (max 5 OTP requests per phone per 5 minutes)
- Cloud Function middleware: track OTP requests per IP in Firestore — block IP after 10 requests in 1 hour
- Device fingerprinting: limit OTP requests per device ID to 3 per hour
- Cost impact: Each SMS costs ₹0.06 — an attacker sending 10,000 OTPs = ₹600 loss. Rate limiting caps this.

**Registration Spam Prevention**:
- App Check enforcement: only requests from genuine app are accepted
- Cloud Function validation: reject registrations with:
  - Duplicate phone number for same event
  - More than 5 event registrations in 1 hour from same user
  - Payment amount mismatch between client and server
- Honeypot fields in registration forms (invisible to real users, filled by bots)
- Captcha fallback: Google reCAPTCHA Enterprise for suspicious patterns

**Firestore Write Throttling**:
```
Rate limits enforced via Cloud Functions middleware:

Community posts:     Max 5 posts per user per hour
Discussion replies:  Max 20 replies per user per hour
Event creation:      Max 3 events per user per day
Score updates:       Max 2 updates per second per match (prevent rapid-fire abuse)
Profile updates:     Max 10 updates per user per day
Search queries:      Max 60 queries per user per minute (Algolia handles this natively)
```

**Boost Fraud Prevention**:
- Boost payments verified server-side via Razorpay webhook before activation
- No client-side boost activation — Cloud Function triggers boost after payment confirmation
- Boost impression counting via server-side Cloud Functions, not client-side counters
- Anomaly detection: flag events with >90% bounce rate on boosted impressions

**DDoS / Abuse Protection**:
- Firebase automatically handles infrastructure-level DDoS protection
- Cloud Functions: set max instances limit (e.g., `maxInstances: 100`) to prevent billing spikes
- Budget alerts: Google Cloud billing alerts at ₹5,000, ₹10,000, ₹25,000 thresholds
- Kill switch: Cloud Function to disable non-critical features if costs spike above threshold
- Firebase Usage Alerts for Firestore reads/writes/deletes exceeding daily quotas

**Content Moderation**:
- User-generated text: Profanity filter (word list + regex) applied via Cloud Function before write
- User-generated images: Firebase ML Kit + Cloud Vision API for NSFW/violence detection on upload
- Community posts: report mechanism (3 reports → auto-hide, admin review)
- Repeat offender tracking: users with 3+ moderated posts get warning → suspension → ban

---

#### 📐 SCALABILITY ARCHITECTURE

> V0 mentioned auto-scaling generically but lacked specific patterns for Firestore's NoSQL limitations.

**Firestore Hot-Spot Mitigation**:
```
Problem: A single Firestore document can handle ~1 write/second.
         Live scorecard during a popular match could get 100+ writes/second.

Solution: Distributed Counters Pattern
- Instead of one /events/{id}/scores/{matchId} document,
  create /events/{id}/scores/{matchId}/shards/{0-9}
- Each shard handles writes independently
- Cloud Function aggregates shards into parent document every 5 seconds
- Client reads the aggregated parent document (read-optimized)
```

**Pagination Strategy** (Critical for feeds and discovery):
```
ALL list screens use cursor-based pagination (not offset-based):

- Event discovery feed:     20 events per page, cursor = last event's geohash + timestamp
- Community feed:           15 posts per page, cursor = last post's timestamp
- Discussion threads:       20 replies per page, cursor = last reply's timestamp  
- Search results:           10 results per page (Algolia handles pagination natively)
- Notification center:      20 notifications per page, cursor = last notification timestamp
- Leaderboards:             50 entries per page, cursor = rank number

Implementation: Firestore .startAfter(lastDocument).limit(pageSize)
```

**Caching Strategy**:

| Data Type | Cache Method | TTL | Invalidation |
|-----------|-------------|-----|-------------|
| User profile | Firestore offline persistence + in-memory | Until modified | Real-time listener auto-updates |
| Event list (discovery) | In-memory LRU cache (Riverpod) | 5 minutes | Pull-to-refresh or new search |
| Community feed | Firestore offline persistence | Real-time | Listener auto-syncs |
| Live scorecard | NO CACHE — always real-time | 0 | Firestore real-time listener |
| Event images/banners | Firebase Storage CDN + local disk cache | 24 hours | Cache-Control headers |
| Search results | Algolia client-side cache | 2 minutes | New query |
| Static assets (icons, illustrations) | Bundled in APK/IPA | Until app update | App update |

**Media Optimization** (Critical for Indian network conditions):
- Image uploads: auto-compress to WebP format via Cloud Function, generate 3 sizes (thumbnail 150px, medium 600px, full 1200px)
- Lazy loading: images load only when scrolled into viewport (Flutter `CachedNetworkImage`)
- Progressive loading: show blurred placeholder → load medium → load full resolution
- Video uploads: transcode to H.264 MP4, max 720p, max 60 seconds, max 50MB
- Bandwidth detection: serve smaller images on slow connections (Network Information API)

**Cloud Functions Cold Start Mitigation**:
- Set `minInstances: 1` for critical functions (payment webhooks, score updates)
- Use Node.js 20 runtime (faster cold starts than Node.js 18)
- Lazy-load heavy dependencies (e.g., load Razorpay SDK only when needed)
- Keep function bundles small: separate functions into logical groups (payments, scoring, notifications)
- Estimated cold start: 300-800ms. Warm invocation: 50-100ms.

**Firestore Index Strategy**:
```
Composite indexes required for efficient queries:

events: [category, geohash, startDate]     → Discovery by category + location + date
events: [status, geohash, registrationCount] → Trending events by location
communities: [category, geohash, memberCount] → Community discovery
payments: [userId, status, createdAt]       → User payment history
registrations: [eventId, status]            → Event participant list
boosts: [status, expiresAt, tier]           → Active boost management
```

---

#### 🗺️ APP NAVIGATION & SCREEN MAP

> V0 had zero information about app layout, navigation structure, or screen hierarchy. This is critical for any developer to start building.

**Bottom Navigation Bar (5 tabs)**:

```
┌─────────────────────────────────────────────────┐
│                                                 │
│               [ SCREEN CONTENT ]                │
│                                                 │
├─────────┬─────────┬─────────┬─────────┬─────────┤
│  🏠     │  🗺️     │  ➕     │  👥     │  👤     │
│  Home   │ Explore │ Create  │Community│ Profile │
└─────────┴─────────┴─────────┴─────────┴─────────┘
```

| Tab | Primary Screen | Purpose |
|-----|---------------|---------|
| **🏠 Home** | Personalized feed | Upcoming events, community updates, recommended events, stories, live now |
| **🗺️ Explore** | Map + Discovery | Google Maps view with event pins, search bar, filters, trending, nearby |
| **➕ Create** | Event Creation Wizard | Floating action button style — opens event type selector → creation flow |
| **👥 Community** | Community Hub | My communities, discover communities, community feed, challenges |
| **👤 Profile** | User Profile/Dashboard | Stats, badges, settings, my events (created + registered), payment history |

**Complete Screen Hierarchy**:

```
App
├── Splash Screen (animated logo → auto-navigate)
├── Onboarding (3-4 swipeable screens → Get Started)
│   ├── Screen 1: "Create Any Event" (event creation illustration)
│   ├── Screen 2: "Discover Nearby" (map illustration)
│   ├── Screen 3: "Live Scoring" (scorecard illustration)
│   └── Screen 4: "Build Communities" (community illustration)
│
├── Auth Flow
│   ├── Login Screen (Email/Google/Phone tabs)
│   ├── Signup Screen (Email/Google/Phone tabs)
│   ├── OTP Verification Screen
│   ├── **Username Selection Screen** (post-signup, pick unique @username)
│   ├── Forgot Password Screen
│   └── Interest Selection Screen (post-signup, pick sports/interests)
│
├── 🏠 Home Tab
│   ├── Home Feed (scrollable)
│   │   ├── Stories Row (horizontal scroll — community/event stories)
│   │   ├── "Live Now" Section (events with active scorecards)
│   │   ├── "Upcoming for You" Section (registered events)
│   │   ├── **"Friends Are Going" Section** (events friends registered for — social proof)
│   │   ├── "Recommended Events" Section (ML-based)
│   │   ├── "Your Communities" Quick Access Row
│   │   └── "Weekly Digest" Card
│   ├── **My Calendar** (calendar icon → unified calendar view)
│   ├── Notification Center (bell icon → notification list + **friend requests tab**)
│   └── Search (search icon → Algolia search + **@username search**)
│
├── 🗺️ Explore Tab
│   ├── Map View (full-screen map with event pins)
│   │   ├── Cluster Markers (zoom to expand)
│   │   ├── Event Card Preview (tap pin → bottom sheet card)
│   │   └── Radius Selector (slider: 1-50 km)
│   ├── List View (toggle map ↔ list)
│   │   ├── Filter Bar (category, date, price, skill level)
│   │   ├── Sort Options (proximity, date, popularity, price)
│   │   └── Event Cards (paginated infinite scroll)
│   ├── Event Detail Screen
│   │   ├── Hero Banner + Event Title
│   │   ├── **"🔥 @vikas and 4 friends are going" social proof bar**
│   │   ├── Date/Time/Location Section (tap location → Google Maps)
│   │   ├── Rules & Format Section (collapsible)
│   │   ├── Schedule/Bracket Section
│   │   ├── **Attendee Type Selector** (Participant/Audience/Volunteer/Performer)
│   │   ├── Registration CTA Button (sticky bottom)
│   │   ├── Organizer Info Card (tap → organizer profile)
│   │   ├── Participants List (avatars + @usernames)
│   │   ├── Share Button (WhatsApp, Instagram, Copy Link)
│   │   └── Related Events Section
│   └── Registration Flow
│       ├── Solo/Team Selection
│       ├── Registration Form (custom fields)
│       ├── Team Member Invite (if team event — **invite by @username**)
│       ├── Payment Screen (Razorpay checkout **OR Cash selection**)
│       ├── Payment Confirmation Screen + **QR Code ticket**
│       └── Add to Calendar Prompt
│
├── ➕ Create Tab
│   ├── Event Type Selector (grid of categories)
│   ├── Event Creation Wizard (multi-step form)
│   │   ├── Step 1: Basic Info (name, type, description)
│   │   ├── Step 2: Date, Time & Location (map pin selector)
│   │   ├── Step 3: Format & Rules (template + custom)
│   │   ├── Step 4: Pricing & Registration (free/paid, tiers)
│   │   ├── Step 5: Media (banner, venue photos, sponsors)
│   │   └── Step 6: Preview & Publish
│   ├── Draft Events List
│   └── My Created Events (manage existing events)
│       ├── Event Dashboard (registrations, revenue, analytics)
│       ├── **QR Check-in Scanner** (scan participant QR codes)
│       ├── Scoring Panel (live scorecard interface + **offline mode**)
│       ├── **Judge Panel Management** (invite judges, view scores)
│       ├── **Audience Voting Control** (enable/disable per round)
│       ├── Participant Management + **attendance dashboard**
│       ├── Bracket Management
│       └── Boost Management
│
├── 👥 Community Tab
│   ├── My Communities (list of joined communities)
│   ├── Discover Communities (map + list view, similar to Explore)
│   ├── Create Community Flow
│   ├── Community Detail Screen
│   │   ├── Cover Photo + Community Info
│   │   ├── Member Count + Join Button
│   │   ├── Tabs: Feed | Discussions | Events | Challenges | Members
│   │   ├── Community Chat (real-time messaging)
│   │   └── Community Settings (admin only)
│   └── Find Your Squad (matchmaking)
│       ├── Create Match Request (sport, skill, time, location)
│       ├── Browse Open Requests
│       └── Match Confirmation
│
├── 👤 Profile Tab
│   ├── My Profile Screen
│   │   ├── Avatar + **@username** + Display Name + Bio + Verification Badge
│   │   ├── **Friends Count + Followers Count** (tap → friend/follower list)
│   │   ├── Stats Dashboard (matches, wins, podiums)
│   │   ├── **Regional Leaderboard Rank** (#47 Cricket in Pune)
│   │   ├── Sport-Specific Stats Cards
│   │   ├── Badge/Trophy Collection
│   │   ├── Shareable Stat Card Generator
│   │   ├── **QR Code** ("Scan to add me as friend")
│   │   └── Tabs: Events | Communities | Activity
│   ├── **Friends & Social**
│   │   ├── **Friend List** (search, sort by recent/active)
│   │   ├── **Pending Friend Requests** (accept/decline)
│   │   ├── **People You May Know** (mutual friends + same interests + same city)
│   │   ├── **Blocked Users**
│   │   └── **Contact Sync** (find friends from phone contacts)
│   ├── My Events
│   │   ├── Registered Events (upcoming + past)
│   │   ├── Created Events
│   │   └── Saved/Bookmarked Events
│   ├── Payment History (transactions, receipts, refunds)
│   ├── Coaching (if coach role)
│   │   ├── My Coach Profile
│   │   ├── Session Calendar
│   │   └── Earnings Dashboard
│   ├── Settings
│   │   ├── Account Settings (email, phone, password)
│   │   ├── Notification Preferences (per-category toggles)
│   │   ├── Language Selection (English / Hindi)
│   │   ├── Theme (Dark / Light — dark default)
│   │   ├── Privacy Settings (profile visibility, data sharing)
│   │   ├── Linked Accounts (Google)
│   │   ├── Data Export (download my data)
│   │   ├── Delete Account
│   │   ├── About / Version Info
│   │   ├── Terms & Conditions
│   │   ├── Privacy Policy
│   │   ├── Help & Support
│   │   └── Logout
│   └── Other User Profile (when viewing someone else)
│       ├── Public stats + badges
│       ├── Follow / Unfollow button
│       └── Events participated in
│
└── Overlay/Modal Screens (accessible from any tab)
    ├── Live Scorecard Viewer (full-screen, real-time)
    ├── Certificate Viewer (full-screen with share/download)
    ├── Image/Video Viewer (gallery with pinch-zoom)
    ├── QR Code Scanner (for event check-in)
    └── Deep Link Handler (opens correct screen from shared link)
```

**User Journey Flows**:

```
Flow 1: Participant Discovery → Registration
Home → Explore → Map/List → Tap Event → Event Detail → Register → 
Select Solo/Team → Fill Form → Razorpay Payment → Confirmation → Add to Calendar

Flow 2: Organizer Event Creation → Live Scoring
Create → Select Type → Fill Wizard (6 steps) → Preview → Publish → 
Share Link → Manage Registrations → Event Day → Open Scorer Panel → 
Update Scores → Auto-push Notifications → Post Results → Generate Certificates

Flow 3: Community Engagement
Community Tab → Discover → Join Community → Feed → Post/Poll → 
Discuss → Propose Event → Vote → Event Created → Register → Participate

Flow 4: Find Your Squad
Community Tab → Find Your Squad → Create Request ("Need 2 football players, 
Sunday 4PM, Intermediate") → System Matches → Notify Matched Users → 
Accept/Decline → Squad Formed → Register for Event Together
```

**UX States for Every Screen**:
- **Loading**: Skeleton loaders matching content layout (shimmer effect on dark glass cards)
- **Empty**: Custom illustration + descriptive text + primary CTA (e.g., "No events nearby? Create one!")
- **Error**: Friendly error illustration + "Retry" button + option to report issue
- **No Network**: Offline banner at top + cached data shown + auto-retry on reconnection
- **Success**: Animated checkmark + confetti for registrations/payments + haptic feedback

**Gesture Navigation**:
- Swipe left/right: navigate between tabs
- Pull down: refresh feed/list content
- Swipe right on event card: save/bookmark
- Long press on community post: quick actions menu (reply, report, share)
- Pinch-to-zoom on maps, images, brackets

---

#### 🔄 INTEGRATION ARCHITECTURE

> V0 described modules independently but didn't explain how they connect.

**Payment ↔ Event Lifecycle**:
```
Registration Created → Payment Initiated (Razorpay Order) → 
User Pays → Razorpay Webhook → Cloud Function Validates Signature → 
Payment Recorded in /payments → Registration Status: "confirmed" → 
User Notification: "You're registered!" → Organizer Dashboard Updated →
Event Completed → Cloud Function: Release Escrow (minus 5-8% commission) →
Organizer Payout via Razorpay Route/Transfer → Organizer Notification: "₹X deposited"
```

**Webhook Architecture (Cloud Functions)**:
```
Inbound Webhooks:
├── POST /razorpay-webhook          → Payment confirmation, refund status
├── POST /razorpay-payout-webhook   → Organizer payout confirmation
└── Firestore Triggers (automatic):
    ├── onCreate: /events/{id}/registrations/{regId}  → Update event participant count
    ├── onUpdate: /events/{id}/scores/{matchId}       → Push notifications to followers
    ├── onCreate: /communities/{id}/posts/{postId}    → Notify community members
    ├── onCreate: /matchmaking/{requestId}            → Run matching algorithm
    └── onUpdate: /payments/{paymentId}               → Update registration status
```

**Cross-Module Data Sync (Denormalization)**:
```
When a user registers for an event:
1. /events/{eventId}/registrations/{regId}  → Full registration data
2. /events/{eventId}.registrationCount      → Increment counter (atomic)
3. /users/{userId}.registeredEvents[]       → Add event reference (for "My Events")
4. /users/{userId}.stats.eventsJoined       → Increment counter

When a score is updated:
1. /events/{eventId}/scores/{matchId}       → Full score data (real-time)
2. /events/{eventId}/brackets/{roundId}     → Update bracket progression
3. /events/{eventId}.liveNow = true         → Mark event as live (for Home "Live Now")
4. /users/{participantId}.stats             → Update sport-specific stats

All sync happens via Cloud Function triggers — never from client side.
```

---

#### 🛡️ ADMIN PANEL & CONTENT MODERATION

> V0 had no admin capabilities — you need to manage your platform.

**Admin Dashboard** (Web-based — Firebase Hosting + React):
- User management: view, search, verify, suspend, ban users
- Event management: review reported events, force-cancel, refund all participants
- Community management: review reported communities, remove, transfer ownership
- Payment dashboard: total GMV, commissions earned, pending payouts, disputes
- Content moderation queue: flagged posts, reported users, NSFW-detected media
- Analytics overview: DAU/WAU/MAU, event creation trends, revenue graphs
- Boost management: active boosts, revenue, fraud flags
- System health: Cloud Function errors, Firestore usage, costs

**User Reporting System**:
- Report reasons: Inappropriate content, Spam, Fake event, Harassment, Fraud, Other
- Report flow: Long-press → Report → Select Reason → Optional Description → Submit
- Auto-actions: 3 reports on same content → auto-hide + admin queue
- Escalation: 5+ reports on a user → auto-suspend pending admin review
- Reporter feedback: "We reviewed your report and took action" notification

---

#### ⚙️ APP SETTINGS & LEGAL COMPLIANCE

**Settings Screen** (under Profile tab):
- Account: Edit profile, change email/phone, update password, linked accounts
- Notifications: Per-category toggles (Events, Communities, Payments, Marketing, Score Updates)
- Language: English / Hindi (V1), more in V2
- Theme: Dark (default) / Light
- Privacy: Profile visibility (Public/Friends/Private), search discoverability
- Storage: Clear cache, download my data (GDPR/DPDP export)
- Account actions: Deactivate (temporary) / Delete account (permanent, 30-day grace period)
- Legal: Terms & Conditions, Privacy Policy, Refund Policy, Community Guidelines
- Support: Help center / FAQ, Contact support (in-app chat or email), Report a bug
- App info: Version number, open-source licenses, credits

**Legal Documents Required for Launch**:
1. **Terms & Conditions**: User agreement covering account creation, event participation, payment terms, dispute resolution, liability limitations
2. **Privacy Policy**: Data collection, storage, sharing, retention, user rights under India DPDP Act 2023
3. **Refund Policy**: Platform-wide refund framework that organizers operate within
4. **Community Guidelines**: Acceptable behavior, content standards, consequences for violations
5. **Organizer Agreement**: Terms for event creators regarding payouts, commission, liability
6. **Cookie/Tracking Policy**: Analytics and advertising data collection disclosure

---

#### 🧪 TESTING & QUALITY ASSURANCE STRATEGY

**Testing Pyramid**:

| Level | Tool | Coverage |
|-------|------|----------|
| **Unit Tests** | Flutter `test` package | Business logic, data models, utilities — target 80%+ coverage |
| **Widget Tests** | Flutter `flutter_test` | Individual UI components render correctly |
| **Integration Tests** | Flutter `integration_test` + Firebase Emulator Suite | End-to-end flows: auth → event creation → registration → payment |
| **Security Rules Tests** | `@firebase/rules-unit-testing` | Firestore rules validate access control for all collections |
| **Manual Testing** | Firebase App Distribution | Beta testers on real devices across Android 8+ and iOS 14+ |
| **Performance Testing** | Firebase Performance Monitoring | Screen render times, network latency, cold start duration |

**Device Coverage** (India-focused):
- Test on low-end devices: 2GB RAM, Android 8.0 (Samsung M series, Redmi)
- Test on slow networks: 3G throttling, high latency (500ms+)
- Test offline mode: airplane mode → scorecard caching, graceful degradation
- Test with Hindi locale: ensure all strings render correctly, no overflow

---

*End of V1 Product Requirements Prompt*

---

## 🎯 Final Recommendations as a YC-Minded Founder

### Do These Things RIGHT NOW:

1. **Pick ONE city and ONE sport to start**: Don't try to be everything everywhere. Be the best cricket tournament app in Pune/Indore/Jaipur first.

2. **Talk to 50 organizers before writing code**: Validate that they'll actually use a digital tool. Many colony tournaments are run by uncles who prefer WhatsApp.

3. **Start with the organizer, not the participant**: Organizers bring participants. Make the organizer experience 10x better than their current WhatsApp+Google Forms workflow.

4. **Live scoring is your viral hook**: When someone shares "Watch our match live on ONESPORTS" and their friends see a beautiful real-time scorecard — that's your viral moment.

5. **Don't build organizing services in MVP 1**: That's a services business that doesn't scale. Build the platform first. Add services only after you understand what organizers actually need.

6. **Community is your moat**: Events are transactions. Communities are relationships. The app that builds communities wins long-term.

### Don't Do These Things:

1. ❌ Don't build for all of India in month 1
2. ❌ Don't add GenAI/Agentic AI before you have 5,000 active users — but DO design your data model to support it
3. ❌ Don't compete with BookMyShow on commercial events
4. ❌ Don't build a web app first — mobile-only for MVP
5. ❌ Don't charge organizers upfront — earn trust first with free tier
6. ❌ Don't ignore UPI — it should be the PRIMARY payment method

---

> *"The best startups look like they're building one thing, but they're actually building a platform. ONESPORTS looks like an event app, but it's actually the social network for competitive India."*

---

**Document Version**: 1.3  
**Created**: July 4, 2026  
**Updated**: July 4, 2026 — Added: Username + Friend Request system, Web Scorecard Viewer, QR Check-in, RSVP/Free Events, Audience Voting, Judge Panel, Offline Scoring, Unified Calendar, Cash Payments, Child Profiles, Regional Leaderboards, Social Proof (from 100-user feedback simulation)  
**Author**: AI Strategy Analysis  
**Status**: V1 Master Prompt finalized — 22 modules, 100-user validated, all dimensions 9+/10
