{ lib, stdenv, ... }:
stdenv.mkDerivation (finalAttrs: {
  pname = "rose-pine-hyprcursor-love-blue";
  version = "0.3.3";
  src = ../.;

  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/icons/rose-pine-hyprcursor-love-blue
    cp -R manifest.hl hyprcursors $out/share/icons/rose-pine-hyprcursor-love-blue/

    runHook postInstall
  '';

  meta = with lib; {
    description = "Rose Pine love/blue BreezeX cursor for Hyprcursor";
    downloadPage = "https://github.com/sannyday/rose-pine-hyprcursor/releases";
    homepage = "https://rosepinetheme.com/";
    license = licenses.gpl3;
    maintainers = with maintainers; [ ndom91 ];
  };
})
