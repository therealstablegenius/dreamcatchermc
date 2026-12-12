#!/usr/bin/env bash
# Read-only checks. Run as the user who installed DreamBook.
set -u
failures=0
check() {
  local label=$1
  shift
  if "$@" >/dev/null 2>&1; then echo "PASS  $label"; else echo "CHECK $label"; failures=$((failures+1)); fi
}
for unit in ollama.service dreambook-ollama.timer; do
  check "$unit enabled" systemctl is-enabled --quiet "$unit"
  check "$unit active" systemctl is-active --quiet "$unit"
done
for unit in DreamBookBridge.service DreamBookTunnel.service dreambook-model.timer; do
  check "$unit enabled" systemctl --user is-enabled --quiet "$unit"
  check "$unit active" systemctl --user is-active --quiet "$unit"
done
check 'Startup before login' test "$(loginctl show-user "$(id -un)" -p Linger --value 2>/dev/null)" = yes
check 'Local Ollama model installed' python3 -c 'import json,urllib.request; assert any(m["name"]=="llama3.2:3b" for m in json.load(urllib.request.urlopen("http://127.0.0.1:11434/api/tags",timeout=6))["models"])'
check 'Local DreamBook inference' python3 -c 'import json,pathlib,urllib.request; token=json.loads((pathlib.Path.home()/".dreambook-host/state.json").read_text())["bridge"]; req=urllib.request.Request("http://127.0.0.1:8877/intent",data=b"{\"question\":\"How many riders are ready?\"}",headers={"Authorization":"Bearer "+token,"Content-Type":"application/json"}); assert json.load(urllib.request.urlopen(req,timeout=35))["intent"]=="ready"'
exit "$((failures>0))"
