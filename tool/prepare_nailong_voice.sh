#!/usr/bin/env bash
set -euo pipefail

output=${1:?Provide the Android build output directory}
mkdir -p "$(dirname "$output")"
staging=$(mktemp -d "${output}.XXXXXX")
trap 'rm -rf -- "$staging"' EXIT
voice="$staging/assets/nailong"
mkdir -p "$voice"

fetch() {
  local url=$1 destination=$2 digest=$3
  curl --fail --silent --show-error --location --retry 3 \
    --connect-timeout 20 --max-time 240 "$url" -o "$destination"
  printf '%s  %s\n' "$digest" "$destination" | sha256sum --check --status
}

releases=https://github.com/k2-fsa/sherpa-onnx/releases/download
model=sherpa-onnx-zipvoice-distill-int8-zh-en-emilia
fetch "$releases/v2.0.3/sherpa-onnx-static-link-onnxruntime-2.0.3.aar" \
  "$staging/sherpa-onnx.aar" 7744a3a8f08f017d59c2d8ed8d9b700345561f5abe9f4e06dc6eaef3a0b977b4
fetch "$releases/tts-models/$model.tar.bz2" \
  "$staging/model.tar.bz2" 77219c8b40f4ee8d73a7f902305ff6c1128ef9b54461c41b4ca6ed890b6c2803
tar -xjf "$staging/model.tar.bz2" -C "$voice" --strip-components=1 \
  "$model/encoder.int8.onnx" "$model/decoder.int8.onnx" \
  "$model/lexicon.txt" "$model/tokens.txt"
fetch "$releases/vocoder-models/vocos_24khz.onnx" \
  "$voice/vocos_24khz.onnx" bcb3b970e384161c4d634f0bb9e999ff1c471b34c9bc0b1049a5014065ed3cc0
fetch "$releases/tts-models/lexicon-en-us.txt" \
  "$voice/lexicon-en-us.txt" 8b67ae549a465eee78f92ecb74644ad90c3c58ce65f19c68baf85878a10ef73a
fetch 'https://huggingface.co/pengyichen/NaiLong-Voice-Clone/resolve/d5e69e797f3ce5e0bc7e3bfb0ae5531b98afec5b/reference.wav' \
  "$staging/reference.wav" fda172dc04d1ad161ee351a7de83ce733eef1ab674606bf16750b63957d6c939

python3 - "$staging/reference.wav" "$voice/reference.pcm" <<'PY'
import struct
import sys
import wave

with wave.open(sys.argv[1], 'rb') as source:
    if (source.getnchannels(), source.getsampwidth(), source.getframerate()) != (2, 2, 44100):
        raise ValueError('Unexpected reference recording format')
    stereo = source.readframes(source.getnframes())
with open(sys.argv[2], 'wb') as target:
    target.write(b''.join(struct.pack('<h', (left + right) // 2)
                          for left, right in struct.iter_unpack('<hh', stereo)))
PY

cp "$(dirname "$0")/nailong_voice_notice.txt" "$voice/NOTICE.txt"
rm -- "$staging/model.tar.bz2" "$staging/reference.wav"
mkdir -p "$output"
mv -f -- "$staging/sherpa-onnx.aar" "$output/"
mkdir -p "$output/assets"
rm -rf -- "$output/assets/nailong"
mv -- "$voice" "$output/assets/"
