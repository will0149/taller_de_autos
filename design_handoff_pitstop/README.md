# Handoff: PitStop — Auto Repair Appointment App

## Overview
PitStop is a mobile appointment-management app for auto repair shops with **two roles**: Customer and Mechanic. Customers manage a virtual garage, book services, track repair status, and receive maintenance reminders. Mechanics manage the day's appointments, update job status, log mileage/services, and bill customers.

This package documents 16 mobile screens (390 × 844, iPhone-class) covering onboarding, auth, the full Customer flow, and the Mechanic flow.

## About the Design Files
The file in this bundle (`PitStop.dc.html`) is a **design reference created in HTML** — a prototype showing intended look and behavior, **not production code to copy directly**. It is a single self-contained page that lays out every screen as phone mockups on a pannable canvas.

Your task is to **recreate these designs in the target codebase's environment** (React Native, Flutter, SwiftUI, native iOS/Android, etc.) using its established patterns, navigation, and component libraries. If no app environment exists yet, choose the most appropriate mobile framework and implement there. Do not ship the HTML directly.

## Fidelity
**High-fidelity.** Final colors, typography, spacing, and component styling are all specified below and in the HTML. Recreate the UI faithfully using your codebase's libraries. Exact hex values, font sizes/weights, radii, and copy are given.

---

## Design Tokens

### Colors
| Token | Hex | Usage |
|---|---|---|
| Navy (primary bg / dark surfaces) | `#0D1B2A` | App bar, dark screens, primary buttons on light, bottom nav (mechanic) |
| Navy raised (card on navy) | `#16263A` | Inputs, cards, metric tiles on dark screens |
| Navy hairline / border | `#25384c` | Borders on dark inputs |
| Surface light | `#F4F6F8` | Default customer screen background |
| Surface light (mechanic) | `#eceff2` | Mechanic screen background (slightly cooler/denser) |
| White | `#FFFFFF` | Cards, sheets, nav bars |
| Orange (primary accent / CTA) | `#FF6B35` | Buttons, active nav, badges, highlights |
| Orange glow (shadow) | `rgba(255,107,53,.5–.6)` | CTA drop shadows |
| Teal (status / confirm) | `#00C2CB` | Confirmed badges, success, toggles ON, accents |
| Teal deep (text on teal) | `#06343a` | Text/icon on teal fills |
| Health OK green | `#1FB87A` (text `#0e7a4f`, bg `rgba(31,184,122,.14)`) | Maintenance "OK" |
| Health Due Soon yellow | `#F5A623` (text `#9a6a00`, bg `rgba(245,166,35,.16)`) | "Due Soon" |
| Health Overdue red | `#E5484D` (text `#b4282d`, bg `rgba(229,72,77,.14)`) | "Overdue" |
| Text primary | `#0D1B2A` | Headlines/body on light |
| Text secondary | `#6B7785` | Sublabels on light |
| Text muted (on dark) | `#9aa7b4` | Body on navy |
| Text faint (on dark) | `#7e8b99` | Section labels on navy |
| Divider (light) | `#eef1f4` / `#e7ebef` / `#e3e8ec` | Hairlines, input borders |
| Placeholder gray | `#c3cad1` / `#9aa7b4` | Empty icons, chevrons |
| Google brand blue | `#4285F4` | "G" badge in social sign-in |

### Typography
- **Primary family:** Inter (use SF Pro on native iOS). Weights used: 400, 500, 600, 700, 800.
- **Monospace:** JetBrains Mono (numeric data — plates, VIN, mileage, prices, times). Use any clean mono / SF Mono on native.
- **Scale (px):**
  - Screen title / hero: 22–27, weight 800, letter-spacing −0.02em
  - Card title: 15–17, weight 700
  - Body: 13–15, weight 400, line-height ~1.5–1.6
  - Sublabel / meta: 11–13, weight 400–500, color secondary/muted
  - Section eyebrow label: 10–12, weight 700, UPPERCASE, letter-spacing 0.05em, color `#6B7785`
  - Nav label: 10, weight 500 (600 active)
  - Big metric numbers: 22, weight 800, mono

### Radii
- Phone screen (device): `46px`
- Cards / sheets: `16–20px`
- Inputs / list rows: `10–14px`
- Buttons (CTA): `14–16px`
- Pills / chips / badges: `8–9px` (chips), `20px` (status badges, full pill)
- Metric tiles (mechanic): `12px`

### Shadows
- Card (light): `0 4px 16px -10px rgba(13,27,42,.25)`
- Floating / FAB / device: `0 24px 60px -14px rgba(13,27,42,.45)` (device), `0 14px 30px -8px rgba(255,107,53,.6)` (FAB)
- CTA orange: `0 12px 30px -8px rgba(255,107,53,.5–.6)`
- Bottom nav: `0 -4px 20px -10px rgba(13,27,42,.15)`

### Iconography
- **Material Symbols Outlined** throughout (FILL axis 0 default; FILL 1 for emphasized/active icons). Loaded via Google Fonts.
- Key glyphs: `garage`, `directions_car`, `event_available`/`calendar_add_on`/`event`, `notifications_active`, `build`, `engineering`, `speed` (odometer), `local_gas_station`, `manufacturing` (transmission), `settings` (engine), `tag` (VIN), `qr_code_scanner` (VIN scan), `oil_barrel`, `local_offer`, `check_circle`, `toggle_on/off`, `add_a_photo`.
- Social sign-in: Google = white circle with blue "G"; iCloud = `cloud` glyph. Substitute real brand-compliant Google/Apple sign-in buttons in production per their guidelines.

### Spacing
- Screen horizontal padding: 20px (customer), 18px (mechanic, denser)
- Inter-card gap: 10–14px
- Section vertical rhythm: 16–22px

---

## Global Components

### Phone shell
390 × 844, radius 46, `overflow:hidden`. Top: dynamic-island pill (96 × 26, navy) + status bar (time left "9:41", signal/wifi/battery right). Content area `flex:1`. Optional bottom nav or fixed footer CTA.

### Bottom navigation (4 tabs)
- **Customer:** Home · Garage · Schedule · Profile. White bar, top hairline `#e7ebef`, height 78. Active = orange icon (FILL 1) + orange 600 label; inactive = `#9aa7b4`.
- **Mechanic:** Bay · Schedule · History · Profile. **Navy bar** (`#0D1B2A`), height 72, active orange / inactive `#7e8b99` — intentionally more utilitarian.

### Health badge (pill)
Rounded 20px pill, icon + label. OK = green set, Due Soon = yellow set, Overdue = red set (see color table).

### Service tag chip
Rounded pill 8px (selected: orange bg `#FF6B35` white text; unselected: white bg, `#0D1B2A` text, 1px `#e3e8ec` border).

### Status badge
Rounded 20px, 10px bold uppercase. Confirmed/Completed = teal bg `#00C2CB` text `#06343a`; In Progress = orange; Pending = `#eef1f4` bg `#6B7785` text.

### Vertical status stepper
Two-column flex rows: left column = 22px circle + 2px connector segment (`flex:1`, min-height 18) joining to next; right column = 14px/700 title + 11px subtitle. Done = green `#1FB87A` filled `check`; current = orange `#FF6B35` filled icon with `0 0 0 4px rgba(255,107,53,.16)` ring; upcoming = white circle, 2px `#d6dde3` border, muted label. No connector on last step.

### Cost breakdown card
White, radius 12. Grouped "Labor" / "Parts" eyebrow labels, line rows (description left, mono price right), hairline dividers, "+ Add line" affordance (orange), then bold **Total** row (19px/800 mono).

### Input row
Height 46–52, white (light screens) or `#16263A` (dark), radius 10–14, optional leading Material icon (`#6B7785` or orange), value text 14–15. Selects show trailing `expand_more`.

### Promotion banner
Rounded 18 card, horizontal scroll. Orange gradient `linear-gradient(120deg,#FF6B35,#ff8a5f)` or teal `#00C2CB`, oversized faint glyph bottom-right.

### Vehicle photo placeholder
Diagonal striped block `repeating-linear-gradient(135deg, light, light 8px, lighter 8px, lighter 16px)` with mono caption ("vehicle photo"). **Replace with real vehicle imagery / user uploads in production.**

---

## Screens / Views

### A. Onboarding & Auth (dark navy)
1. **Onboarding 1–3** — full-screen navy. Centered illustration tile (230², striped, large accent glyph: `garage` / `event_available` / `notifications_active`), title (27/800) + body (15/muted). Page dots (active = orange 26px bar). Skip top-right; "Next" / "Get started" orange CTA. Copy: "Manage your garage" / "Schedule in seconds" / "Stay on top of maintenance".
2. **Login** — logo, "Welcome back", **role selector** (Customer / Mechanic cards; selected = 2px orange border). Email + password inputs (leading icons, `visibility_off` toggle), "Forgot password?" (teal). Orange **Sign in**. Divider "or continue with" → **Google** + **iCloud** buttons (navy `#16263A`, 1px border). Footer "New to PitStop? Create account".
3. **Register** — back + "Step 1 of 1", "Create your account". Role selector, then inputs: full name (`badge`), email (`mail`), phone (`call`), password (`lock`). Terms checkbox (teal `check_box`). Orange **Create account**. Divider "or sign up with" → Google + iCloud. Footer "Already have an account? Sign in".

### B. Customer
4. **Home / Dashboard** — greeting ("Good morning, Marcus Reyes") + avatar (initials "MR", orange notification dot). **Upcoming appointment card** (navy, radius 20): "Toyota Land Cruiser / Oil change & inspection", teal "CONFIRMED" badge, date `Jul 2, 2026` + time `9:30 AM` with orange icons. **My Garage** horizontal scroll (158px cards: photo, name, health dot, mono plate, + add tile). **Promotions** horizontal scroll ("20% off oil change this month", "Free brake check"). Bottom nav (Home active).
5. **Home · Empty garage** — same header (greeting "Welcome to PitStop"). Centered empty state: white 150² tile with `garage` glyph + orange add badge, "Your garage is empty", body, full-width orange **Add your first vehicle** CTA, "How does PitStop work?" link, and a navy tip card pointing to the Garage tab (which shows an alert dot in nav).
6. **My Garage** — title + "3 vehicles". Vehicle row cards (88² photo, brand/model, "Prado · 2021", mono plate chip, health badge). Data: Toyota Land Cruiser Prado 2021 ABC-1234 (OK) · Honda Civic Sport 2022 HND-507 (Due Soon) · Ford F-150 XLT 2019 TRK-882 (Overdue). Orange **FAB** (+, radius 18) bottom-right. Bottom nav (Garage active).
7. **Add Vehicle (form)** — header close / "Add vehicle" / Save. Row 1: photo upload (84² dashed) + navy "Scan VIN to autofill" card (`qr_code_scanner`). Fields: **Brand** (Toyota, select) · **Model** (Land Cruiser) · **Year** (2021, mono) · **Mileage** (68,420 km, mono) · **Engine** (2.8L Turbo Diesel) · **Fuel type** (Diesel, select) · **Transmission** (Auto, select) · **VIN** (`JTEBH3FJ90X44712`, mono, scan icon) · **License plate** (ABC-1234) · **Color** (swatch + "Silver"). Fixed footer orange **Save vehicle**.
8. **Vehicle Added · Success** (navy) — teal radial glow, 96² teal circle with `check`, "Vehicle added!", body, mini summary card (vehicle + OK badge). Two CTAs: orange **Schedule first service** + outlined **Go to my garage**.
9. **Vehicle Detail** — back / "Vehicle" / edit. Hero photo (170h, "HEALTH OK" pill). Title "Toyota Land Cruiser Prado", mono "2021 · ABC-1234". **Spec sheet** (white card, label↔value rows with leading orange icons): Engine 2.8L Turbo Diesel · Mileage 68,420 km · VIN JTEBH3...90X4471 · Fuel Diesel · Transmission 6-spd Auto · Last service Mar 14, 2026. Navy **Schedule service** button.
10. **Schedule Appointment** — back + "New appointment". 5-segment progress bar (3 filled). **Vehicle** (selected navy card, teal check). **Service type** chips (Oil Change selected): Oil Change, Maintenance, Brakes, Electrical, AC, Tires. **Date & time**: mini calendar (July 2026, day 2 selected orange) + time slots (8:00 / 9:30 selected navy / 11:00 / 2:00). Fixed footer orange **Continue**. (Steps 4 Notes & 5 Confirmation summary are described in the brief — implement as subsequent steps.)
11. **Appointment Detail (Customer)** — back / "Appointment" / more. Vehicle card (navy, "IN PROGRESS" teal badge). **Status stepper**: Scheduled (done, "Jul 2, 9:30 AM") → In Progress (current, "Working on it now") → Ready → Completed. Two stat tiles: Est. pickup 2:30 PM / Total est. $238.00. **Mechanic notes** (read-only) card. Footer: navy **Contact shop** (call) + white chat icon button. Show **star rating prompt when status = Completed**.
12. **Notifications Center** — title + "Mark all read". **Featured maintenance reminder** (navy card): `oil_barrel` icon, "Oil change due / Your Toyota Prado reached 5,000 km since last service", inline orange **Schedule now**. Then list cards (icon tile + title + desc + relative time): Vehicle ready (teal, 2h) · Status update (orange, 5h) · Promo 20% off (yellow, 1d) · F-150 overdue (red, 3d). Bottom nav.
13. **Profile** — title. Profile card (avatar MR, name, email, "CUSTOMER" pill, chevron). **Notification preferences** toggles: Maintenance reminders (ON teal), Status updates (ON), Promotions (OFF). Menu: Service history, Payment methods, Log out (red). Bottom nav (Profile active).

### C. Mechanic (denser, more utilitarian — navy app bar, 12px radii, mono figures)
14. **Mechanic Dashboard** — **navy top bar**: "Friday, Jul 2 / Today's Bay" + engineering icon. **Metrics row** (3 navy tiles): Total today **8** / In progress **3** (orange) / Completed **2** (teal). **Filter tabs**: All (active orange) / Pending / In Progress / Done. Appointment cards (white, left accent border colored by status, customer name, vehicle · plate, mono time, service chip, status badge). Data: Marcus Reyes · Land Cruiser · 9:30 · Oil Change · IN PROGRESS; Diana Cho · Civic · 10:15 · Brakes · PENDING; Sam Okoro · F-150 · 11:00 · AC Recharge · COMPLETED; Priya Nair · Mazda CX-5 · 1:30 · Tire Rotation · PENDING. Navy bottom nav (Bay active).
15. **Appointment Management (Mechanic)** — navy header with back + "Marcus Reyes" + mono "Land Cruiser · ABC-1234 · 9:30 AM". **Status selector** chips (6): Scheduled → Received → Diagnosing → In Repair (active orange) → Ready → Completed. **Service record**: Service date (Jul 2, 2026) + **Odometer (km)** 68,420 — the mechanic logs mileage & date at service time (feeds customer maintenance reminders). **Services performed** (list with remove ×, "+" to add): Oil & filter change, Multi-point inspection. **Cost breakdown**: Labor lines ($45 + $30), Parts lines (Synthetic oil ×6 $108, Oil filter ×1 $18), "+ Add line", auto **Total $201.00**. Fixed footer orange **Save & notify customer** (`send`).

---

## Interactions & Behavior
- **Role-based routing:** role chosen at Login/Register switches the entire app shell (Customer vs Mechanic nav + screens).
- **Navigation:** bottom-tab navigation per role; push for detail screens (Vehicle Detail, Appointment Detail, Add Vehicle, Appointment Management).
- **Empty state:** if `garage.length === 0`, Home renders the empty-garage variant routing to Add Vehicle; Garage tab shows an alert dot.
- **Add Vehicle:** "Scan VIN" opens camera → decode VIN → autofill brand/model/year/engine fields. On Save → Success screen → choice of Schedule or Garage.
- **Scheduling (multi-step):** vehicle → service type → date/time → notes (optional) → confirmation summary → confirm. Progress bar reflects step.
- **Status flow (customer view):** Scheduled → In Progress → Ready → Completed. When Completed, show star-rating prompt.
- **Status flow (mechanic):** Scheduled → Received → Diagnosing → In Repair → Ready for Pickup → Completed; selecting a status updates the job.
- **Mechanic billing:** add/remove labor & parts lines; total recomputes live. "Save & notify customer" pushes a notification + status update to the customer.
- **Notifications:** maintenance reminders triggered by mileage/time thresholds; inline "Schedule now" deep-links into the Schedule flow pre-filled with the vehicle.
- **Toggles:** notification preference switches (teal ON / gray OFF).
- **CTAs:** orange buttons have a soft orange glow; tap = standard pressed state.

## State Management
- `currentRole`: 'customer' | 'mechanic'
- `user`: { name, email, phone, avatarInitials }
- `garage`: Vehicle[] — { id, brand, model, trim, year, mileageKm, engine, fuelType, transmission, vin, plate, color, photoUrl, healthStatus: 'ok'|'due_soon'|'overdue' }
- `appointments`: Appointment[] — { id, vehicleId, customerId, serviceType, date, time, status, notes, estimatedPickup, services: string[], cost: { labor: Line[], parts: Line[], total }, serviceMileageKm, serviceDate, rating? }
- `notifications`: Notification[] — { id, type, title, body, relativeTime, cta? }
- `scheduleDraft`: { vehicleId, serviceType, date, timeSlot, notes } during the booking wizard
- Data fetching: garage, appointments (by role), notifications; mutations for create vehicle, create/confirm appointment, update status, save mechanic record + notify.

## Assets
- **Fonts:** Inter + JetBrains Mono + Material Symbols Outlined (Google Fonts) — swap for SF Pro / SF Mono / SF Symbols on native iOS.
- **Vehicle photos:** placeholders only (striped blocks). Use real user-uploaded photos or stock vehicle imagery.
- **Brand logos for social sign-in:** use official Google and Apple sign-in button assets/SDKs per their brand guidelines (the mock uses a generic "G" and a cloud glyph).
- No other raster assets; all UI is vector/text/CSS.

## Files
- `PitStop.dc.html` — all 16 screens laid out on a pannable canvas. Open in a browser to inspect exact markup, inline styles (every value above is in the source), and copy. Each screen is a labeled frame; pan/zoom to navigate.
