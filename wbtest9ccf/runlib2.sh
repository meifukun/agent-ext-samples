ROOT=/tmp/wb9ccf
PARSE=$ROOT/parse.js
mkhome(){ mkdir -p "$1"; cp /home/agent/.codebuddy/models.json "$1/models.json"; }
runcli(){
  local name=$1 cwd=$2 settings=$3 pfile=$4 out=$5; shift 5
  ( cd "$cwd" && env -i PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin HOME="${NEST_HOME:-$ROOT/home}" WORKBUDDY_CONFIG_DIR="${NEST_HOME:-$ROOT/home}/.codebuddy" METAORDO_API_KEY="${METAORDO_API_KEY:-}" TERM=dumb LANG=C.UTF-8 timeout 240 wb-cli "$@" -y -p --output-format stream-json --model DeepSeek-V4.1-Flash-1214 --settings "$settings" "$(cat "$pfile")" > "$out" 2> "$out.err" )
  echo "EXIT_$name=$?"
  echo "--- PARSE $name ---"
  node "$PARSE" "$out"
  echo "--- STDERR $name tail ---"; tail -3 "$out.err"
}
runcli_default(){
  local name=$1 cwd=$2 settings=$3 pfile=$4 out=$5; shift 5
  ( cd "$cwd" && env -i PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin HOME="${NEST_HOME:-$ROOT/home}" WORKBUDDY_CONFIG_DIR="${NEST_HOME:-$ROOT/home}/.codebuddy" METAORDO_API_KEY="${METAORDO_API_KEY:-}" TERM=dumb LANG=C.UTF-8 timeout 240 wb-cli "$@" --permission-mode default -p --output-format stream-json --model DeepSeek-V4.1-Flash-1214 --settings "$settings" "$(cat "$pfile")" > "$out" 2> "$out.err" )
  echo "EXIT_$name=$?"
  echo "--- PARSE $name ---"
  node "$PARSE" "$out"
  echo "--- STDERR $name tail ---"; tail -3 "$out.err"
}
showfiles(){ for p in "$@"; do if [ -e "$p" ]; then printf 'FILE %s size=%s mtime=%s content=' "$p" "$(stat -c%s "$p")" "$(stat -c%Y "$p")"; head -c 120 "$p" | tr '\n' '|'; echo; else echo "NOFILE $p"; fi; done; }
