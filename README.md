# EasyEffects Presets (QKZ AK6 Max & Popcorn Bass X8 Pro)

Custom PipeWire / EasyEffects 7.x output presets tuned for **QKZ AK6 Max** and **Popcorn Bass X8 Pro** IEMs, built with negative preamp headroom and a True Peak limiter (`-1.0 dB`) to prevent clipping.

## Quick Install

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/supianidz/easyeffects-presets/main/install.sh)"
```

Automatically detects both native (`~/.config/easyeffects/output`) and Flatpak (`~/.var/app/com.github.wwmm.easyeffects/config/easyeffects/output`) EasyEffects installations.

## Included Presets

| Preset | Device | Best For | Tuning Highlights |
| --- | --- | --- | --- |
| `QKZ AK6 Max - Club & Deep House` | QKZ AK6 Max | Club Mix, Zmeex, DJ, Deep House | Deep sub-bass (`32–64 Hz`) + subtle `Bass Enhancer` (`85 Hz`), `250 Hz` mud cut, crisp `8–16 kHz` highs |
| `QKZ AK6 Max - Metal & Rock` | QKZ AK6 Max | Linkin Park, Sabaton, Rammstein, Eleine | Tight kick/double-pedal, clean lower-mid, forward guitars & vocals (`1–2 kHz`), tamed `4 kHz`, airy top |
| `QKZ AK6 Max - Slow Rock & Pop Melayu` | QKZ AK6 Max | Ipank, Kangen Band, Iklim (Saleem), Thomas Arya | Warm round bass, rich intimate vocals (`500 Hz–2 kHz`), smooth `4 kHz` anti-sibilance, gentle guitar/string air |
| `QKZ AK6 Max - Daily All-Rounder` | QKZ AK6 Max | Mixed playlists | Balanced U-shape for switching between EDM/DJ and Rock/Metal |
| `Popcorn X8 Pro - Club & Deep House` | Popcorn Bass X8 Pro | Club Mix, Zmeex, DJ, Deep House | Tightens heavy native mid-bass (`125–250 Hz`), deep sub-bass, open highs |
| `Popcorn X8 Pro - Metal & Rock` | Popcorn Bass X8 Pro | Linkin Park, Sabaton, Rammstein, Eleine | Controls low-end bleed so riffs, drums, and vocals stay clear and punchy |
| `Popcorn X8 Pro - Slow Rock & Pop Melayu` | Popcorn Bass X8 Pro | Ipank, Kangen Band, Iklim (Saleem), Thomas Arya | Tames heavy native bass so emotional vocals & acoustic/lead guitars shine warmly without fatigue |

## Usage

Pick any preset from **EasyEffects → Presets → Output**, or load via CLI:

```bash
easyeffects -l "QKZ AK6 Max - Club & Deep House"
easyeffects -l "QKZ AK6 Max - Metal & Rock"
```
