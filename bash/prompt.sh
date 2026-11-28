# Source in an interactive Bash 5.1+ session.
[[ $- == *i* ]] || return 0
if (( BASH_VERSINFO[0] < 5 || (BASH_VERSINFO[0] == 5 && BASH_VERSINFO[1] < 1) )); then
    printf '%s\n' 'The OPS prompt requires Bash 5.1 or newer.' >&2
    return 1
fi

__blackarch_ops_prompt() {
    local rc=$?
    local red='\[\e[38;2;176;0;0m\]'
    local ink='\[\e[38;2;48;48;48m\]'
    local reset='\[\e[0m\]'
    PS1="${red}[${ink}BLACKARCH@OPS${red}]─[${ink}\w${red}]"
    if (( rc != 0 )); then
        PS1+="─[${ink}EXIT:${rc}${red}]"
    fi
    if [[ -n ${VIRTUAL_ENV:-} ]]; then
        # Expand the name as data when Bash renders PS1 (promptvars enabled).
        PS1+="─[${ink}"'${VIRTUAL_ENV##*/}'"${red}]"
    fi
    PS1+=" ⇉ ${reset}"
    return "$rc"
}

# Capture the command status before existing prompt hooks run.
if [[ ${PROMPT_COMMAND[0]-} != __blackarch_ops_prompt ]]; then
    PROMPT_COMMAND=(__blackarch_ops_prompt "${PROMPT_COMMAND[@]}")
fi
