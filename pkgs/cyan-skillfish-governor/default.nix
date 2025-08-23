{
  lib,
  rustPlatform,
  fetchFromGitHub,
  libdrm,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "cyan-skillfish-governor";
  version = "0.1.2";
  src = fetchFromGitHub {
    owner = "Magnap";
    repo = "cyan-skillfish-governor";
    tag = "v" + finalAttrs.version;
    hash = "sha256-B7rfCul+vF0Qo9nmNOIvSEeH724Zp2q4GRbm7RgyJXk=";
  };
  cargoHash = "sha256-0PdEyhDqcLVk5QFQvzHds1Aqof7qBrEFxHRFk8V9CoA=";
  buildInputs = [ libdrm ];
  meta = {
    description = "Cyan Skillfish GPU governor";
    homepage = "https://github.com/Magnap/cyan-skillfish-governor";
    license = lib.licenses.mit;
    mainProgram = "cyan-skillfish-governor";
    platforms = lib.platforms.linux;
  };
})
