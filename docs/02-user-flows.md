# 02 — User Flows & Navigation

> **Living document.** Change process in [README.md](README.md#living-document-protocol). Owner: Architect + Design. Last updated: 2026-07-04.

## 1. App shell — 5-tab bottom navigation
```
🏠 Home | 🗺️ Explore | ➕ Create | 👥 Community | 👤 Profile
```
| Tab | Primary screen | Purpose |
|---|---|---|
| Home | Personalized feed | Upcoming, live now, recommended, stories, "friends going", weekly digest |
| Explore | Map + discovery | Maps pins, radius, filters, trending, nearby |
| Create | Event wizard | Type selector → 6-step creation; manage created events |
| Community | Community hub | My/discover communities, feeds, challenges, Find Your Squad |
| Profile | Dashboard | Stats, badges, friends, my events, payments, settings |

## 2. Screen hierarchy (condensed)
```
Splash → Onboarding(4) → Auth(Login/Signup/OTP/Username/Interests)
Home: Feed(Stories, LiveNow, UpcomingForYou, FriendsGoing, Recommended, Communities, Digest)
      + MyCalendar + NotificationCenter(+FriendRequests) + Search(+@username)
Explore: Map(clusters, preview, radius) ↔ List(filters, sort, infinite) → EventDetail → RegistrationFlow
Create: TypeSelector → Wizard(1 Basic,2 DateLocation,3 Format/Rules,4 Pricing,5 Media,6 Preview/Publish)
        → Drafts / MyCreatedEvents(Dashboard, QR Scanner, Scoring Panel, Judge Panel, Voting Control,
          Participant/Attendance, Bracket, Boost)
Community: My/Discover → CommunityDetail(Feed|Discussions|Events|Challenges|Members + Chat + Settings)
           + FindYourSquad(Create/Browse/Confirm)
Profile: MyProfile(stats, regional rank, badges, stat-card, QR) + Friends&Social + MyEvents +
         PaymentHistory + Coaching(if coach) + Settings + OtherUserProfile
Overlays: LiveScorecardViewer, CertificateViewer, Media Viewer, QR Scanner, DeepLinkHandler
```
Full tree preserved from `../idea.md` §App Navigation & Screen Map.

## 3. Critical user journeys

**J1 — Discover → Register → Pay**
Home → Explore → Map/List → EventDetail → Register → Solo/Team → Form → Razorpay (UPI) *or* Cash → Confirmation + QR ticket → Add to Calendar.

**J2 — Create → Live-score → Results**
Create → Type → Wizard(6) → Preview → Publish → Share link → Manage registrations → Event day → Scorer Panel (offline-capable) → Update scores → auto push to followers → Post results → Generate certificates.

**J3 — Community engagement**
Community → Discover → Join → Feed → Post/Poll → Discuss → Propose event → Vote → Event created → Register → Participate.

**J4 — Find Your Squad**
Community → Find Your Squad → Create request (sport/skill/time/location) → System matches → Notify → Accept/Decline → Squad formed → Register together.

**J5 — Spectator via web viewer (no app)**
WhatsApp link `onesports.app/live/{eventId}` → mobile browser → live score/leaderboard/commentary (read-only) → "Download ONESPORTS" CTA. (Audience voting = authenticated guarded write only, per [07-api-contracts](07-api-contracts.md).)

**J6 — Parent registers child**
Profile → Add child profile (verifiable parental consent) → Browse event → Register child (age-group validated) → Parent pays → Parent dashboard tracks results/certificates.

## 4. UX states (every screen — enforced by DoD)
Loading (skeleton shimmer) · Empty (illustration + CTA) · Error (illustration + retry) · No-network (offline banner + cached + auto-retry) · Success (checkmark + confetti + haptic). Detail in [10-ui-design-system](10-ui-design-system.md).

## 5. Gestures
Swipe between tabs · pull-to-refresh · swipe-to-bookmark event card · long-press post → quick actions · pinch-zoom map/image/bracket. Deep links restore correct tab + back-stack.
