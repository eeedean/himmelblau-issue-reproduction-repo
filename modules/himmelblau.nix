{
  config,
  lib,
  pkgs,
  inputs,
  ...
}: {
  imports = [inputs.himmelblau.nixosModules.himmelblau];
  environment.systemPackages = [ inputs.himmelblau.packages.x86_64-linux.himmelblau-desktop ];
  services.himmelblau = {
    enable = true;
    settings = {
      domains = ["mycorp.example"];
      tenant_id = "my-tenant-id";
      # pam_allow_groups = [ "ENTRA-GROUP-GUID-HERE" ];
      local_groups = ["wheel" "docker"];
      apply_policy = true;
      home_attr = "CN";
      home_alias = "CN";
      debug = true;
    };
  };
}
