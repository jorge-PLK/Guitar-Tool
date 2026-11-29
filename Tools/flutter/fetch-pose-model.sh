#!/bin/bash
# Deja los modelos ONNX empaquetados de Windows en Vendor/models-win/<id>/model.onnx (no versionado), de donde los empaqueta
# FlutterApp/windows/CMakeLists.txt: pose, btc, basic_pitch, lead_rhythm y adtof. Origen: Probes/P8-windows/ort-models/out/<id>/model.onnx
# (alguno es un enlace simbolico: se copia el contenido).
set -euo pipefail
root="$(cd "$(dirname "$0")/../.." && pwd)"
for id in pose btc basic_pitch lead_rhythm adtof; do
  src="$root/Probes/P8-windows/ort-models/out/$id/model.onnx"
  dst="$root/Vendor/models-win/$id/model.onnx"
  [ -f "$src" ] || { echo "falta $src (Probes/P8-windows/ort-models)"; exit 1; }
  mkdir -p "$(dirname "$dst")"
  if [ -f "$dst" ] && [ "$(stat -L -f %z "$src")" = "$(stat -f %z "$dst")" ]; then echo "ya estaba: $dst"; continue; fi
  cp -L "$src" "$dst"
  echo "copiado: $dst"
done
