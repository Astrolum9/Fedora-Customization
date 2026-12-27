# Neon purple prompt + system info. Delete this file to go back to the default.
if [[ $- == *i* && -z $CLAUDECODE && -n $KONSOLE_VERSION ]]; then
  [ -f /usr/share/git-core/contrib/completion/git-prompt.sh ] && . /usr/share/git-core/contrib/completion/git-prompt.sh
  GIT_PS1_SHOWDIRTYSTATE=1
  __pretty_prompt() {
    local rc=$? git='' arrow='\[\e[1;35m\]'
    (( rc )) && arrow='\[\e[1;31m\]'
    if declare -F __git_ps1 >/dev/null; then __pretty_git=$(__git_ps1 '%s'); fi
    [ -n "$__pretty_git" ] && git=' \[\e[1;36m\]'$'\ue0a0'' ${__pretty_git}'
    PS1='\n\[\e[1;34m\]'$'\uf30a'' \u \[\e[1;35m\]'$'\uf07c'' \w'"$git"'\n'"$arrow"'❯\[\e[0m\] '
    return $rc
  }
  if [[ "$(declare -p PROMPT_COMMAND 2>/dev/null)" == "declare -a"* ]]; then
    PROMPT_COMMAND=(__pretty_prompt "${PROMPT_COMMAND[@]}")
  else
    PROMPT_COMMAND="__pretty_prompt${PROMPT_COMMAND:+; $PROMPT_COMMAND}"
  fi
  alias ls='ls --color=auto --group-directories-first'
  alias ll='ls -lh'
  if [[ -z $PRETTY_SHOWN ]] && command -v fastfetch >/dev/null; then
    export PRETTY_SHOWN=1
    fastfetch
  fi
fi
