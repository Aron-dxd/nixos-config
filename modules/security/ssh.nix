{
  module =
    { ... }:
    {
      services.openssh = {
        enable = true;
        settings = {
          PasswordAuthentication = false;
          KbdInteractiveAuthentication = false;
        };
      };

      programs.ssh.startAgent = true;
      # disable gnome from claiming the auth sock
      services.gnome.gcr-ssh-agent.enable = false;

      hm.programs.ssh = {
        enable = true;
        enableDefaultConfig = false;
        settings."*" = {
          AddKeysToAgent = "yes";
        };
      };

      persist = {
        root.dirs = [ "/etc/ssh" ];
        home.dirs = [
          ".ssh"
        ];
      };
    };
}
