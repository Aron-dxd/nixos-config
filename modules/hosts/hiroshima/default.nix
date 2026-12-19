{
  hosts = [ "hiroshima" ];

  module = { inputs, ... }: {
    imports = [ inputs.nixos-hardware.nixosModules.dell-vostro-5501-nvidia ];
    prefs = {
      hostname = "hiroshima";
      user = "aron";
      systemVersion = "26.11";
      homeVersion = "26.11";
    };

    zramSwap.memoryPercent = 100;

    # Boot entry that disables GPU
    # hardware.nvidia.primeBatterySaverSpecialisation = true;
  };
}
