#!/usr/bin/env zsh
# Inspired by https://github.com/wfxr/tmux-power/blob/master/tmux-power.tmux

# Colors are configured in $ZDOTDIR/theme.zsh (sourced via ~/.zshenv)

# $1: option
# $2: value
tmux_set() {
    tmux set-option -gq "$1" "$2"
}

# other choices: /
rarrow=''
larrow=''

bg=${THEME[tmux_bg]}
sep=${THEME[tmux_sep]}
rseg_fg=${THEME[tmux_rseg_fg]}

# Status options
tmux_set status-style bg=$bg
tmux_set "status-format[1]" "#[align=left,fill=$sep]#{W:#{E:window-status-format} ,#{E:window-status-current-format} }"
tmux_set status-left-length 150
tmux_set status-right-length 150

# Left status - empty (session info moved to right status)
tmux_set status-left ""

# Right status
prefix=${THEME[tmux_prefix]}
copy_mode=${THEME[tmux_copy_mode]}
regular=${THEME[tmux_session]}
session_color="#{?client_prefix,#[fg=$prefix#,bg=$prefix],}#{?pane_in_mode,#[fg=$copy_mode#,bg=$copy_mode],}"
RS="#[fg=$regular]$session_color#[bg=$bg]$larrow#[bg=$regular]$session_color#[fg=$rseg_fg]  #S "

function add_rseg() {
    RS+="#[fg=$1]$larrow#[fg=$rseg_fg,bg=$1] $2 "
}
add_rseg ${THEME[tmux_ram]} "#{ram_icon} #{ram_percentage}"
add_rseg ${THEME[tmux_cpu]} "󰻠 #{cpu_percentage}"
add_rseg ${THEME[tmux_time]} " %T"
add_rseg ${THEME[tmux_date]} " %F"
tmux_set status-right "$RS"

# Window status
tmux_set window-status-separator ""
# handles color changing of window depending whether it's the recently active one
inactive=${THEME[tmux_win_inactive]}
last=${THEME[tmux_win_last]}
win_fg=${THEME[tmux_win_fg]}
win_cur_bg=${THEME[tmux_win_cur_bg]}
win_cur_fg=${THEME[tmux_win_cur_fg]}
window_color="#{?window_last_flag,#[fg=$last#,bg=$last],#[fg=$inactive#,bg=$inactive]}"
# #W needs extra quotes as it could contain spaces
window_naming="#I:#($XDG_CONFIG_HOME/tmux/name_window.sh #{pane_pid} #{pane_tty} #{pane_current_path} #{pane_id} '#W')"
tmux_set window-status-format "$window_color#[fg=$sep]$rarrow#[fg=$win_fg] $window_naming $window_color#[bg=$sep]$rarrow"
tmux_set window-status-current-format "#[fg=$sep,bg=$win_cur_bg]$rarrow#[fg=$win_cur_fg,bold] $window_naming #[fg=$win_cur_bg,bg=$sep,nobold]$rarrow"

tmux_set pane-border-style "fg=${THEME[tmux_pane_border]},bg=default"
tmux_set pane-active-border-style "fg=${THEME[tmux_pane_border]},bg=default"

tmux_set message-style "fg=${THEME[tmux_msg_fg]},bg=${THEME[tmux_msg_bg]}"
tmux_set message-command-style "fg=${THEME[tmux_msg_cmd_fg]},bg=${THEME[tmux_msg_bg]}"  # only used when you go into vim command line - practically never

tmux_set mode-style "bg=${THEME[tmux_mode_bg]}"  # Copy mode highlight
