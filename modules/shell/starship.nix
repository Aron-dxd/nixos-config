{
  module =
    { ... }:
    {
      hm.programs.starship = {
        enable = true;
        settings = {
          right_format = "$cmd_duration$status";

          status = {
            disabled = false;
            symbol = "✘ ";
            format = ''[\($symbol$status\)]($style)'';
            style = "bold red";
          };

          package.disabled = true;
        };
      };
    };
}
