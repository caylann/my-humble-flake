{
  programs.cmus = {
    enable = true;
    extraConfig = ''
            
      # Default window text & background
      set color_win_fg=255
      set color_win_bg=default
      
      # Command line & messages
      set color_cmdline_bg=default
      set color_cmdline_fg=255
      set color_error=102
      set color_info=250
      
      # Separators & headers
      set color_separator=241
      set color_win_title_bg=235
      set color_win_title_fg=188
      
      # Bottom status & title lines
      set color_titleline_bg=233
      set color_titleline_fg=252
      set color_statusline_bg=233
      set color_statusline_fg=247
      
      # Currently playing track
      set color_win_cur=1
      set color_win_cur_sel_bg=235
      set color_win_cur_sel_fg=231
      set color_win_inactive_cur_sel_bg=233
      set color_win_inactive_cur_sel_fg=103
      set color_win_inactive_cur_sel_fg=1
      set color_win_dir=1
      
      # Selected tracks & directories
      set color_win_sel_bg=235
      set color_win_sel_fg=255
      set color_win_inactive_sel_bg=233
      set color_win_inactive_sel_fg=247
      set color_win_dir=103
    '';
  };
}
