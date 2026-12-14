{
  writeShellApplication,
  curl,
  coreutils,
  gnutar,
  gnused,
  gnugrep,
}:
writeShellApplication {
  name = "update-ge-proton";
  runtimeInputs = [
    curl
    coreutils
    gnutar
    gnused
    gnugrep
  ];

  text = ''
    repo=GloriousEggroll/proton-ge-custom
    compat_dir="''${STEAM_COMPAT_DIR:-$HOME/.steam/steam/compatibilitytools.d}"
    target="$compat_dir/GE-Proton-Latest"

    tag=$(curl -fsSLI --retry 3 -o /dev/null -w '%{url_effective}' "https://github.com/$repo/releases/latest")
    tag=''${tag##*/}
    [[ $tag == GE-Proton* ]] || { echo "Unexpected tag: $tag" >&2; exit 1; }

    if [[ -f $target/.ge-proton-version && $(<"$target/.ge-proton-version") == "$tag" ]]; then
      echo "$tag is already installed."
      exit 0
    fi

    mkdir -p "$compat_dir"
    tmp=$(mktemp -d "$compat_dir/.ge-proton.XXXXXX")
    trap 'rm -rf "$tmp"' EXIT
    cd "$tmp"

    base="https://github.com/$repo/releases/download/$tag"
    curl -fsSL --retry 3 -O "$base/$tag-x86_64.tar.gz" -O "$base/$tag-x86_64.sha512sum"
    sha512sum -c "$tag-x86_64.sha512sum"
    tar -xzf "$tag-x86_64.tar.gz"

    dir="$tag-x86_64"
    vdf="$dir/compatibilitytool.vdf"
    sed -Ei \
      -e 's/^(\s*)"GE-Proton[^"]*"/\1"GE-Proton-Latest"/' \
      -e 's/("display_name"\s+)"[^"]*"/\1"GE-Proton Latest"/' \
      "$vdf"
    grep -q '"GE-Proton-Latest"' "$vdf"
    echo "$tag" > "$dir/.ge-proton-version"

    rm -f "$target/.ge-proton-version"
    rm -rf "$target"
    mv -T "$dir" "$target"

    echo "Installed $tag as GE-Proton Latest. Restart Steam to use it."
  '';
}
