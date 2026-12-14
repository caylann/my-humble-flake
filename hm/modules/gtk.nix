{
  gtk = {
    enable = true;

    gtk3.extraConfig = {
      gtk-enable-event-sounds = false;
      gtk-enable-input-feedback-sounds = false;
      gtk-error-bell = false;
    };

    gtk4.extraConfig = {
      gtk-enable-event-sounds = false;
      gtk-enable-input-feedback-sounds = false;
      gtk-error-bell = false;
    };
  };
}
