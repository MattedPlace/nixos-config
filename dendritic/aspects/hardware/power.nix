{
  flake.modules.nixos.power = {
    services = {
      # Ensure no conflicting power managers run alongside auto-cpufreq
      power-profiles-daemon.enable = false;
      tlp.enable = false;
      upower = {
        enable = true;
        usePercentageForPolicy = true; # Required for percentage-based actions to trigger reliably
        percentageLow = 15;
        percentageCritical = 5;
        percentageAction = 3;
        allowRiskyCriticalPowerAction = true;
        criticalPowerAction = "Suspend"; # Ensure a swapfile/partition >= RAM size is configured
      };

      auto-cpufreq = {
        enable = true;
        settings = {
          battery = {
            governor = "powersave";
            energy_performance_preference = "power";
            energy_perf_bias = "power"; # Replaces deprecated cpu_energy_performance_policy
            turbo = "never";
          };
          charger = {
            governor = "performance";
            energy_performance_preference = "performance";
            energy_perf_bias = "performance";
            turbo = "auto";
          };
        };
      };
    };
  };
}
