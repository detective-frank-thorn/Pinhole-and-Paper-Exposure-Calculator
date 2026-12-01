# Pinhole and Paper Exposure Calculator

**Paper Exposure Lab** helps you shoot and develop photographic paper. It works with pinhole cameras, 4×5 cameras and other cameras. The whole app is one self-contained HTML file. It needs no build step, framework or server-side code, and the fonts are embedded, so it also works offline in the darkroom.

## What it does

**Expose**
- **Camera:** choose Pinhole, 4×5 lens or Other.
  - Pinhole: enter the pinhole size and the pinhole-to-paper distance. The page works out the f-stop and the sharpest pinhole size for that distance (Rayleigh, 550 nm). You can also type the f-stop in directly. There are presets for the 90 mm / 0.40 mm 4×5 pinhole camera and the Pinsta.
  - 4×5 lens: choose from standard full and ⅓-stop apertures (f/5.6–f/90).
  - Other: enter any f-number.
  - Lens cameras can add an optional bellows factor for close-ups.
- **Paper:** presets for VC papers used as negatives (ISO 6 starting point), Harman Direct Positive (ISO 1–3), ars-imago DP, Imago DP and reversal-processed paper. You can edit the exposure index.
- **Light reading:** enter what your meter shows (aperture and shutter at any meter ISO), an EV at ISO 100, or a "no meter" lighting condition.
- **Corrections:**
  - Filter or extra compensation, in stops.
  - Reciprocity correction: `Tc = Ts × (T/Ts)^P` beyond the start point `Ts`. Presets are P 1.15 and P 1.3, or set a custom P.
- **Output:**
  - The final time and a breakdown of how it was reached.
  - ±1-stop brackets and the nearest shutter setting.
  - A log-scale time graphic.
  - An exposure countdown with a 3-second lead-in and beeps.

**Develop**
- **Processes:** negative paper, direct positive paper or reversal, on RC or FB paper.
- **Chemistry:**
  - Developers: Ilford Multigrade 1+9 / 1+14, PQ Universal, Bromophen, Kodak Dektol, Arista liquid, or your own.
  - Stop baths: Ilfostop, Kodak Indicator, citric acid, vinegar, or water.
  - Fixers: Ilford Rapid Fixer and Hypam at 1+4 / 1+9, Kodak Rapid Fixer, or plain hypo.
  - Ilford Washaid for FB paper.
- **Reversal options:**
  - Bellini B&W paper reversal kit, with steps, temperatures and mixing from Bellini's datasheet.
  - DIY bleach: potassium permanganate + sodium bisulfate, with a metabisulfite clearing bath.
  - Another kit, with times you set yourself.
- **Mixing:** quantities for every step at your tray volume.
- **Temperature:** enter °C or °F. Times stretch about 8% per degree below 20 °C. You get warnings outside each process's range.
- **Step timer:**
  - Every step shows a safelight or room-lights label and instructions.
  - Count-down steps adjust by ±15 s, and the page remembers your changes.
  - Count-up steps cover "until done" stages like bleaching and re-exposure.
  - Beeps, vibration where supported, and a screen wake lock while a timer runs.
- **Darkroom red:** dims the whole page to deep red. A phone screen can still fog paper, so keep it face down and let the beeps tell you when a step is done.

Settings are saved per browser in `localStorage`. The page has two views at `#expose` and `#develop`.

## Repo layout

```
standalone/                ← the standalone page — drop on any web server (Apollo)
├── index.html             ← the whole app (source of truth — edit this)
├── install.sh             ← optional Apache install (web root or /paper-lab alias)
├── apache/                ← alias conf used by install.sh --alias
└── README.md
plugin/                    ← Bludit / Bludit PRO — mirrors the Bludit root, upload as-is
├── tools/paper-exposure-lab/paper-exposure-lab.html   ← copy of standalone/index.html
├── bl-plugins/paper-exposure-lab-embed/               ← auto-height iframe plugin
├── embed-snippet.html     ← paste into the Bludit page (source view)
└── README.md
build.sh                   ← syncs the plugin copy and builds dist/ zips
```

After you edit `standalone/index.html`, run `./build.sh` so the plugin's copy matches. `./build.sh --check` only reports whether the two differ.

## Deploying

- **Apollo.** Upload `standalone/index.html` to `/var/www/html/paper-exposure-lab/`, then open `http://apollo.internal/paper-exposure-lab/`. See [`standalone/README.md`](standalone/README.md).
- **Bludit.** Upload `plugin/tools` and `plugin/bl-plugins` into the Bludit root and activate **Paper Exposure Lab Embed**. Then paste `plugin/embed-snippet.html` into a page in source view. See [`plugin/README.md`](plugin/README.md).
- **Zips.** `./build.sh` writes `dist/paper-exposure-lab-standalone.zip` and `dist/paper-exposure-lab-plugin.zip`.

## Editing the data

All data sits near the top of the `<script>` block in `standalone/index.html`, one entry per line:

| Object | Holds |
|---|---|
| `PINS` | Pinhole camera presets (focal length mm, pinhole mm) |
| `PAPERS` | Paper presets: name, starting ISO, process (`neg` / `pos` / `rev`), note |
| `DEVS` | Developers: dilution, RC / FB / direct-positive times in seconds at 20 °C |
| `STOPS`, `FIXES` | Stop baths and fixers with times |
| `COND` | "No meter" lighting conditions and their EV |
| `build()` | The step-by-step workflows, including Bellini and DIY reversal |

## Sources and caveats

- Developer, stop, fixer and wash times: Ilford's [Multigrade processing](https://www.ilfordphoto.com/amfile/file/download/file/1956/product/750) and [Rapid Fixer](https://www.ilfordphoto.com/amfile/file/download/file/1833/product/711) sheets.
- Direct positive processing and pre-flash: [Harman Direct Positive FB](https://www.ilfordphoto.com/amfile/file/download/file/1739/product/720).
- Bellini reversal: the KIT-REVBWP technical datasheet ([product page](https://www.bellinifoto.it/en/prodotto/bw-paper-reversal-kit/)).
- DIY reversal: [35mmc's paper reversal write-up](https://www.35mmc.com/14/02/2024/the-black-and-white-paper-reversal-process) and the [Photographers' Formulary permanganate reversal sheet](https://www.freestylephoto.com/pdf/product_pdfs/formulary/FormularyReversalTmax_010600.pdf).

There's no single published ISO for paper, and there's no reciprocity data for it at all. Treat the presets as starting points and bracket your first sheets. Kodak, Arista and DIY chemistry times are marked "check the label" because they're typical values.

## License

MIT — see [LICENSE](LICENSE). The embedded fonts, Chakra Petch and IBM Plex Sans, are under the SIL Open Font License 1.1.
