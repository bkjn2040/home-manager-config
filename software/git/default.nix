{ ... }:

{
  programs.git = {
    enable = true;

    settings = {
      user.email = "bkjn415@gmail.com";
      user.name = "bkjn2040";

      init.defaultBranch = "main";
      pull.rebase = false;
    };
  };
}
