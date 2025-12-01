{stdenv}: let
  # Prebuilt u-boot for orangepi-5pro
  u_boot_bin = ./linux-u-boot-legacy-orangepi-5pro/u-boot.bin;
in
  stdenv.mkDerivation {
    pname = "u-boot-prebuilt";
    version = "unstable-2023-07-02";

    buildCommand = ''
      install -Dm444 ${u_boot_bin} $out/u-boot.bin
    '';
  }
