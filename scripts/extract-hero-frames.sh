#!/usr/bin/env bash
# Rigenera i fotogrammi dello scroll-scrub dell'hero e il video desktop compresso.
#
# Uso:  scripts/extract-hero-frames.sh <video-sorgente.mp4>
#   (il sorgente è il video originale ad alta qualità, es. l'export di Veo 3)
#
# Produce:
#   public/frames/hero/frame-0001.webp …   fotogrammi per lo scrub su desktop
#   public/video/maro_video_bg.mp4          video desktop compresso (solo fallback)
# Il video mobile (public/video/maro_video_bg_mobile.mp4) non viene toccato.
#
# Alla fine aggiorna FRAME_COUNT in src/components/Hero.astro con il numero stampato.
set -euo pipefail
cd "$(dirname "$0")/.."

SRC="${1:?Indica il video sorgente: scripts/extract-hero-frames.sh originale.mp4}"
FPS="${FPS:-15}"         # 15 fps bastano: lo scrub segue la rotella, non il tempo
WIDTH="${WIDTH:-1280}"   # il canvas viene comunque stirato a tutto schermo
QUALITY="${QUALITY:-60}" # qualità webp: a 60 la differenza col sorgente non si vede

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
cp "$SRC" "$TMP/src.mp4"   # il sorgente può essere lo stesso file che sovrascriviamo sotto

OUT=public/frames/hero
rm -rf "$OUT" && mkdir -p "$OUT"
ffmpeg -loglevel error -y -i "$TMP/src.mp4" \
  -vf "fps=${FPS},scale=${WIDTH}:-2:flags=lanczos" \
  -c:v libwebp -quality "$QUALITY" -compression_level 6 \
  "$OUT/frame-%04d.webp"

ffmpeg -loglevel error -y -i "$TMP/src.mp4" -an -vf "scale=1600:-2:flags=lanczos" \
  -c:v libx264 -preset slow -crf 27 -pix_fmt yuv420p -movflags +faststart \
  public/video/maro_video_bg.mp4

COUNT=$(ls "$OUT" | wc -l)
echo "Fotogrammi: $COUNT ($(du -sh "$OUT" | cut -f1)), video desktop: $(du -h public/video/maro_video_bg.mp4 | cut -f1)"
echo "→ imposta FRAME_COUNT = $COUNT in src/components/Hero.astro"
