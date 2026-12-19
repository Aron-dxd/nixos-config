{
  module =
    { user, ... }:
    {
      hm.programs.git = {
        enable = true;

        signing = {
          key = "/home/${user}/.ssh/id_ed25519.pub";
          signByDefault = true;
        };

        settings = {
          user = {
            name = "Aron Thomas";
            email = "aronthomas019+github@gmail.com";
          };
          init.defaultBranch = "main";
          gpg.format = "ssh";
        };
      };
    };
}
