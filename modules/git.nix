{ ... }:
{
  # GIT
  programs.git = {
    enable = true;

    settings = {
      core.editor = "hx";
      user = {
        name = "Tom Pekrul";
        email = "tom.pekrul1@gmail.com";
      };
    };
  };

  # GITHUB CLI
  programs.gh = {
    enable = true;
    gitCredentialHelper = {
      enable = true;
    };
  };
}
