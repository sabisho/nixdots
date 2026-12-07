{pkgs}:
pkgs.writeShellApplication {
  name = "papirus-recolor";

  runtimeInputs = with pkgs; [
    coreutils
    findutils
    gawk
    gnused
    gtk3
  ];

  text = ''
    COLOR_FILE="''${XDG_CONFIG_HOME:-$HOME/.config}/noctalia/papirus-colors"
    [[ -f "$COLOR_FILE" ]] || exit 0

    mapfile -t lines < "$COLOR_FILE"
    FRONT="''${lines[0]//[[:space:]]/}"
    EMBLEM="''${lines[1]//[[:space:]]/}"

    [[ "$FRONT" =~ ^#[0-9a-fA-F]{6}$ ]] || exit 0
    [[ "$EMBLEM" =~ ^#[0-9a-fA-F]{6}$ ]] || exit 0

    # Darken FRONT by 20% for the folder back tab (#4877b1 -> BACK)
    BACK=$(awk -v hex="''${FRONT#\#}" 'BEGIN {
      r = int(strtonum("0x" substr(hex, 1, 2)) * 0.80 + 0.5)
      g = int(strtonum("0x" substr(hex, 3, 2)) * 0.80 + 0.5)
      b = int(strtonum("0x" substr(hex, 5, 2)) * 0.80 + 0.5)
      printf "#%02x%02x%02x", r, g, b
    }')

    SRC="${pkgs.papirus-icon-theme}/share/icons/Papirus-Dark"
    [[ -e "$SRC" ]] || exit 0
    DEST="''${XDG_DATA_HOME:-$HOME/.local/share}/icons/Papirus-Dark"
    MARKER="$DEST/.noctalia-source"

    # Full copy only on first run or when the Nix store Papirus-Dark path changes.
    # Resolve ../Papirus/* symlinks so size/places dirs are real directories,
    # while preserving internal symlinks (e.g. folder.svg -> folder-blue.svg).
    if [[ ! -d "$DEST" ]] || [[ "$(cat "$MARKER" 2>/dev/null || true)" != "$SRC" ]]; then
      rm -rf "$DEST"
      mkdir -p "$DEST"
      for item in "$SRC"/*; do
        name="$(basename "$item")"
        if [[ -L "$item" ]] && [[ "$(readlink "$item")" == ../Papirus/* ]]; then
          cp -a "$(readlink -f "$item")" "$DEST/$name"
        else
          cp -a "$item" "$DEST/$name"
        fi
      done
      chmod -R u+w "$DEST"
      for p in "$DEST"/*/places; do
        if [[ -L "$p" ]] && [[ "$(readlink "$p")" == ../../Papirus/* ]]; then
          target="$(readlink -f "$SRC/''${p#"$DEST/"}")"
          rm "$p"
          cp -a "$target" "$p"
          chmod -R u+w "$p"
        fi
      done
      printf '%s\n' "$SRC" > "$MARKER"
    fi

    # Refresh pristine blue folder SVGs from the Nix store, then recolor in-place
    for pdir in "$DEST"/*/places; do
      [[ -d "$pdir" && ! -L "$pdir" ]] || continue
      rel="''${pdir#"$DEST/"}"
      [[ "$rel" == *@2x* ]] && continue
      src_pdir="$(readlink -f "$SRC/$rel")"
      find "$src_pdir" -maxdepth 1 \( -name "folder-blue*.svg" -o -name "user-blue*.svg" \) -type f -print0 \
        | xargs -0 cp -f -t "$pdir"
      chmod u+w "$pdir"/*.svg 2>/dev/null || true
    done

    find "$DEST" -path "*/places/*" \( -name "folder-blue*.svg" -o -name "user-blue*.svg" \) -type f -print0 \
      | xargs -0 -n 200 -P 4 sed -i \
          -e "s/#5294e2/$FRONT/gi" \
          -e "s/#4877b1/$BACK/gi" \
          -e "s/#1d344f/$EMBLEM/gi"

    gtk-update-icon-cache -f -t "$DEST" >/dev/null 2>&1 || true
  '';
}
