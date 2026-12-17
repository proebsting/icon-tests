#  lib/adapter.sh -- what the three run scripts share.  They set root to
#  the directory of this repository and read this file.

#  load_adapter NAME: read the adapter NAME, which is one in impl/ or a
#  path.  It sets IMPL and CONFIG and defines build, and perhaps library
#  (see README.md, "Testing an implementation").
load_adapter() {
    case $1 in
    */*) adapter=$(cd "$(dirname "$1")" 2>/dev/null && pwd)/$(basename "$1");;
    *) adapter=$root/impl/$1;;
    esac
    [ -f "$adapter" ] || { echo "$0: no adapter $1" >&2; exit 2; }
    IMPL=
    CONFIG=default
    library() { :; }
    . "$adapter"
    [ -n "$IMPL" ] || { echo "$0: $adapter does not set IMPL" >&2; exit 2; }
}

#  modules PROGRAM FROM DIR: put in DIR the files that PROGRAM's lines
#  "#= library SRC DEST" and "#= file SRC DEST" name (SRC under FROM,
#  DEST under DIR).  Those of "#= library" are modules, and each is
#  prepared for linking by the adapter; those of "#= file" are data,
#  and are only copied.
modules() {
    sed -n -e 's/^#= library  */library /p' -e 's/^#= file  */file /p' "$1" >"$3/modules.txt"
    while read -r kind src dest; do
        mkdir -p "$3/$(dirname "$dest")" &&
            cp "$2/$src" "$3/$dest" || return 1
        [ "$kind" = library ] || continue
        (cd "$3/$(dirname "$dest")" && library "$(basename "$dest")" </dev/null) || return 1
    done <"$3/modules.txt"
}
