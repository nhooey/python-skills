{
  description = "python-hygiene-functional-style: Agent skill — write Python in pure functional style, at the library tier the user chooses";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    agent-skills-nix = {
      url = "github:nhooey/agent-skills-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, agent-skills-nix, ... }:
    agent-skills-nix.lib.mkSkillFlake {
      inherit nixpkgs;
      source = import ../../source.nix;
      skillName = "python-hygiene-functional-style";
      description = "Write Python in pure functional style, at the library tier the user chooses (standard library, toolz, or pyrsistent)";
      src = ./.;
      extraDirs = [
        "harness"
        "model-tiers"
      ];
    };
}
