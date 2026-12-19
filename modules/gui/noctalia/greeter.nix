{
  module =
    { user, ... }:
    {
      services.displayManager = {
        noctalia-greeter = {
          enable = true;
          passwordlessSyncUsers = [ user ];
          settings = {
            session.default = "umbriel";
            user.default = user;
            appearance = {
              password_style = "random";
              # Noctalia handles scheme so hidden
              scheme_selector_position = "hidden";
            };
            idle.timeout = 120;
          };
        };
      };
    };
}
