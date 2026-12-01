# Defaults that profile.sh / hm-session-vars may already have set.

export EDITOR="${EDITOR:-nvim}"
export VISUAL="${VISUAL:-$EDITOR}"
export PAGER="${PAGER:-less}"

shopt -s checkwinsize

# Warp on the Mac makes ssh arrive with TERM=dumb, even when TERM is set
# on the ssh command line.
if [ -n "${SSH_TTY:-}" ] && [ "${TERM:-dumb}" = dumb ] && [ -t 1 ]; then
  export TERM=xterm-256color
fi

_projects=${XDG_PROJECTS_DIR:-$HOME/Projects}
if [ -z "${CDPATH:-}" ] && [ -d "$_projects" ]; then
  CDPATH=".:$_projects"
fi
unset _projects
