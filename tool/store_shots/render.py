#!/usr/bin/env python3
"""Mağaza görsellerini çizer.

render.py feature          1024x500 tanıtım görseli, dil başına bir
render.py phone <klasör>   klasördeki ham ekranlardan (tr_1.png ...) 1080x1920
                           telefon görselleri
"""
import pathlib
import subprocess
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
OUT = ROOT / 'docs/play/graphics'
FONT = ROOT / 'assets/google_fonts'
HEADLINES = {
    'tr-TR': 'İnternetin<br>neden yavaş?',
    'en-US': 'Why is your<br>internet slow?',
    'de-DE': 'Warum ist dein<br>Internet langsam?',
}
# Shown in this order; the number is the raw screen's.
CAPTIONS = {
    'tr-TR': [
        (1, 'Sorun hangi tarafta, çizimde gör'),
        (6, 'Ölç, yavaşlığın nedenini öğren'),
        (4, 'Evdeki zayıf noktaları bul'),
        (5, 'Wi-Fi’ına kimler bağlı, gör'),
        (7, 'Operatörüne ölçümlerinle git'),
        (3, 'Şikâyetini seç, çözümüne git'),
        (2, 'Ödediğin hızı alıyor musun, bil'),
    ],
    'en-US': [
        (1, 'See which side the problem is on'),
        (6, 'Measure it and learn the cause'),
        (4, 'Find the weak spots at home'),
        (5, 'See who is on your Wi-Fi'),
        (7, 'Go to your provider with evidence'),
        (3, 'Pick your complaint, get the fix'),
        (2, 'Know if you get what you pay for'),
    ],
    'de-DE': [
        (1, 'Sieh, auf welcher Seite es hakt'),
        (6, 'Messen und die Ursache erfahren'),
        (4, 'Schwache Stellen zu Hause finden'),
        (5, 'Sieh, wer in deinem WLAN ist'),
        (7, 'Mit Belegen zum Anbieter gehen'),
        (3, 'Beschwerde wählen, Lösung finden'),
        (2, 'Bekommst du, wofür du zahlst?'),
    ],
}
CSS = ''.join(
    f"@font-face{{font-family:SG;font-weight:{w};src:url('file://{FONT}/SchibstedGrotesk-{n}.ttf')}}"
    for w, n in ((500, 'Medium'), (700, 'Bold'), (800, 'ExtraBold'))
)

# The status screen's own drawing: phone, line, modem, thinning line, internet.
PATH = '''
<svg viewBox="0 0 400 100" width="944" height="236">
 <g fill="#fff">
  <rect x="1" y="22" width="35" height="62" rx="6"/><rect x="6" y="28" width="25" height="45" rx="2" fill="#00594F"/>
  <circle cx="18.5" cy="78.5" r="2" fill="#00594F"/>
  <rect x="44" y="44" width="110" height="16"/>
  <rect x="162" y="40" width="76" height="28" rx="7"/><rect x="167" y="67" width="10" height="6"/><rect x="223" y="67" width="10" height="6"/>
  <g stroke="#fff" stroke-width="6" stroke-linecap="round"><path d="M175 42V16M225 42V16"/></g>
  <g fill="#00594F"><circle cx="189" cy="54" r="3.5"/><circle cx="200" cy="54" r="3.5"/><circle cx="211" cy="54" r="3.5"/></g>
 </g>
 <path d="M246 44 L276 50 H332 V54 H276 L246 60 Z" fill="#FFC24D"/>
 <g fill="none" stroke="#fff" stroke-width="4"><circle cx="369" cy="52" r="27"/><ellipse cx="369" cy="52" rx="12" ry="27"/><path d="M342 52H396M346 38H392M346 66H392"/></g>
</svg>'''


def chrome(html, size, target):
    with tempfile.TemporaryDirectory() as tmp:
        page = pathlib.Path(tmp) / 'p.html'
        page.write_text(html, encoding='utf-8')
        shot = pathlib.Path(tmp) / 's.png'
        subprocess.run(
            ['google-chrome-stable', '--headless=new', '--disable-gpu', '--hide-scrollbars',
             '--allow-file-access-from-files', f'--user-data-dir={tmp}/profile',
             f'--window-size={size[0]},{size[1]}', f'--screenshot={shot}', page.as_uri()],
            check=True, capture_output=True, timeout=60,
        )
        # Play wants 24-bit PNG without alpha.
        subprocess.run(['magick', shot, '-alpha', 'off', '-define', 'png:color-type=2', target], check=True)


def feature():
    for lang, headline in HEADLINES.items():
        chrome(f'''<meta charset=utf-8><style>{CSS}
*{{margin:0}}body{{width:1024px;height:500px;background:#00594F;color:#fff;font-family:SG;overflow:hidden}}
h1{{position:absolute;left:40px;top:42px;font-weight:800;font-size:76px;line-height:1.02;letter-spacing:-2px}}
b{{position:absolute;right:42px;top:52px;font-weight:700;font-size:30px}}
svg{{position:absolute;left:40px;top:238px}}</style>
<h1>{headline}</h1><b>Torcav</b>{PATH}''', (1024, 500), OUT / f'feature_{lang}.png')


def phone(raw):
    for lang, shots in CAPTIONS.items():
        folder = OUT / f'phone_{lang}'
        folder.mkdir(parents=True, exist_ok=True)
        for place, (screen, caption) in enumerate(shots, 1):
            source = pathlib.Path(raw).resolve() / f'{lang[:2]}_{screen}.png'
            chrome(f'''<meta charset=utf-8><style>{CSS}
*{{margin:0;box-sizing:border-box}}body{{width:1080px;height:1920px;background:#E3EAE7;color:#14211E;font-family:SG;overflow:hidden}}
h1{{position:absolute;left:90px;right:90px;top:0;height:290px;display:flex;align-items:center;justify-content:center;text-align:center;text-wrap:balance;font-weight:800;font-size:74px;line-height:1.08;letter-spacing:-1.5px}}
img{{position:absolute;left:182px;top:290px;width:716px;border-radius:42px;box-shadow:0 0 0 10px #14211E}}</style>
<h1>{caption}</h1><img src="{source.as_uri()}">''', (1080, 1920), folder / f'{place}.png')


if __name__ == '__main__':
    if sys.argv[1:] == ['feature']:
        feature()
    elif len(sys.argv) == 3 and sys.argv[1] == 'phone':
        phone(sys.argv[2])
    else:
        sys.exit(__doc__)
