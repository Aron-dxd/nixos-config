{
  module =
    {
      config,
      lib,
      pkgs,
      inputs,
      ...
    }:
    {
      options.fonts = {
        regular = lib.mkOption {
          type = lib.types.str;
          default = "Montserrat";
          description = "Font for normal text";
        };
        mono = lib.mkOption {
          type = lib.types.str;
          default = "Maple Mono NF";
          description = "Font for monospace text";
        };
      };

      config.fonts = {
        enableDefaultPackages = true;
        packages = with pkgs; [
          maple-mono.NF
          noto-fonts
          noto-fonts-color-emoji
          (google-fonts.override { fonts = [ "Montserrat" ]; })
        ];

        fontconfig = {
          defaultFonts = {
            sansSerif = [ config.fonts.regular ];
            monospace = [ config.fonts.mono ];
            emoji = [ "Noto Color Emoji" ];
          };

          localConf = ''
            <?xml version="1.0"?>
            <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
            <fontconfig>
              <match target="font">
                <test name="family" compare="eq">
                  <string>${config.fonts.mono}</string>
                </test>
                <edit name="fontfeatures" mode="append">
                  <string>cv01</string>
                </edit>
              </match>
            </fontconfig>
          '';
        };
      };
    };
}
