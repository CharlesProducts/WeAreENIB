# We Are Enib

> A campus-wide treasure hunt: scan posters hidden around the school to "capture" the people who run it — a Pokédex of [ENIB](https://www.enib.fr)'s staff.

## Context
Course project at ENIB (engineering school) — 2024. Team project; I led the entire mobile development. The problem it answered: students constantly received emails and documents from professors and administrative staff without ever knowing who these people actually were. The app *is* the treasure hunt; it was one piece of a larger team effort that also involved designing the posters, interviewing the staff, etc.

## What it does
- **Treasure hunt** — posters are hidden across the whole school; you scan one with your phone to capture that person's profile
- A captured **profile** holds: name, role, how long they've been at ENIB, where you're most likely to find them, their department, a short description, and sometimes a personal quote
- **Collection screen** — every staff member you haven't found yet shows as a question mark, so the app doubles as a "who's still missing" board (Pokédex-style)
- **Keep the poster** — the posters were genuinely beautiful, so a captured one stays in your phone like a card in a collection
- **Firebase backend** tracks who scanned whom and how many posters each player has — the first to collect everyone won a prize

## Stack
Kotlin (Android, native) · SwiftUI (iOS, native) · Firebase · HTML / CSS / JS (download page)

## My role
Full development of both native apps — Android and iOS — and the web download page. Classmates contributed the poster design and the profile content; the development was mine end to end. Both apps were built natively rather than through a cross-platform framework.

## Distribution
Android shipped as a downloadable **APK** (the Play Store wasn't feasible in the timeframe); iOS shipped via **TestFlight**. A dedicated web page hosted both downloads so there was one official link to point everyone to on launch day.

## Privacy / Status
The project is **buildable but not functional as-is**. When staff agreed to take part, they were guaranteed their personal information would never be stored permanently. To honor that, all real people and their data have been removed from this public version and the names replaced with fictional characters in the code.

## Demo


<table>
  <tr>
    <td align="center"><img src="docs/screenshot-home.png" width="240" alt="Home — staff collection"></td>
    <td align="center"><img src="docs/screenshot-scan.png" width="240" alt="Scanning a poster"></td>
    <td align="center"><img src="docs/screenshot-profile.png" width="240" alt="Staff profile"></td>
  </tr>
  <tr>
    <td align="center"><sub>Collection — missing people show as question marks</sub></td>
    <td align="center"><sub>Scanning a poster found in the school</sub></td>
    <td align="center"><sub>A captured profile: role, department, tenure, quote</sub></td>
  </tr>
</table>
