# Centralized color and theme configuration.
# Sourced by my_env.zsh so that both interactive shells and non-interactive
# subshells (e.g. fzf previews, tmux-power.tmux) have access to these settings.
# See colors.zsh for the Solarized 16-color terminal palette reference.

typeset -gA SOLARIZED_LIGHT_THEME=(
  # Base theme name used to select per-tool theme files:
  # - zsh/ls_colors_${THEME[name]}.txt (generated via: vivid generate solarized_light.yml > ls_colors_solarized_light.txt)
  # - xdg_config_home/fsh/${THEME[name]}.ini
  # - zsh/atuin/themes/${THEME[name]}.toml
  # - xdg_config_home/lazygit/${THEME[name]}.yml
  name                solarized_light

  # External tool theme settings
  bat_theme           "Solarized (light)"
  nvim_colorscheme    NeoSolarized
  nvim_bg             light

  # zsh-autosuggestions
  autosuggest_fg      14

  # fzf
  fzf_fg              11
  fzf_bg              -1
  fzf_hl              1
  fzf_hl_cur          1
  fzf_bg_cur          7
  fzf_fg_cur          -1
  fzf_prompt          4
  fzf_pointer         13
  fzf_marker          13
  fzf_spinner         3
  fzf_info            3

  # fzf-tab (ANSI/256 color codes, expanded via %F{...} in fzf.zsh)
  fzf_tab_groups      "4 1 2 5 6 3 13 9 11"
  fzf_tab_default     11
  fzf_tab_single      11

  # tmux (see xdg_config_home/tmux/tmux-power.tmux)
  tmux_bg             brightwhite  # top status bar background (base3 in solarized light)
  tmux_sep            white        # window status bar fill/background and separator (base2)
  tmux_rseg_fg        brightblack  # right status segment text foreground (base03)
  tmux_prefix         red
  tmux_copy_mode      yellow
  tmux_session        green
  tmux_ram            brightred    # orange in solarized
  tmux_cpu            cyan
  tmux_time           red
  tmux_date           blue
  tmux_win_inactive   blue
  tmux_win_last       cyan
  tmux_win_fg         brightwhite
  tmux_win_cur_bg     brightwhite
  tmux_win_cur_fg     blue
  tmux_pane_border    blue
  tmux_msg_fg         blue
  tmux_msg_cmd_fg     red
  tmux_msg_bg         white
  tmux_mode_bg        white

  # Powerlevel10k (see zsh/zdotdir/.p10k.zsh)
  p10k_gap_fg             244
  p10k_os_icon_fg         232
  p10k_os_icon_bg         7
  p10k_prompt_ok_fg       76
  p10k_prompt_err_fg      196
  p10k_dir_bg             4
  p10k_dir_fg             254
  p10k_dir_shortened_fg   250
  p10k_dir_anchor_fg      255
  p10k_vcs_clean_bg       2
  p10k_vcs_modified_bg    5
  p10k_vcs_untracked_bg   2
  p10k_vcs_conflicted_bg  1
  p10k_vcs_loading_bg     7
  p10k_vcs_fg             15
  p10k_exec_time_fg       0
  p10k_exec_time_bg       3
  p10k_bg_jobs_fg         6
  p10k_bg_jobs_bg         0
  p10k_context_root_fg    1
  p10k_context_root_bg    0
  p10k_context_fg         3
  p10k_context_bg         0
  p10k_virtualenv_fg      0
  p10k_virtualenv_bg      4
  p10k_anaconda_fg        15
  p10k_anaconda_bg        13
)

# Cursor-Light Palette:
# Background:          #FCFCFC
# Background Light:    #F3F3F3
# Foreground:          #141414
# Keywords (Red):      #B31B3F
# Functions (Orange):  #DB704B
# Strings (Purple):    #9E94D5
# Types/Consts (Blue): #206595
# Comments (Gray):     #6F6F6F
# Numbers (Magenta):   #B8448B
# Properties (P-Blue): #6049B3
# Built-ins (Teal):    #6F9BA6
# Macros (Green):      #1F8A65
typeset -gA CURSOR_LIGHT_THEME=(
  name                cursor_light

  # External tool theme settings
  bat_theme           "Cursor-Light"
  nvim_colorscheme    CursorLight
  nvim_bg             light

  # zsh-autosuggestions
  autosuggest_fg      "#6F6F6F"

  # fzf
  fzf_fg              "#141414"
  fzf_bg              -1
  fzf_hl              "#B31B3F"
  fzf_hl_cur          "#B31B3F"
  fzf_bg_cur          "#F3F3F3"
  fzf_fg_cur          "#141414"
  fzf_prompt          "#206595"
  fzf_pointer         "#6049B3"
  fzf_marker          "#6049B3"
  fzf_spinner         "#DB704B"
  fzf_info            "#6F9BA6"

  # fzf-tab
  fzf_tab_groups      "#206595 #B31B3F #1F8A65 #B8448B #6F9BA6 #DB704B #6049B3 #9E94D5 #141414"
  fzf_tab_default     "#141414"
  fzf_tab_single      "#141414"

  # tmux
  tmux_bg             "#FCFCFC"
  tmux_sep            "#F3F3F3"
  tmux_rseg_fg        "#FCFCFC"
  tmux_prefix         "#B31B3F"
  tmux_copy_mode      "#6049B3"
  tmux_session        "#1F8A65"
  tmux_ram            "#DB704B"
  tmux_cpu            "#6F9BA6"
  tmux_time           "#B31B3F"
  tmux_date           "#206595"
  tmux_win_inactive   "#206595"
  tmux_win_last       "#6F9BA6"
  tmux_win_fg         "#FCFCFC"
  tmux_win_cur_bg     "#FCFCFC"
  tmux_win_cur_fg     "#206595"
  tmux_pane_border    "#206595"
  tmux_msg_fg         "#206595"
  tmux_msg_cmd_fg     "#B31B3F"
  tmux_msg_bg         "#F3F3F3"
  tmux_mode_bg        "#F3F3F3"

  # Powerlevel10k
  p10k_gap_fg             "#6F6F6F"
  p10k_os_icon_fg         "#141414"
  p10k_os_icon_bg         "#F3F3F3"
  p10k_prompt_ok_fg       "#1F8A65"
  p10k_prompt_err_fg      "#B31B3F"
  p10k_dir_bg             "#206595"
  p10k_dir_fg             "#F3F3F3"
  p10k_dir_shortened_fg   "#9E94D5"
  p10k_dir_anchor_fg      "#FCFCFC"
  p10k_vcs_clean_bg       "#1F8A65"
  p10k_vcs_modified_bg    "#B8448B"
  p10k_vcs_untracked_bg   "#1F8A65"
  p10k_vcs_conflicted_bg  "#B31B3F"
  p10k_vcs_loading_bg     "#F3F3F3"
  p10k_vcs_fg             "#FCFCFC"
  p10k_exec_time_fg       "#FCFCFC"
  p10k_exec_time_bg       "#DB704B"
  p10k_bg_jobs_fg         "#FCFCFC"
  p10k_bg_jobs_bg         "#6F9BA6"
  p10k_context_root_fg    "#FCFCFC"
  p10k_context_root_bg    "#B31B3F"
  p10k_context_fg         "#141414"
  p10k_context_bg         "#F3F3F3"
  p10k_virtualenv_fg      "#FCFCFC"
  p10k_virtualenv_bg      "#206595"
  p10k_anaconda_fg        "#FCFCFC"
  p10k_anaconda_bg        "#6049B3"
)

typeset -gA THEME=("${(@kv)CURSOR_LIGHT_THEME}")

# External tools configured via environment variables
# This is done like this just to avoid needing the dependency on vivid everywhere
# to change the ls colors theme, use vivid generate <theme>.yml > ls_colors_<theme>.txt
export LS_COLORS=$(cat ~nikud/zsh/ls_colors_${THEME[name]}.txt)
export BAT_THEME="${THEME[bat_theme]}"
export ATUIN_THEME__NAME="${THEME[name]}"
export LG_CONFIG_FILE="${XDG_CONFIG_HOME}/lazygit/config.yml,${XDG_CONFIG_HOME}/lazygit/${THEME[name]}.yml"
export NVIM_COLORSCHEME="${THEME[nvim_colorscheme]}"
export NVIM_BG="${THEME[nvim_bg]}"
