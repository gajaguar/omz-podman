#!/usr/bin/env zsh
# Fails on aliases that shadow a binary or use a podman subcommand/flag that does not exist.
ZSH_CACHE_DIR=${TMPDIR:-/tmp}/podman-plugin-check; mkdir -p $ZSH_CACHE_DIR/completions
source ${0:A:h}/podman.plugin.zsh
fail=0 n=0
for name val in ${(kv)aliases}; do
  [[ $val == podman\ * ]] || continue
  [[ $name == p* ]] || continue
  if whence -p -- $name >/dev/null; then echo "SHADOW $name -> $(whence -p $name)"; fail=1; fi
  (( n++ )); words=(${=val}); cmd=(); flags=()
  for w in ${words[2,-1]}; do [[ $w == -* ]] && flags+=$w || cmd+=$w; done
  [[ $cmd[1] == compose ]] && cmd=(compose) flags=()
  help=$(podman $cmd --help 2>&1) || { echo "BAD-CMD $name: podman $cmd"; fail=1; continue }
  for f in $flags; do [[ $help == *$f* ]] || { echo "BAD-FLAG $name: $f"; fail=1 } done
done
(( fail )) && exit 1
echo "ok: $n aliases checked"
