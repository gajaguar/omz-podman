if (( ! $+commands[podman] )); then
  return
fi

# Autoload the completion until compinit finds the generated file.
if [[ ! -f "$ZSH_CACHE_DIR/completions/_podman" ]]; then
  typeset -g -A _comps
  autoload -Uz _podman
  _comps[podman]=_podman
fi

zmodload -F zsh/files b:zf_mv
() {
  local TMPPREFIX="$ZSH_CACHE_DIR/completions/._podman"
  zf_mv -f -- =( podman completion zsh 2> /dev/null ) "$ZSH_CACHE_DIR/completions/_podman"
} &|

# top-level
alias pps='podman ps'
alias ppsa='podman ps --all'
alias ppsf='podman ps --format "{{.Names}} {{.Status}}"'
alias ppsfa='podman ps --all --format "{{.Names}} {{.Status}}"'
alias ppsq='podman ps --quiet'
alias ppsqa='podman ps --all --quiet'
alias pbuild='podman build'
alias ppull='podman pull'
alias ppush='podman push'
alias plogs='podman logs'
alias pexec='podman exec'
alias prun='podman run'
alias prit='podman run --interactive --tty'
alias pxit='podman exec --interactive --tty'
alias ptop='podman top'

# container
alias pcls='podman container ls'
alias pclsa='podman container ls --all'
alias pcinspect='podman container inspect'
alias pccreate='podman container create'
alias pcstart='podman container start'
alias pcstop='podman container stop'
alias pcstopa='podman container stop --all'
alias pcrestart='podman container restart'
alias pckill='podman container kill'
alias pcrma='podman container rm --all'
alias pcrm='podman container rm'
alias 'pcrm!'='podman container rm --force'
alias pcprune='podman container prune'
alias 'pcprune!'='podman container prune --force'

# image
alias pils='podman image ls'
alias pilsa='podman image ls --all'
alias piinspect='podman image inspect'
alias pibuild='podman image build'
alias pipull='podman image pull'
alias pipush='podman image push'
alias pitag='podman image tag'
alias pirm='podman image rm'
alias 'pirm!'='podman image rm --force'
alias piprune='podman image prune'
alias 'piprune!'='podman image prune --force'
alias piprunea='podman image prune --all'

# volume
alias pvls='podman volume ls'
alias pvinspect='podman volume inspect'
alias pvolumecreate='podman volume create'
alias pvrm='podman volume rm'
alias 'pvrm!'='podman volume rm --force'
alias pvprune='podman volume prune'
alias 'pvprune!'='podman volume prune --force'

# network
alias pnls='podman network ls'
alias pninspect='podman network inspect'
alias pncreate='podman network create'
alias pnconnect='podman network connect'
alias pndisconnect='podman network disconnect'
alias pnrm='podman network rm'
alias 'pnrm!'='podman network rm --force'
alias pnprune='podman network prune'
alias 'pnprune!'='podman network prune --force'

# system
alias psdf='podman system df'
alias psinfo='podman system info'
alias psprune='podman system prune'
alias 'psprune!'='podman system prune --force'

# machine
alias pmls='podman machine ls'
alias pminspect='podman machine inspect'
alias pminit='podman machine init'
alias pmachineset='podman machine set'
alias pmstart='podman machine start'
alias pmstop='podman machine stop'
alias pmssh='podman machine ssh'
alias pmrm='podman machine rm'
alias 'pmrm!'='podman machine rm --force'

# kube
alias pkplay='podman kube play'
alias pkdown='podman kube down'
alias pkgenerate='podman kube generate'

# pod
alias ppodls='podman pod ls'
alias ppodinspect='podman pod inspect'
alias ppodcreate='podman pod create'
alias ppodstart='podman pod start'
alias ppodstop='podman pod stop'
alias ppodrestart='podman pod restart'
alias ppodlogs='podman pod logs'
alias ppodrm='podman pod rm'
alias 'ppodrm!'='podman pod rm --force'
alias ppodprune='podman pod prune'
alias 'ppodprune!'='podman pod prune --force'

# compose
alias pcoup='podman compose up'
alias pcoupd='podman compose up --detach'
alias pcodown='podman compose down'
alias pcologs='podman compose logs'
alias pcops='podman compose ps'
alias pcobuild='podman compose build'
alias pcorestart='podman compose restart'
alias pcorun='podman compose run --rm'
