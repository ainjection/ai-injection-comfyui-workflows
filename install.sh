#!/bin/bash
# Installs one AI Injection ComfyUI workflow on a Runpod ComfyUI pod: the workflow, any extra nodes, and its model files.
# Run it in the pod's web terminal once ComfyUI has opened in your browser. Safe to run again: finished files are skipped.
#   curl -sL https://raw.githubusercontent.com/ainjection/ai-injection-comfyui-workflows/main/install.sh | bash -s 1-talking-picture
W=$1
RAW=${RAW:-https://codeload.github.com/ainjection/ai-injection-comfyui-workflows/tar.gz/refs/heads/main}
C=/workspace/runpod-slim/ComfyUI
M=$C/models
[ -d "$C/custom_nodes" ] || { echo "ComfyUI is not ready yet. Open it in your browser first, then run this again."; exit 1; }
pgrep -f 'main.py' >/dev/null || { echo "ComfyUI is not running on this pod. Give it two minutes and run this again. If you still see this message, delete the pod and start a new one: some machines have a faulty graphics card."; exit 1; }
T=$(mktemp -d)
wget -q -O "$T/a.tgz" "$RAW" && tar xzf "$T/a.tgz" -C "$T" --strip-components=1 || { echo "Could not download the workflows from GitHub. Run this again."; exit 1; }
[ -n "$W" ] && [ -f "$T/$W/models.txt" ] || { echo "Pick a workflow by adding its name at the end. The choices are:"; cd "$T" && ls -d [0-9]*/ | tr -d /; exit 1; }

echo "1 of 3: the workflow"
mkdir -p "$C/user/default/workflows"
cp "$T/$W/"*.json "$C/user/default/workflows/" || exit 1
P=$(pgrep -f 'main.py' | head -1); PY=$(tr '\0' '\n' < /proc/$P/cmdline 2>/dev/null | head -1)
# ComfyUI's own Python: look its name up on ComfyUI's path, not the terminal's
PY=$(PATH="$(tr '\0' '\n' < /proc/$P/environ 2>/dev/null | sed -n 's/^PATH=//p'):$PATH" command -v "${PY:-python3}" || echo python3)
if [ -f "$T/$W/nodes.txt" ]; then
  while read -r url; do
    [ -n "$url" ] || continue
    d="$C/custom_nodes/$(basename "$url")"
    [ -d "$d" ] || git clone -q --depth 1 "$url" "$d" || { echo "Could not download $url"; exit 1; }
    [ ! -f "$d/requirements.txt" ] || "${PY:-python3}" -m pip install -q -r "$d/requirements.txt" || { echo "Could not set up $(basename "$url")"; exit 1; }
  done < "$T/$W/nodes.txt"
fi
if [ -f "$T/$W/code.txt" ]; then   # this workflow needs a test version of ComfyUI (pinned). Fine on a pod you delete afterwards.
  echo "  switching this pod to the ComfyUI version this workflow needs"
  wget -q -O "$T/c.tgz" "$(head -1 "$T/$W/code.txt" | tr -d '\r')" && tar xzf "$T/c.tgz" -C "$C" --strip-components=1 || { echo "Could not download that ComfyUI version. Run this again."; exit 1; }
  "${PY:-python3}" -m pip install -q -r "$C/requirements.txt" || { echo "Could not set up that ComfyUI version. Run this again."; exit 1; }
fi

echo "2 of 3: the model files. This takes a few minutes"
get() {   # folder, address. Downloads to a .part file first, so a half file never looks finished.
  f="$M/$1/$(basename "$2")"; mkdir -p "$M/$1"
  if [ -s "$f" ]; then echo "  have  $(basename "$f")"; return; fi
  for i in $(seq 20); do   # slower than 5 MB a second for 20 seconds: reconnect and carry on from there
    curl -sfL -C - --connect-timeout 20 --speed-limit 5000000 --speed-time 20 -o "$f.part" "$2" && break; sleep 2
  done
  wget -q -c -O "$f.part" "$2" && mv "$f.part" "$f" && echo "  done  $(basename "$f")" || echo "  FAILED $(basename "$f")"
}
while read -r folder url; do [ -n "$url" ] && get "$folder" "$url" & done < "$T/$W/models.txt"
wait
while read -r folder url; do
  [ -z "$url" ] || [ -s "$M/$folder/$(basename "$url")" ] || { echo "Some files did not finish. Run this again."; exit 1; }
done < "$T/$W/models.txt"

echo "3 of 3: restarting ComfyUI"
if [ -n "$P" ]; then
  D=$(readlink /proc/$P/cwd); mapfile -d '' A < /proc/$P/cmdline; mapfile -d '' V < /proc/$P/environ
  kill $P; sleep 8
  pgrep -f 'main.py' >/dev/null || (cd "$D" && nohup env "${V[@]}" "${A[@]}" > /comfy_restart.log 2>&1 &) </dev/null >/dev/null 2>&1
fi
echo "ALL DONE. Wait one minute, then refresh ComfyUI in your browser."
