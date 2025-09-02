with import <nixpkgs> {};
mkShell {
  packages = let
    python = python3.withPackages (ps: with ps; [
      construct
      construct-classes
      construct-typing
      ahocorapy
    ]);
  in [
    python
  ];
}
