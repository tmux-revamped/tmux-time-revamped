# shellcheck shell=bash

_time_revamped_reply() {
  local words
  words=$(compgen "$@") || :
  IFS=$'\n' read -r -d '' -a COMPREPLY <<<"${words}" || :
}

_time_revamped() {
  local cur prev
  cur="${COMP_WORDS[COMP_CWORD]}"
  prev="${COMP_WORDS[COMP_CWORD - 1]}"

  case "${prev}" in
  --theme)
    _time_revamped_reply -W "kodougu catppuccin-mocha catppuccin-latte dracula nord gruvbox tokyo-night mono" -- "${cur}" || :
    return
    ;;
  status)
    _time_revamped_reply -W "datetime date clock zones local until elapsed epoch iso offset week doy dst overlap" -- "${cur}" || :
    return
    ;;
  copy)
    _time_revamped_reply -W "iso epoch" -- "${cur}" || :
    return
    ;;
  --date-format)
    _time_revamped_reply -W "YMD MD DM MDY DMY hide" -- "${cur}" || :
    return
    ;;
  --time-format)
    _time_revamped_reply -W "24H 12H hide" -- "${cur}" || :
    return
    ;;
  --short-cities)
    _time_revamped_reply -W "0 1" -- "${cur}" || :
    return
    ;;
  --weekend-override | --notify)
    _time_revamped_reply -W "0 1" -- "${cur}" || :
    return
    ;;
  --local-source)
    _time_revamped_reply -W "timezone geoip" -- "${cur}" || :
    return
    ;;
  --icon-position)
    _time_revamped_reply -W "middle before" -- "${cur}" || :
    return
    ;;
  --relative-day)
    _time_revamped_reply -W "0 1" -- "${cur}" || :
    return
    ;;
  --work-hours)
    _time_revamped_reply -W "0 1" -- "${cur}" || :
    return
    ;;
  --render)
    _time_revamped_reply -W "jobs options" -- "${cur}" || :
    return
    ;;
  --menu-key | --calendar-key | --copy-key | --mark-key | --timezones | --zone-labels | --zone-separator | --local-label | --geoip-endpoint | --geoip-interval | --morning-color | --day-color | --afternoon-color | --evening-color | --night-color | --weekend-color | --sunrise-icon | --morning-icon | --day-icon | --afternoon-icon | --sunset-icon | --evening-icon | --night-icon | --weekend-icon | --reset | --work-start | --work-end | --dim-style | --primary | --primary-style | --countdown-target | --countdown-label | --countdown-done | --dst-zone | --dst-horizon | --dst-label | --overlap-label | --overlap-none | --interval | --medium | --compact)
    return
    ;;
  *) ;;
  esac

  _time_revamped_reply -W "apply list status card menu calendar copy mark toggle-format daemon doctor version help --json --theme --menu-key --calendar-key --copy-key --mark-key --date-format --time-format --timezones --short-cities --zone-labels --zone-separator --weekend-override --local-label --local-source --geoip-endpoint --geoip-interval --morning-color --day-color --afternoon-color --evening-color --night-color --weekend-color --sunrise-icon --morning-icon --day-icon --afternoon-icon --sunset-icon --evening-icon --night-icon --weekend-icon --icon-position --reset --relative-day --work-hours --work-start --work-end --dim-style --primary --primary-style --countdown-target --countdown-label --countdown-done --notify --dst-zone --dst-horizon --dst-label --overlap-label --overlap-none --render --interval --medium --compact" -- "${cur}" || :
}

complete -F _time_revamped time-revamped
