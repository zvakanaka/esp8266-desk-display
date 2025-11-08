# Parse a simple "return { key = value, ... }" Lua file
lua_to_assignments() {
  local file="$1"
  if [[ -z "$file" || ! -r "$file" ]]; then
    echo "Error: file missing or not readable" >&2
    return 2
  fi

  local inside=0
  while IFS= read -r line; do
    # Strip comments and spaces
    line="${line%%--*}"
    line="${line#"${line%%[![:space:]]*}"}"
    line="${line%"${line##*[![:space:]]}"}"

    [[ -z "$line" ]] && continue

    # Detect start and end of the table
    if [[ "$line" =~ ^return[[:space:]]*\{ ]]; then
      inside=1
      # remove everything up to and including the first "{"
      line="${line#*\{}"
    fi
    [[ $inside -eq 0 ]] && continue

    # Stop when closing brace found
    if [[ "$line" =~ \} ]]; then
      line="${line%%\}*}"
      inside=0
    fi

    # Split by commas
    IFS=',' read -ra parts <<<"$line"
    for pair in "${parts[@]}"; do
      pair="${pair#"${pair%%[![:space:]]*}"}"
      pair="${pair%"${pair##*[![:space:]]}"}"
      [[ -z "$pair" ]] && continue
      # Expect "key = value"
      if [[ "$pair" =~ ^([A-Za-z_][A-Za-z0-9_]*)[[:space:]]*=[[:space:]]*(.*)$ ]]; then
        key="${BASH_REMATCH[1]}"
        val="${BASH_REMATCH[2]}"
        val="${val%%,}"
        val="${val%"${val##*[![:space:]]}"}"
        val="${val#"${val%%[![:space:]]*}"}"

        # Remove surrounding quotes if present
        if [[ "$val" =~ ^\"(.*)\"$ ]]; then
          val="${BASH_REMATCH[1]}"
        elif [[ "$val" =~ ^\'(.*)\'$ ]]; then
          val="${BASH_REMATCH[1]}"
        fi

        # Escape single quotes for Bash-safe output
        val="${val//\'/\'\"\'\"\'}"

        printf "%s='%s'\n" "$key" "$val"
      fi
    done
  done < "$file"
}

# Loads the Lua vars into current shell
load_lua_vars() {
  local file="$1"
  eval "$(lua_to_assignments "$file")"
}

