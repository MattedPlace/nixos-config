{
  flake.modules.homeManager.eza = {
    programs.eza = {
      enable = true;
      git = true;
      icons = "auto"; # or true/false depending on your Home Manager version
      extraOptions = [ "--group-directories-first" ];
      # Optional shell integration toggles (often enabled by default when shells are enabled)
      enableBashIntegration = true;
      enableZshIntegration = true;
      enableFishIntegration = true;
    };
  };
}
