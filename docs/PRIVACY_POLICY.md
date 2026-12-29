# Torcav Privacy Policy

**Effective date:** 2026-12-30 · **App version:** 1.0 · [Türkçe](tr.html)

This policy covers the Torcav app for Android (`dev.halilibrahim.torcav`). Its public address is https://halilibrahimavsar.github.io/torcav-privacy/.

## In short

- No account, no cloud storage, no ads, no analytics, no crash-reporting service.
- What Torcav measures and finds is stored encrypted on your phone and nowhere else.
- To measure a connection, the phone has to contact something. The complete list is in section 3. Those servers see your public IP address, as any server you contact does. Torcav attaches no identifier of you, your phone or your network.
- Torcav uses Android's VPN interface for two optional functions that run only on your phone. There is no Torcav VPN server.
- You can delete everything in Settings with **Delete all my data**.

## 1. Who is responsible

Torcav is made by an individual developer, Halil İbrahim Avşar (Türkiye), who is the data controller. Contact: `halirlnj@gmail.com`.

## 2. What the app reads and stores on your phone

| What | Why | Kept |
|---|---|---|
| Wi-Fi networks in range: name, access-point address (BSSID), signal, channel, security type | Signal and channel advice, security check of your own network | 30 days by default (7 to 365, your choice) |
| Devices on your network when you scan it: IP and MAC address, name, manufacturer, open ports | Showing who is connected and what is unfamiliar. This can include devices of other people on the same network | 30 days by default; names you give stay until you delete them |
| Speed and call-quality results, with the kind of connection they were measured on | Finding what slows you down; comparing with the speed you pay for | 30 days by default |
| Security findings and check results | Alerts and history | 30 days by default |
| Signal map: signal strength at positions relative to where you started | Showing weak spots at home. Position comes from the motion sensors and the compass; neither GPS nor the camera is used | 30 days by default |
| Mobile connection: operator, generation, signal | Comparing Wi-Fi and mobile data | With the speed results |
| List of apps with a launcher icon | Choosing the app of a game or call session and which others to pause. The list itself is not stored; your last choices are kept with the settings | Until you delete the app |
| Settings, including the plan speed you enter | Running the app as you set it | Until you delete the app |

The database is encrypted and its key is held in the phone's keystore. Android cloud backup is switched off for Torcav. Files you export (PDF, CSV, JSON) go only where you send them.

**Location permission.** Android hides Wi-Fi names and scan results from apps without it. Torcav uses it for that alone, only while you use the app. It does not read GPS coordinates, does not record where you are and does not use location while the app is closed.

## 3. What the app contacts

| Address | When | What it receives |
|---|---|---|
| `speed.cloudflare.com` | You run a speed test or "Measure and improve". If you switch on "Measure your speed twice a day", also in the background, only on Wi-Fi, at most 100 MB each time | Test data without content |
| `connectivitycheck.gstatic.com` | Checking whether the network really reaches the internet; about every 30 minutes if you switch on background monitoring | A plain request, the same one Android makes |
| `1.1.1.1`, `8.8.8.8`, `9.9.9.9`, `208.67.222.222`, `94.140.14.14` (public DNS servers) and `cloudflare-dns.com` | DNS test, choosing the fastest DNS, measuring delay during a game or call session, background check when your own DNS does not answer | Small questions about fixed test names |
| `stun.l.google.com`, `stun1.l.google.com` | You start the call quality test | Small packets, as call apps send |
| `api.pwnedpasswords.com` | You check whether a password has leaked | The first 5 characters of the password's SHA-1 hash. The password and its full hash never leave the phone |

During DNS tests these names are only looked up, not connected to: `google.com`, `cloudflare.com`, `whoami.akamai.net` (which DNS server answered), `dnssec-failed.org` (a deliberately invalid name that tests DNSSEC) and a random name that does not exist (tests for DNS hijacking).

On your own network Torcav contacts your modem and, when you start a scan, the devices on it.

Links you tap, such as this page or your modem's settings page, open in your browser.

The operators of these services have their own policies: [Cloudflare](https://www.cloudflare.com/privacypolicy/), [Google](https://policies.google.com/privacy), [Quad9](https://quad9.net/privacy/policy/), [OpenDNS (Cisco)](https://www.cisco.com/c/en/us/about/legal/privacy-full.html), [AdGuard](https://adguard-dns.io/en/privacy.html), [Have I Been Pwned](https://haveibeenpwned.com/Privacy).

## 4. The two VPN functions

Both are off until you start them, both ask first, and neither sends traffic to a server of ours.

**Fast DNS.** While it runs, the site names your phone looks up are sent to the public DNS server you or the app selected (Cloudflare, Google, Quad9 or OpenDNS) instead of the one your network uses. That server therefore sees the names looked up, and your IP address. The lookups travel unencrypted, as ordinary DNS does. Torcav does not store them. Web pages, games and calls do not enter the tunnel.

**Pausing other apps.** During a game or call session you can pause the internet of other apps. Only the paused apps enter the tunnel, where their connections are refused. Their traffic is not read, stored or forwarded. The app you use, calls and messages do not enter it. Everything reconnects when the session ends.

Apart from the lookups Fast DNS sends to the DNS server above, nothing in the tunnel goes to anyone. It is not used for advertising and is not sold.

## 5. Permissions

| Permission | Used for | Needed? |
|---|---|---|
| Location, nearby Wi-Fi devices | Wi-Fi names and scan results (see section 2) | Optional; without it Wi-Fi names and scans are missing |
| Notifications | Alerts from background monitoring; the notice while a VPN function runs | Optional |
| VPN (Android's own confirmation) | The two functions in section 4 | Optional |
| Internet, network and Wi-Fi state, wake lock, foreground service | Measuring, and keeping a session running that you started | Granted at installation |

Torcav does not ask for contacts, messages, call logs, camera, microphone, phone state, files or background location.

## 6. Sharing

Nothing is sold and nothing is given to advertisers or data brokers. Apart from the technical contacts in section 3 and the DNS server in section 4, data leaves the phone only when you share a report yourself.

## 7. Deleting

**Delete all my data** in Settings removes scans, devices, names, speed tests, security findings, signal maps, session history and exported copies in the app's storage. It cannot be undone. Uninstalling removes the rest. There is no copy with us to delete.

## 8. Your rights

Under Turkish law (KVKK, article 11) and the GDPR (articles 15 to 22) you may ask for access, correction, deletion and portability, and may object. Because the data is only on your phone, the app itself provides deletion and export. For anything else write to `halirlnj@gmail.com`; you get an answer within 30 days. You can complain to the Turkish authority ([kvkk.gov.tr](https://www.kvkk.gov.tr)) or to the data protection authority of your country.

## 9. Children

Torcav is not directed at children under 13.

## 10. Networks you may scan

Scan only networks that are yours or that you are allowed to scan. Scanning other networks can be against the law.

## 11. Changes

Changes are published on this page with a new date. If data starts to be handled differently, the app says so before the change takes effect.
