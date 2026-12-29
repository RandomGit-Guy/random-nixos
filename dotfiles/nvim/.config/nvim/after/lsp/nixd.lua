return {
  settings = {
    nixd = {
      nixpkgs = {
        expr = "import <nixpkgs> { }",
      },
      formatting = {
        command = { "/run/current-system/sw/bin/nixfmt" },
      },
      options = {
        nixos = {
          expr = '(builtins.getFlake "/home/randomguy/random-nixos").nixosConfigurations.default.options',
        },
        home_manager = {
          expr = '(builtins.getFlake "/home/randomguy/random-nixos").homeConfigurations."default".options',
        },
      },
    },
  },
}

