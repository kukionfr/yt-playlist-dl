#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: pixi run download <playlist_url> [output_dir]"
  echo "  playlist_url  YouTube playlist or video URL"
  echo "  output_dir    Directory to save audio files (default: ./downloads)"
  exit 1
}

[[ $# -lt 1 ]] && usage

PLAYLIST_URL="$1"
OUTPUT_DIR="${2:-downloads}"

mkdir -p "$OUTPUT_DIR"

yt-dlp \
  --no-check-certificate \
  --extract-audio \
  --audio-format mp3 \
  --audio-quality 0 \
  --output "$OUTPUT_DIR/%(playlist_index)s - %(title)s.%(ext)s" \
  --yes-playlist \
  --no-overwrites \
  --continue \
  --embed-thumbnail \
  --add-metadata \
  --progress \
  "$PLAYLIST_URL"
