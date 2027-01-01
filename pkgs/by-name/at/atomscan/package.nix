{
  lib,
  pkg-config,
  zstd,
  aws-lc,
  sqlite,
  fetchFromGitHub,
  rustPlatform,
}:
rustPlatform.buildRustPackage {
  pname = "atomscan";
  version = "3.4.2";

  src = fetchFromGitHub {
    owner = "atomdrift-project";
    repo = "scan";
    rev = "67666764b90c8f2f0a7500e50fec7785258efc3d";
    hash = "sha256-H/cdrYmCMSW84R/oS4fDSzUMeO5/JNVCWNPDqd68bp8=";
  };

  cargoHash = "sha256-19I8r8Rpjiz7RqTlR11gappwvPO+bHMfwJTrmWVAK/s=";

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ zstd aws-lc sqlite ];

  postConfigure = ''
    unset JEMALLOC_OVERRIDE
  '';

  cargoTestFlags = [
    "--"
    "--skip" "cache_sweep"
    "--skip" "fetched_archive_payload_hunts_download_intent_members_for_next_hop"
    "--skip" "a_page_is_followed_as_an_iphone_to_its_last_stage"
    "--skip" "browser_delivery_follows_references_by_default"
    "--skip" "go_module_purl_download_reaches_model_json_with_its_type"
    "--skip" "package_download_types_reach_model_json"
  ];

  meta = {
    description = "0-day malware detection for binaries, source & scripts (that doesn't suck)";
    mainProgram = "atomscan";
    license = lib.licenses.asl20;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [
      dawoox
    ];
  };
}
