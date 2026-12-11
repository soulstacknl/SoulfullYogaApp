# Soulful Yoga in the App Store

Everything to fill in in App Store Connect (appstoreconnect.apple.com → Apps → Soulful Yoga), using the English labels. The store texts stay in Dutch, because the app and its customers are Dutch. Upload the files from `afbeeldingen/`.

## 1. App Information (General → App Information)

- **Name** (max. 30 characters): `Soulful Yoga`
- **Subtitle** (max. 30 characters): `Yogalessen in Berghem`
- **Primary Language:** Dutch
- **Bundle ID:** `nl.soulfulyoga.app` · **SKU:** `soulfulyoga`
- **Category:** Primary **Health & Fitness**, Secondary (optional) **Lifestyle**
- **Content Rights:** *No, it does not contain, show, or access third-party content* (all texts and photos belong to Soulful Yoga)
- **Age Rating** → *Edit* and answer the questionnaire:
  - Violence, sexual content, nudity, profanity, horror, drugs, alcohol, tobacco, gambling, contests: **None**
  - Medical or Treatment Information / Health or Wellness Topics: **No** (the app books classes, it gives no health advice)
  - Unrestricted Web Access: **No** · Advertising: **No**
  - User-Generated Content: **No** · Messaging and Chat: **Yes** (only a chat between the customer and the studio; customers can't see or contact each other)
  - Expected result: **4+** or **9+**, either is fine

## 2. Pricing and Availability

- **Price:** USD 0 (Free)
- **Availability:** the Netherlands (or all countries; the app is only useful for the studio's customers)

## 3. Version 1.1.0 (iOS App → 1.1.0 Prepare for Submission)

**Previews and Screenshots → iPhone 6.9" Display** (1320 × 2868, in this order); Apple scales them down for the smaller iPhones itself:
`iphone-1-rooster.png` to `iphone-5-chat.png`

The same screenshots in other sizes, for when App Store Connect asks for a different slot (it says *"File dimensions are invalid"* if the size doesn't match):
- **iPhone with Dynamic Island (medium display)**, 6.1"/6.3", 1206 × 2622: `afbeeldingen/iphone-6.3/`
- **iPhone 6.5" Display**, 1284 × 2778: `afbeeldingen/iphone-6.5/`

No iPad screenshots needed: the app is iPhone-only (`supportsTablet: false`).

**Promotional Text** (max. 170 characters, can be changed later without a new version)
```
Bekijk het rooster, plan je les in, meld je af en chat met Marjolijn. Alles voor je yogalessen bij Soulful Yoga in Berghem, gewoon op je telefoon.
```

**Description** (max. 4000 characters)
```
Meer rust en ruimte voor jezelf. Met de app van Soulful Yoga in Berghem regel je je yogalessen eenvoudig op je telefoon.

ROOSTER
• Bekijk het lesrooster per maand, met een kalender waarin je in één oogopslag ziet wanneer er Yin, Flow of Gentle Yoga is.
• Zie direct hoeveel plekken er nog vrij zijn en plan zelf een les in, of zet je op de wachtlijst als een les vol is.

MIJN LESSEN
• Je groepsles staat automatisch voor je klaar.
• Kun je een keer niet? Meld je af in de app. Tot 24 uur van tevoren is dat kosteloos.
• Je ziet welke lessen je hebt gevolgd en hoeveel strippen je nog over hebt.

BERICHTEN
• Chat rechtstreeks met Marjolijn, bijvoorbeeld om een les in te halen of een vraag te stellen.
• Lees het laatste nieuws van de studio, zoals roosterwijzigingen en vakanties.

HERINNERINGEN
• Je krijgt 24 uur voor je les een herinnering, zodat je niets mist.

Een account voor de app krijg je via Soulful Yoga. Nog geen account? Vraag het aan in de app of mail naar info@soulfulyoga.nl.

Soulful Yoga · Runselstraat 18 · 5351 NJ Berghem · www.soulfulyoga.nl
```

**Keywords** (max. 100 characters, commas without spaces; "yoga" and "soulful" are already in the name and don't need repeating)
```
yin,flow,gentle,lesrooster,strippenkaart,yogales,yogastudio,Berghem,Oss,ontspanning,mindfulness,rust
```

- **Support URL:** `https://www.soulfulyoga.nl`
- **Marketing URL** (optional): `https://www.soulfulyoga.nl`
- **Version:** `1.1.0`
- **Copyright:** `2026 Soulful Yoga`
- **Build** → *Add Build* → **build 10** (1.1.0). If asked about encryption: *None of the algorithms mentioned above* (already declared in the app, so usually not asked).

**App Review Information**
- **Sign-In Information:** tick *Sign-in required*
  - User name: `review@soulfulyoga.nl`
  - Password: in `.env.local` (`PLAY_REVIEW_PASSWORD`, the same account Google uses), not in this repo
- **Contact Information:** your first and last name, phone 06 12 68 08 52, email info@soulfulyoga.nl
- **Notes:**
```
Soulful Yoga is the companion app for a small yoga studio in Berghem, the Netherlands. Customers use it to see the class schedule, book or cancel classes, see their remaining class credits ("strippen") and chat with the teacher.

How to test: open the Profiel (Profile) tab and log in with the demo account above. The account has class credits. In Rooster (Schedule), tap a class and then "Les inplannen" (Book class). Under Mijn lessen (My classes) you can cancel a booking. Under Berichten (Messages) you find studio news and the chat with the studio.

Accounts are created by the studio for its customers; new customers can request an account in the app. Account deletion: Profiel > Account verwijderen.

The app does not sell anything. Class cards are paid for directly to the studio, outside the app, and are only used for physical, in-person yoga classes, so no in-app purchase applies (guideline 3.1.3(e)).
```

**App Store Version Release:** *Automatically release this version* (the app goes live as soon as Apple approves it).

## 4. App Privacy (General → App Privacy)

- **Privacy Policy URL:** `https://www.soulfulyoga.nl/privacy` (text: `../play-store/privacyverklaring.md`)
- **Data Collection** → *Get Started* → **Yes, we collect data from this app**
- For every data type below: used for **App Functionality** only · **Linked to the user's identity: Yes** · **Used for tracking: No**

| Category | Data type | What for |
|---|---|---|
| Contact Info | Name | Account, classes, attendance list |
| Contact Info | Email Address | Sign-in, password emails |
| Contact Info | Phone Number | Contact by the studio (optional) |
| Contact Info | Physical Address | Customer details for the studio (optional) |
| User Content | Photos or Videos | Profile photo (optional) |
| User Content | Other User Content | Chat messages with the studio |
| Identifiers | User ID | The account in the app |
| Usage Data | Product Interaction | Bookings, cancellations, attendance, class credits |

Not collected: Health & Fitness, Financial Info, Location, Contacts, Browsing History, Search History, Diagnostics (crash logs), advertising data. No tracking, no ads.

Click **Publish** at the top right when all data types are filled in.

## 5. Submit

1. Check that everything above is filled in and **build 10** is selected under version 1.1.0.
2. Click **Add for Review** at the top right, then **Submit to App Review**.
3. Review usually takes 1–3 days. If it's rejected, the reason appears under *App Review* in App Store Connect.

The build was uploaded with `npx eas-cli submit --platform ios --latest --profile production`. The App Store Connect API key for that is set in `eas.json`; the key file itself lives in `C:\Users\marti\.apple\`, outside this repo. Small changes go out afterwards via EAS Update, just like on Android, without a new version.
