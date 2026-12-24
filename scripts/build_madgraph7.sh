#!/bin/bash
# Installs MadGraph7 (the successor of MadGraph5_aMC@NLO: tree-level and NLO event
# generation with vectorised CPU and GPU matrix elements and MadNIS neural importance
# sampling; github.com/MadGraphTeam/MadGraph7) inside the active conda environment.
#
# The release tarball is unpacked into $CONDA_PREFIX/opt/madgraph7 and set up to use
# the environment's LHAPDF. The installer also adds:
#   - MadSpace, MadGraph7's phase-space library (prebuilt from PyPI; built from
#     source if that fails), so the first run does not have to build it;
#   - the default LO PDF set, NNPDF40_lo_as_01180, so the first pp run works offline;
#   - MadBoard, the web dashboard (pip package 'madboard');
#   - the command 'mg7', which starts MadGraph7 from any folder.
#
#   bash scripts/build_madgraph7.sh            install (skips if already installed)
#   bash scripts/build_madgraph7.sh --rebuild  delete and reinstall
#
# Environment variables:
#   MG7_VERSION   release to install (default: 1.0.0)

set -eo pipefail

MG7_VERSION="${MG7_VERSION:-1.0.0}"
MG7_PDF="NNPDF40_lo_as_01180"
REBUILD=0
[ "${1:-}" = "--rebuild" ] && REBUILD=1

if [ -z "${CONDA_PREFIX:-}" ] || [ "${CONDA_DEFAULT_ENV:-base}" = "base" ]; then
    echo "Activate the HEP environment first:  conda activate hep"
    exit 1
fi

P="$CONDA_PREFIX"
DIR="$P/opt/madgraph7"
STAMP="$DIR/.built"

if [ -f "$STAMP" ] && [ "$REBUILD" = 0 ]; then
    echo "MadGraph7 already installed in $DIR ($(cat "$STAMP")). Use --rebuild to redo it."
    exit 0
fi

for tool in python curl tar lhapdf-config gfortran g++ make perl; do
    command -v "$tool" >/dev/null || { echo "Missing $tool. Run 'bash install.sh' to update the environment."; exit 1; }
done

step() { printf '\n--- MadGraph7: %s ---\n' "$*"; }

rm -rf "$DIR"
mkdir -p "$DIR"

# --- 1. Release tarball --------------------------------------------------------
step "downloading release v$MG7_VERSION"
URL="https://github.com/MadGraphTeam/MadGraph7/releases/download/v$MG7_VERSION/MG7_v$MG7_VERSION.tar.gz"
TMP="$(mktemp -d)"
ok=0
for attempt in 1 2 3; do
    if curl -fL --retry 3 -o "$TMP/mg7.tar.gz" "$URL"; then ok=1; break; fi
    echo "Download attempt $attempt failed; retrying in 15 s..."
    sleep 15
done
[ "$ok" = 1 ] || { echo "ERROR: could not download $URL"; exit 1; }
tar -xzf "$TMP/mg7.tar.gz" -C "$DIR" --strip-components=1
rm -rf "$TMP"
[ -x "$DIR/bin/madgraph" ] || { echo "ERROR: the tarball has no bin/madgraph."; exit 1; }

# --- 2. MadSpace -----------------------------------------------------------------
# 'install madspace' also writes input/mg7_configuration.txt on this first start.
step "installing MadSpace (phase-space library)"
CMD="$(mktemp)"
echo "install madspace --bin" > "$CMD"
if ! (cd "$DIR" && ./bin/madgraph "$CMD" < /dev/null) || ! ls "$DIR"/madspace/install/madspace >/dev/null 2>&1; then
    echo "The prebuilt MadSpace did not install; building it from source (a few minutes)."
    echo "install madspace --source" > "$CMD"
    (cd "$DIR" && ./bin/madgraph "$CMD" < /dev/null)
fi
rm -f "$CMD"
ls "$DIR"/madspace/install/madspace >/dev/null 2>&1 || { echo "ERROR: MadSpace was not installed."; exit 1; }

# --- 3. Configuration ------------------------------------------------------------
# Use the environment's LHAPDF and never try to open a web browser (WSL has none).
CONF="$DIR/input/mg7_configuration.txt"
[ -f "$CONF" ] || cp "$DIR/input/.mg7_configuration_default.txt" "$CONF"
setconf() {
    if grep -qE "^#? *$1 *=" "$CONF"; then
        sed -i -E "s|^#? *$1 *=.*|$1 = $2|" "$CONF"
    else
        echo "$1 = $2" >> "$CONF"
    fi
}
setconf lhapdf_py3 "$P/bin/lhapdf-config"
setconf automatic_html_opening False

# --- 4. Default PDF set ------------------------------------------------------------
PDFDIR="$(lhapdf-config --datadir)"
if [ -d "$PDFDIR/$MG7_PDF" ]; then
    echo "PDF set $MG7_PDF already installed."
else
    step "downloading PDF set $MG7_PDF"
    ok=0
    for attempt in 1 2 3; do
        if curl -fL --retry 3 "https://lhapdfsets.web.cern.ch/lhapdfsets/current/$MG7_PDF.tar.gz" \
               | tar -xz -C "$PDFDIR"; then ok=1; break; fi
        rm -rf "${PDFDIR:?}/$MG7_PDF"
        echo "Download attempt $attempt failed; retrying in 15 s..."
        sleep 15
    done
    # Not fatal: MadGraph7 downloads the set itself on the first pp run.
    [ "$ok" = 1 ] || echo "WARNING: could not download $MG7_PDF; MadGraph7 will try again on the first pp run."
fi

# --- 5. MadBoard and the mg7 command ------------------------------------------------
step "installing MadBoard (web dashboard)"
python -m pip install -U madboard

cat > "$P/bin/mg7" <<EOF
#!/bin/bash
# Starts MadGraph7 ($DIR). Output folders are created in the current folder.
exec "$DIR/bin/madgraph" "\$@"
EOF
chmod +x "$P/bin/mg7"

mkdir -p "$P/etc/conda/activate.d" "$P/etc/conda/deactivate.d"
echo "export MG7_DIR=\"$DIR\"" > "$P/etc/conda/activate.d/madgraph7.sh"
echo "unset MG7_DIR" > "$P/etc/conda/deactivate.d/madgraph7.sh"

# --- 6. Test ------------------------------------------------------------------------
step "testing (e+ e- > mu+ mu- at 1 TeV, 1000 events)"
T="$(mktemp -d)"
printf 'set automatic_html_opening False\ngenerate e+ e- > mu+ mu-\noutput eemumu\nlaunch eemumu\nset nevents 1000\n' > "$T/cmd.txt"
(cd "$T" && "$P/bin/mg7" cmd.txt < /dev/null > log 2>&1) || { tail -n 30 "$T/log"; echo "ERROR: the MadGraph7 test run failed."; exit 1; }
XS="$(grep -o 'Original cross-section: [0-9.eE+-]*' "$T/log" | awk '{print $3}')"
rm -rf "$T"
[ -n "$XS" ] || { echo "ERROR: the MadGraph7 test run gave no cross section."; exit 1; }
echo "e+ e- > mu+ mu- cross section: $XS pb"

echo "v$MG7_VERSION, installed $(date +%F)" > "$STAMP"
echo "MadGraph7 v$MG7_VERSION installed in $DIR. Start it with: mg7"
