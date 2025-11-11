{
  pkgs,
  lib,
  config,
  ...
}:
{
  # https://devenv.sh/packages/

  # https://devenv.sh/languages/
  languages = {
    python = {
      enable = true;
         venv = {
          enable = true;
          requirements = ./requirements.txt;
         };
        uv = {
          enable = true;
          # sync.enable = true;
        };
    };  
    javascript = {
      enable = true;
      yarn = {
        enable = true;
        install.enable = true;
      };
    };
  };

  env.GREET = "This environment uses uv venv and sets up a default jupyerlab kernel";


  # https://devenv.sh/scripts/
  scripts.jupyter-env-setup.exec = ''
    echo hello from $GREET
    # uv add --dev ipykernel
    # uv run ipython kernel install --user --env VIRTUAL_ENV $(pwd)/.venv --name=uv-kernel-jupyterlab
    # uv run --with jupyter jupyter lab &
  '';

  # https://devenv.sh/basics/
  enterShell = ''
    jupyter-env-setup
  '';


 packages = with pkgs; [
    git
    # Python packages
    # (python3.withPackages (ps: with ps; [

    # ]))
  ];


  # See full reference at https://devenv.sh/reference/options/
}
