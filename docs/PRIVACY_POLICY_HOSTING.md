# Gizlilik politikasının yayını

Adres: https://halilibrahimavsar.github.io/torcav-privacy/ (Türkçesi `tr.html`). Kaynak metin bu depodadır; sayfa ayrı ve herkese açık `halilibrahimavsar/torcav-privacy` deposundan GitHub Pages ile yayınlanır.

Metin değişince:

```bash
git clone git@github.com:halilibrahimavsar/torcav-privacy.git && cd torcav-privacy
cp ../torcav/docs/PRIVACY_POLICY.md index.md
cp ../torcav/docs/PRIVACY_POLICY_TR.md tr.md
git commit -am "Politika güncellemesi" && git push
```

Yeni bir dış uç eklenince üç yer birlikte güncellenir: `CLAUDE.md` listesi, iki politika metni ve uygulamadaki `PrivacyPolicyPage`. `play_policy_test` eksik kalanı yakalar. Yürürlük tarihi de değişir.
