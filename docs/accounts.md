# Accounts en sleutels

Overzicht van alle accounts, wachtwoorden en sleutelbestanden van de Soulful Yoga-app, en waar ze staan. **Hier staan geen wachtwoorden in.** Die horen in de wachtwoordmanager (bijv. Bitwarden of 1Password), zodat je er ook bij kunt als de laptop crasht.

Vink af wat in de wachtwoordmanager staat.

## Inloggegevens

| ✓ | Account | Waarvoor | Inlog |
|---|---|---|---|
| ⬜ | Expo | Builds, EAS Update, credentials | account `soulfulyogaberghem`, project `soulfulyoga` |
| ⬜ | Apple ID | Apple Developer + App Store Connect | team `5NQRP6XX7Y` (individueel), app-ID `6845648302` |
| ⬜ | Google-account | Google Play Console en Firebase (Android-push) | |
| ⬜ | Supabase | Database, inloggen in de app | project `wqvtjchmoapkiypaqcee` |
| ⬜ | Hostnet | Website, mail info@soulfulyoga.nl, ook SMTP van Supabase (`smtp.hostnet.nl`, poort 587) | |
| ⬜ | Beheerder in de app | Beheerportaal | info@soulfulyoga.nl |
| ⬜ | Testaccount Apple/Google | Voor de beoordelaars | review@soulfulyoga.nl (wachtwoord = `PLAY_REVIEW_PASSWORD`) |

## `.env.local`

Staat in de projectmap, bewust niet in git. Bewaar het hele bestand als bijlage in de wachtwoordmanager.

| ✓ | Waarde | Waarvoor |
|---|---|---|
| ⬜ | `SUPABASE_DB_PASSWORD` | Databasewachtwoord, alleen voor beheer en migraties |
| ⬜ | `PLAY_REVIEW_PASSWORD` | Wachtwoord van het testaccount |
| ⬜ | `EXPO_PUBLIC_SUPABASE_URL`, `EXPO_PUBLIC_SUPABASE_ANON_KEY` | Publiek; staan ook bij Expo als omgevingsvariabelen en in het Supabase-dashboard |
| ⬜ | `EXPO_ASC_*`, `EXPO_APPLE_*`, `APNS_*` | ID's en paden van de Apple-sleutels hieronder |

## Sleutelbestanden (belangrijkst)

Apple laat deze bestanden maar **één keer** downloaden. Kwijt = nieuwe sleutel maken en overal vervangen. Hang ze als bijlage in de wachtwoordmanager.

| ✓ | Bestand | Waarvoor | Staat in |
|---|---|---|---|
| ⬜ | `AuthKey_75AFVZM7Y5.p8` | App Store Connect API-sleutel (`eas submit` voor iOS); pad staat in `eas.json` | `C:\Users\marti\.apple\` |
| ⬜ | APNs-sleutel `8H64CU6VAG` (.p8) | Pushmeldingen op iPhone; staat ook bij Expo | `C:\Users\marti\.apple\` |
| ⬜ | Android-keystore | Ondertekenen van de Android-app. **Zonder deze sleutel kan de app in Google Play nooit meer worden bijgewerkt.** Beheerd door Expo; download een kopie met `npx eas-cli credentials --platform android` → *Download Keystore* | Expo (+ back-up in de wachtwoordmanager) |
| ⬜ | Firebase-service-account (FCM V1, .json) | Android-push; staat bij Expo → Credentials → Android. Kan opnieuw worden gemaakt in de Firebase-console | Expo |

`google-services.json` staat gewoon in de repo; dat is geen geheim.

De Apple-distributiecertificaten en provisioning profiles beheert EAS; die kan het altijd opnieuw maken.

## Na een laptopcrash

1. Repo opnieuw clonen van GitHub en `npm install`.
2. `.env.local` uit de wachtwoordmanager terugzetten in de projectmap.
3. De `.p8`-bestanden terugzetten in `C:\Users\<gebruiker>\.apple\` (pas het pad in `eas.json` aan als de gebruikersnaam anders is).
4. `npx eas-cli login` met het Expo-account. Builds, updates en credentials staan in de cloud bij Expo.
