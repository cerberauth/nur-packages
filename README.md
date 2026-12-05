# nur-packages

[CerberAuth](https://www.cerberauth.com) Nix packages, published automatically by GoReleaser on each release.

## Usage

Run a package without installing it:

```sh
nix-shell -p '(import (builtins.fetchTarball "https://github.com/cerberauth/nur-packages/archive/main.tar.gz") {}).vulnapi'
```

Or add the repository to your configuration:

```nix
let
  cerberauth = import (builtins.fetchTarball "https://github.com/cerberauth/nur-packages/archive/main.tar.gz") { inherit pkgs; };
in
{
  environment.systemPackages = [ cerberauth.vulnapi ];
}
```

## Packages

cache-detective, iamigrate, jwtop, openapi-oathkeeper, pashly, proxyaudit, stubidp, vulnapi
