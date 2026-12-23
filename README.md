# hep-stack

[![install-test](https://github.com/muonldh/hep-stack/actions/workflows/install-test.yml/badge.svg)](https://github.com/muonldh/hep-stack/actions/workflows/install-test.yml)
[![extras-test](https://github.com/muonldh/hep-stack/actions/workflows/extras-test.yml/badge.svg)](https://github.com/muonldh/hep-stack/actions/workflows/extras-test.yml)

One command to install a general high energy physics software environment on Linux or Windows (WSL):
ROOT, Geant4, Pythia 8, LHAPDF, the Scikit-HEP Python analysis tools and a machine-learning stack.
Field-specific codes are optional extras you add with `--with`: the GENIE and NuWro neutrino
generators, the MadGraph7 collider event generator, Garfield++, DEVSIM, CORSIKA 8, gSeaGen, NucDeEx,
CRMC, Prometheus, MCEq, chromo, Fennel, and the OscProb, Prob3++ and NuCraft oscillation codes.

No compiling ROOT for an hour, no sudo, no editing paths by hand.

## What you get

| Software | Purpose | How it is installed |
|---|---|---|
| [ROOT](https://root.cern) | Data analysis framework, PyROOT | conda-forge package |
| [Geant4](https://geant4.web.cern.ch) + data sets | Detector simulation | conda-forge package |
| [Pythia 8](https://pythia.org) | Event generation, hadronization | conda-forge package |
| [LHAPDF 6](https://lhapdf.hepforge.org) | Parton distribution functions | conda-forge package |
| [GENIE](https://github.com/GENIE-MC/Generator) (R-3_06_02), optional | Neutrino event generator | `bash install.sh --with genie`; compiled by `scripts/build_genie.sh` |
| [OscProb](https://github.com/joaoabcoelho/OscProb) (v2.4.0), optional | Oscillation probabilities with PREM, NSI, sterile, decoherence | `bash install.sh --with oscprob`; compiled by `scripts/build_oscprob.sh` |
| [Prob3++](https://github.com/rogerwendell/Prob3plusplus) (v3r20), optional | Super-Kamiokande's oscillation probability code | `bash install.sh --with prob3pp`; compiled by `scripts/build_prob3pp.sh` |
| [CORSIKA 8](https://gitlab.iap.kit.edu/AirShowerPhysics/corsika), optional | Open-source air showers and atmospheric muons | `bash install.sh --with corsika8`; compiled by `scripts/build_corsika8.sh` |
| [gSeaGen](https://git.km3net.de/opensource/gseagen), optional | GENIE-based generator for neutrino telescopes, up to ultra-high energies | `bash install.sh --with gseagen`; adds [APFEL](https://github.com/scarrazza/apfel) 3.1.1 and builds GENIE with it |
| [NuCraft](https://arxiv.org/abs/1409.1387), optional | Atmospheric neutrino oscillation probabilities | `bash install.sh --with nucraft`; bundled in `extern/nucraft`, installed by `scripts/install_nucraft.sh` |
| [CRMC](https://doi.org/10.5281/zenodo.5270381) (2.0.1), optional | Cosmic-ray interaction models (EPOS, QGSJet, Sibyll, ...) | `bash install.sh --with crmc`; compiled by `scripts/build_crmc.sh` |
| [NuWro](https://github.com/NuWro/nuwro) (25.11), optional | Neutrino event generator | `bash install.sh --with nuwro`; compiled with [ROOTEGPythia6](https://github.com/luketpickering/ROOTEGPythia6) by `scripts/build_nuwro.sh` |
| [NucDeEx](https://github.com/SeishoAbe/NucDeEx) (v2.2.6), optional | Nuclear de-excitation after neutrino interactions and nucleon decay | `bash install.sh --with nucdeex`; compiled by `scripts/build_nucdeex.sh` |
| [Prometheus](https://github.com/Harvard-Neutrino/prometheus), optional | Neutrino telescope simulation (includes Hyperion and Olympus) | `bash install.sh --with prometheus`, together with [PROPOSAL](https://github.com/tudo-astroparticlephysics/PROPOSAL) 7.6.2, [LeptonInjector](https://github.com/icecube/LeptonInjector) and [LeptonWeighter](https://github.com/icecube/LeptonWeighter) 1.2.0 |
| [Garfield++](https://garfieldpp.docs.cern.ch/), optional | Gaseous and semiconductor detector simulation (Heed ionisation, Magboltz electron transport, signals) | `bash install.sh --with garfield`; compiled by `scripts/build_garfield.sh` |
| [MCEq](https://github.com/afedynitch/MCEq), optional | Atmospheric lepton fluxes (Matrix Cascade Equations) | `bash install.sh --with mceq` (PyPI) |
| [chromo](https://github.com/impy-project/chromo), optional | EPOS, QGSJet, Sibyll, DPMJET, Pythia and UrQMD from Python | `bash install.sh --with chromo` (PyPI) |
| [Fennel](https://github.com/MeighenBergerS/fennel) (2.1.0), optional | Cherenkov light yields of particles and showers | `bash install.sh --with fennel` (from GitHub); also added by `--with prometheus` |
| [MadGraph7](https://madgraph.org) (1.0.0), optional | Collider event generation at LO and NLO, with GPU and machine-learning (MadNIS) acceleration | `bash install.sh --with madgraph7`; release installed by `scripts/build_madgraph7.sh`, with MadSpace and [MadBoard](https://github.com/MadGraphTeam/MadBoard) |
| [DEVSIM](https://devsim.org) (2.11.2), optional | Semiconductor device (TCAD) simulation: potentials, fields and currents in silicon sensors | `bash install.sh --with devsim` (PyPI) |
| Apache Parquet (pyarrow), yaml-cpp, HDF5 (h5py), HepMC3 | Data formats | conda-forge packages |
| scikit-learn, XGBoost, PyTorch, torchvision, PyTorch Geometric, JAX | Machine learning (see below) | conda-forge packages |
| numpy, scipy, pandas, matplotlib, JupyterLab | General scientific Python | conda-forge packages |
| uproot, awkward, hist, mplhep, iminuit, vector, particle | [Scikit-HEP](https://scikit-hep.org) analysis tools | conda-forge packages |

Geant4 also includes **Geant4-DNA** (track-structure physics in water) and **NuDEX**
(neutron-capture gamma cascades). Both are part of the conda-forge Geant4 package; NuDEX's
optional data library (`G4NUDEXLIB`), which conda-forge does not ship, is downloaded by the
installer and found through `G4NUDEXLIBDATA`.

Everything lives in one conda environment called `hep`, so it cannot interfere with the rest of your system.

## Quick start

```bash
git clone https://github.com/muonldh/hep-stack.git
cd hep-stack
bash install.sh
```

The first run takes about 15 to 30 minutes and needs about 15 GB of disk space.

To add extras, name them with `--with` (several can be combined, `--with all` installs everything):

```bash
bash install.sh --with genie --with garfield
```

Groups: `--with oscillation` (OscProb, Prob3++, NuCraft) and `--with astro` (MCEq, chromo, Fennel).
Run `bash install.sh --help` for the full list.
When it finishes, open a new terminal and run:

```bash
conda activate hep
```

Your prompt now starts with `(hep)` and all the software is available. Type `conda deactivate` to leave.

If you would rather have `hep` active in every new terminal automatically, install with:

```bash
bash install.sh --auto-activate
```

## Never used Linux before? Start here

**On Windows**, you first need WSL, which runs Ubuntu inside Windows:

1. Open **PowerShell as Administrator** and run `wsl --install -d Ubuntu-24.04`
2. Restart your computer when asked.
3. Open **Ubuntu** from the Start menu and choose a username and password.
4. Inside the Ubuntu window, run `sudo apt update && sudo apt install -y git curl`
5. Continue with the Quick start above.

**On Ubuntu or another Linux distribution**, make sure `git` and `curl` are installed, then go straight to the Quick start.

A few terms you will see:

- **Terminal**: the window where you type commands.
- **conda**: a package manager that downloads ready-built scientific software. The installer sets it up for you (through [Miniforge](https://github.com/conda-forge/miniforge)) if you do not have it.
- **Environment**: an isolated set of software. `conda activate hep` switches it on.

## Check that everything works

```bash
conda activate hep
bash scripts/check_install.sh
```

Expected output:

```
  [ok]   ROOT           6.xx.xx
  [ok]   PyROOT         6.xx/xx
  [ok]   Geant4         11.x.x
  ...
12 passed, 0 failed
```

Optional extras add their own checks: with `--with all` the result is `38 passed, 0 failed`. With CORSIKA 8 installed, the check
runs a small air shower and configures its examples, which adds about a minute.

If a later `bash install.sh` updates ROOT to a new version, the installer rebuilds GENIE and the other packages compiled against ROOT automatically.

Extras you installed once stay installed: a later plain `bash install.sh` keeps them up to date without listing them again.

To confirm you can compile your own Geant4 programs, build and run Geant4's example B1:

```bash
bash scripts/test_geant4_example.sh
```

## GENIE (optional)

```bash
bash install.sh --with genie
```

After `conda activate hep`, the `GENIE` variable is set and programs such as `gevgen` and `gevgen_atmo` are on your path.
Event generation needs precomputed cross-section splines for your chosen tune. These are distributed by the GENIE
collaboration; see [genie-mc.org](http://genie-mc.org) and the GENIE Physics & User Manual.

To build a different GENIE release or enable extra features:

```bash
conda activate hep
GENIE_VERSION=R-3_06_02 GENIE_EXTRA_FLAGS="--enable-t2k" bash scripts/build_genie.sh --rebuild
```

## OscProb, Prob3++ and NuCraft (optional)

Neutrino oscillation codes. Install one, or all three with `--with oscillation`:

```bash
bash install.sh --with oscillation      # or --with oscprob / --with prob3pp / --with nucraft
```

OscProb and Prob3++ are available from Python (and C++) after `conda activate hep`.

OscProb, through PyROOT:

```python
import ROOT
ROOT.gSystem.Load("libOscProb")

p = ROOT.OscProb.PMNS_Fast()          # standard 3-flavour; also PMNS_NSI, PMNS_Sterile, ...
prem = ROOT.OscProb.PremModel()       # PREM Earth model
prem.FillPath(-1.0)                   # cos(zenith) = -1: straight up through the core
p.SetPath(prem.GetNuPath())
print(p.Prob(1, 1, 5.0))              # P(numu -> numu) at 5 GeV
```

Prob3++, through its Python wrapper:

```python
from BargerPropagator import BargerPropagator

b = BargerPropagator()
# sin^2(th12), sin^2(th13), sin^2(th23), dm21, dm_atm [eV^2], delta_cp [rad], E [GeV], sin^2 inputs, nu/anti-nu
b.SetMNS(0.307, 0.0222, 0.561, 7.49e-5, 2.534e-3, 3.8, 5.0, True, 1)
b.DefinePath(-1.0, 15.0, True)        # cos(zenith), production height [km], use PREM
b.propagate(1)
print(b.GetProb(2, 2))                # P(numu -> numu)
```

The codes use different conventions. Check these before comparing results:

| | OscProb | Prob3++ |
|---|---|---|
| Flavour index | 0 = e, 1 = mu, 2 = tau | 1 = e, 2 = mu, 3 = tau |
| Antineutrinos | `p.SetIsNuBar(True)` | negative type, e.g. `-1`, in `SetMNS` and `propagate` |
| Inverted ordering | negative `SetDm(3, ...)` | negative atmospheric splitting (see the Prob3++ README) |

To rebuild a different release: `OSCPROB_VERSION=v2.3.0 bash scripts/build_oscprob.sh --rebuild`
(the same works with `PROB3PP_VERSION` and `scripts/build_prob3pp.sh`).

### NuCraft

After `conda activate hep`, NuCraft can be imported from any folder:

```python
from NuCraft import NuCraft, EarthModel
```

NuCraft's `from numpy import *` replaces Python's built-in `bool` with `numpy.bool` under NumPy 2,
which makes its internal `assert type(vacuum) is bool` checks fail. The installer restores the
built-in `bool` directly after that import in the installed copy. Before NumPy 1.24, `numpy.bool`
was the built-in `bool` itself, so this reproduces the behaviour NuCraft was written for.
No physics code is changed and no checks are removed.

## CORSIKA 8 (optional)

CORSIKA 8 is the open-source successor of CORSIKA 7 (GPLv3, no registration needed).
It simulates cosmic-ray air showers and gives the muons and other particles arriving at an
observation level.
Install it with:

```bash
cd ~/hep-stack
bash install.sh --with corsika8
```

The first build downloads several GB (source plus interaction-model tables) and compiles
CORSIKA 8's own dependencies with Conan, so it takes one to two hours. Later runs of
`install.sh` skip it. After `conda activate hep`:

| Variable | Meaning |
|---|---|
| `CORSIKA8_DIR` | installed framework |
| `corsika_DIR` | lets your own CMake projects find CORSIKA 8 |
| `CORSIKA_DATA` | interaction-model tables read at run time |

CORSIKA 8 is a C++ framework: you write a small program that sets up the atmosphere,
primary, interaction models and observation level. The examples in
`$CONDA_PREFIX/opt/corsika8-src/examples` are the starting point:

```bash
conda activate hep
cmake -S $CONDA_PREFIX/opt/corsika8-src/examples -B ~/c8-examples
cmake --build ~/c8-examples -j4
ls ~/c8-examples/bin
```

Your own CORSIKA 8 projects find everything the same way: `find_package(corsika)` in your
`CMakeLists.txt` is enough. The installer adds a small CMake file
(`$CORSIKA8_DIR/share/hep-stack/c8_shim.cmake`, loaded automatically) that points CMake at
the dependencies CORSIKA 8 was built with and avoids a clash with the environment's Boost.

The ready-made air-shower program is `c8_air_shower`. One 1 TeV proton shower down to sea level:

```bash
$CORSIKA8_DIR/bin/c8_air_shower -Z 1 -A 1 -E 1000 -z 0 --observation-level 0 \
    --emcut 1 -s 1 -N 1 -f test1
```

The particles at ground level are in `test1/particles` (Parquet; read with `pandas.read_parquet`).

CORSIKA 8 uses its own copy of Pythia 8, which is a different version from the environment's.
The programs in `$CORSIKA8_DIR/bin` take care of this. For programs you build yourself, start
them with `env -u PYTHIA8DATA ./your_program`, or they stop with a Pythia version error.

**Known issue (CORSIKA 8 itself, commit `b2d861e`):** `--energy_range` samples energies
outside the requested range. Give a fixed energy with `-E` for each run instead, and draw the
energies from your spectrum yourself.

To build a specific release instead of the latest development version:
`CORSIKA8_VERSION=<tag> bash scripts/build_corsika8.sh --rebuild` (the build log lists recent tags).

## gSeaGen (optional)

gSeaGen is KM3NeT's event generator for neutrino telescopes. It is a GENIE application:
it links the GENIE built here (`--with gseagen` installs GENIE too) and uses GENIE for every interaction. For astrophysical
neutrinos above about 100 TeV it uses GENIE's high-energy model (HEDIS, tune
`GHE19_00b_00_000`), which needs NLO structure functions from APFEL and the
`HERAPDF15NLO_EIG` PDF set. `--with gseagen` sets all of this up:

```bash
cd ~/hep-stack
bash install.sh --with gseagen
```

It builds APFEL, rebuilds GENIE once with APFEL enabled (same version and tunes as before,
so existing GENIE results are unaffected), downloads `HERAPDF15NLO_EIG`, builds GENIE
ReWeight (R-1_04_02, which gSeaGen requires), and then builds gSeaGen. Finally it prepares
the data `GHE19_00b_00_000` needs before any spline can be made
(`scripts/prepare_genie_uhe.sh`): the NNPDF3.1 photon PDF sets, the photon
structure-function tables (`gmkphotonsf`) and the HEDIS structure-function tables
(`gmkhedissf`). This adds 10 to 60 minutes, so the gSeaGen install takes one to two hours.
After `conda activate hep`, `gSeaNuEvGen -h` lists all options.

Like any GENIE application, gSeaGen needs cross-section splines (`gmkspl`) for the tune you use.
Before you start a long `gmkspl` run:

- **Test the full process list first** on a tiny grid with all flavours, and check that the
  output file appears. A GHE19 spline run can take days, and gmkspl writes its file only at
  the very end:
  ```bash
  gmkspl -p 12,-12,14,-14,16,-16 -t 1000010010 -n 5 -e 1e3 \
      --tune GHE19_00b_00_000 --event-generator-list Default -o test.xml
  ```
- **Write gSeaGen flux formulas without commas**, e.g. `1E-8/(x*x)` rather than `pow(x,-2)`.
  gSeaGen splits the flux option at commas, so with `pow(x,-2)` it generated only
  flavours 12 and -12.
- **Keep Windows from sleeping** during long WSL jobs (Settings, System, Power). WSL stops
  all jobs when the computer sleeps.

For the newer tune `GHE19_00d_00_000`, also install its PDF set:
`WITH_GHE19_00D=1 bash scripts/prepare_genie_uhe.sh --rebuild`.

## DEVSIM (optional)

DEVSIM is a TCAD simulator for semiconductor devices: it solves the Poisson and
drift-diffusion equations on 1D, 2D and 3D meshes, for example to get the electric field,
depletion and capacitance of a silicon sensor. It is a Python package:

```bash
bash install.sh --with devsim
```

After `conda activate hep`, `import devsim` works. The examples and tests from the DEVSIM
release are installed in `$CONDA_PREFIX/devsim_data`:

```bash
cp -r $CONDA_PREFIX/devsim_data/examples ~/devsim-examples
cd ~/devsim-examples/capacitance && python cap1d.py
```

For its linear solvers it uses the Intel MKL that PyTorch brings into the environment. Documentation:
[devsim.net](https://devsim.net), questions: [forum.devsim.org](https://forum.devsim.org).

## MadGraph7 (optional)

MadGraph7 is the successor of MadGraph5_aMC@NLO. It generates parton-level events for any
process at a collider (LO, and NLO matched to a parton shower), with vectorised CPU and GPU
matrix elements and neural importance sampling (MadNIS).

```bash
bash install.sh --with madgraph7
```

This installs the v1.0.0 release in `$MG7_DIR` (`$CONDA_PREFIX/opt/madgraph7`), set up to use
the environment's LHAPDF, together with MadSpace (its phase-space library), the default PDF
set (NNPDF40_lo_as_01180) and MadBoard. The command `mg7` starts MadGraph7 from any folder,
and the process folders it makes go into the current folder:

```bash
mkdir -p ~/mg7-runs && cd ~/mg7-runs
mg7
```

At the MadGraph7 prompt, a first run (top-quark pairs at the LHC):

```
generate p p > t t~
output ttbar
launch ttbar
```

Type `tutorial` at the prompt for a guided walkthrough. The events are in
`ttbar/Events/run_01`. For a standard `.lhe` file, enter `set output_format lhe` before the
run starts; the environment's Pythia 8 can then shower it. To follow runs in a web browser,
run `madboard` in `~/mg7-runs` (on WSL, open the address it prints in a Windows browser).

MadGraph7's own `install` command adds what this installer leaves out, such as its Pythia 8
interface, Delphes and the AmpliCol backend; GPU mode needs an NVIDIA or AMD GPU with CUDA or
ROCm. Documentation: [mg7.readthedocs.io](https://mg7.readthedocs.io). To install another
release: `MG7_VERSION=<version> bash scripts/build_madgraph7.sh --rebuild`.

## Machine learning

| Model | Package | Example |
|---|---|---|
| Logistic regression | scikit-learn | `from sklearn.linear_model import LogisticRegression` |
| Multilayer perceptron (MLP) | scikit-learn or PyTorch | `from sklearn.neural_network import MLPClassifier` |
| Gradient-boosted trees | XGBoost | `from xgboost import XGBClassifier` |
| Convolutional neural network (CNN) | PyTorch (+ torchvision) | `torch.nn.Conv2d`, `torchvision.models` |
| Graph neural network (GNN) | PyTorch Geometric | `from torch_geometric.nn import GCNConv, EdgeConv` |

PyTorch is installed as the CPU build, which works on every machine. With an NVIDIA GPU,
conda-forge can install a CUDA build instead (`conda install -n hep "pytorch=*=cuda*"`).

## CRMC and chromo

Both give access to the hadronic interaction models used in air-shower physics.

- **chromo** (`bash install.sh --with chromo`): `import chromo` in Python, or the `chromo` command.
- **CRMC** is the classic C++/Fortran package (`bash install.sh --with crmc`). After
  `conda activate hep`, run `crmc --help`. Example, 10 proton-proton collisions at
  13 TeV with EPOS-LHC written as HepMC:
  `crmc -n 10 -m 0 -p 6500 -P -6500 -o hepmc -f test.hepmc`.
  The installed settings file (`$CRMC_DIR/etc/crmc.param`) is used automatically;
  pass `-c your.param` to use your own.

## NuWro and NucDeEx (optional)

```bash
cd ~/hep-stack
bash install.sh --with nuwro --with nucdeex
```

**NuWro** is built against current ROOT using ROOTEGPythia6, the Pythia 6 interface NuWro
itself recommends. After `conda activate hep`, `nuwro` is on your path; copy
`$NUWRO/data/params.txt` to your working folder and edit it to set up a run (see the
[NuWro user guide](https://nuwro.github.io/user-guide/)).

**NucDeEx** simulates the gamma rays, neutrons and protons emitted when the residual
nucleus de-excites after a neutrino interaction or nucleon decay (12C and 16O targets,
TALYS-based). `NUCDEEX_ROOT` is set on activation. Its programs include:

- `simulation`: stand-alone de-excitation events, e.g. `simulation 11B 2 1 1`
- `genie`: adds de-excitation to GENIE output files
- `nuwro`: adds de-excitation to NuWro output files (built when NuWro is installed first,
  as with the command above)

## Prometheus (optional)

```bash
cd ~/hep-stack
bash install.sh --with prometheus
```

Installs the Prometheus neutrino-telescope simulation with everything it is built on:
PROPOSAL (lepton propagation, compiled during the install), LeptonInjector, LeptonWeighter
and Fennel. Prometheus' own photon-propagation models, Hyperion and Olympus, come with it.
Photon propagation with IceCube's `ppc` code is optional in Prometheus and is not installed;
see the [Prometheus documentation](https://github.com/Harvard-Neutrino/prometheus) if you need it.

## Garfield++ (optional)

```bash
cd ~/hep-stack
bash install.sh --with garfield
```

Builds Garfield++ from CERN's GitLab (master branch, as its developers recommend; the
commit used is stored in `$GARFIELD_INSTALL/.built`). It needs only ROOT, GSL and the
compilers, which are already in the environment. After `conda activate hep`,
`GARFIELD_INSTALL`, `HEED_DATABASE` and `CMAKE_PREFIX_PATH` are set as Garfield's own
`setupGarfield.sh` would set them.

From Python:

```python
import ROOT
ROOT.gSystem.Load("libGarfield")
gas = ROOT.Garfield.MediumMagboltz("ar", 90., "co2", 10.)
```

The examples are in `$GARFIELD_HOME/Examples`. To build one:

```bash
cp -r $GARFIELD_HOME/Examples/Gem ~/ && cd ~/Gem
mkdir build && cd build && cmake .. && make && ./gem
```

## How the generators fit together

| Step | Tool | Connection |
|---|---|---|
| Cosmic-ray air showers, atmospheric muons | CORSIKA 8, CRMC, chromo, MCEq | CORSIKA 8 writes particles at an observation level; CRMC and chromo give single interactions; MCEq gives inclusive fluxes |
| Muons reaching the detector | Geant4 | read the CORSIKA muons as primary particles in your Geant4 application |
| Neutrino interactions, GeV scale | GENIE (`gevgen`, `gevgen_atmo`), NuWro | atmospheric fluxes as input tables (MCEq can produce them) |
| Nuclear de-excitation | NucDeEx | added to GENIE or NuWro output files |
| Neutrino interactions in a telescope, up to EeV | gSeaGen, Prometheus (LeptonInjector) | gSeaGen is built on the same GENIE |
| Collider processes, parton level | MadGraph7 | its `.lhe` output is showered by Pythia 8 |
| Charge drift and signals in gas or silicon detectors | Garfield++ | stand-alone; its Geant4 interface example shows how to combine it with Geant4 |
| Lepton propagation and light in water or ice | PROPOSAL, Fennel, Hyperion | used inside Prometheus; PROPOSAL also on its own |
| Oscillation weights | OscProb, Prob3++, NuCraft | applied to GENIE or gSeaGen events afterwards |

The codes are joined through their output files rather than linked into one program,
which is how large experiments run them too.

## Adding more software

Add the package name to `environment.yml`, then rerun `bash install.sh`. It updates the existing environment instead of starting over.
You can search for available packages at [prefix.dev](https://prefix.dev/channels/conda-forge).

## Updating and uninstalling

Update everything to the latest package versions:

```bash
bash install.sh
```

Remove the environment completely:

```bash
conda deactivate
conda env remove -n hep
```

Miniforge itself lives in `~/miniforge3`. To remove it as well, delete that folder and the `conda initialize` block in `~/.bashrc`.

## How it works

1. **Conda.** `install.sh` finds an existing conda installation or installs Miniforge.
2. **Environment.** It creates the `hep` environment from `environment.yml`, using only the community-maintained [conda-forge](https://conda-forge.org) channel.
3. **Extras.** Most are not available as conda packages. Each has its own script in `scripts/` that compiles it inside the environment with the environment's own compilers and libraries, then register conda activation hooks, so `conda activate hep` sets `GENIE`, `PATH`, `LD_LIBRARY_PATH`, `ROOT_INCLUDE_PATH` and each package's own variables for you.
4. **Test.** `scripts/check_install.sh` verifies each component.

The full installation is tested automatically on a clean Ubuntu 24.04 machine by
[GitHub Actions](.github/workflows/install-test.yml) on every change and once a week.
The optional extras are tested separately by [extras-test](.github/workflows/extras-test.yml).

## Notes

- **Pythia 6 is not available on conda-forge.** GENIE is therefore built with Pythia 8, and its configuration is switched to the Pythia 8 hadronization and decay algorithms. Tunes were originally fitted with Pythia 6, so validate against a reference sample if your analysis is sensitive to hadronization.
- **Versions follow conda-forge.** ROOT, Geant4 and the other packages get the latest compatible release. To freeze an exact working set for a paper or thesis, run `conda env export -n hep > environment.lock.yml` and keep that file.
- **Platform.** Linux and WSL on x86_64. GENIE's build system does not support other architectures.

## Troubleshooting

| Problem | Fix |
|---|---|
| `conda: command not found` | Open a new terminal. The installer only updates `~/.bashrc`, which new terminals read. |
| Installer stops during "Creating environment" | Usually a network drop. Run `bash install.sh` again; it continues from where it stopped. |
| Build is killed or the computer freezes while compiling (e.g. GENIE) | Not enough RAM for parallel builds. Run `JOBS=2 bash install.sh`. |
| `xdg-open: not found` when opening a TBrowser | Run `echo "Browser.Name: TRootBrowser" >> ~/.rootrc` (the installer does this automatically on WSL). |
| Geant4 or ROOT windows do not open on WSL | Graphics need Windows 11 (WSLg). Batch jobs work without it. |

## License

The scripts in this repository are released under the [MIT License](LICENSE).
ROOT, Geant4, Pythia, LHAPDF, GENIE, OscProb, Prob3++, CORSIKA 8, gSeaGen, APFEL, CRMC, chromo, MCEq, NuWro, NucDeEx, Prometheus, PROPOSAL, LeptonInjector, LeptonWeighter, Fennel, Garfield++, DEVSIM, MadGraph7 and NuCraft are separate projects under their own licenses.
If you use them in published work, cite them as their authors request.
