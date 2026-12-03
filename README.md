# Coupling-strength tolerance of complex ecosystems

Research code for the manuscript:

> **Coupling-strength tolerance of complex ecosystems: rich patterns induced
> by self-delays and interaction delays**

The scripts generate the stability-region boundaries, limiting regions, and
parameter diagrams used in the paper and presentation.

## Repository structure

```text
.
├── discrete delay/
│   ├── two-delay stability-region curves
│   ├── discrete-delay parameter diagrams
│   ├── critical-delay estimates
│   └── auxiliary numerical routines
├── distribution delay/
│   ├── exponential distribution/
│   ├── Gamma distribution/
│   ├── bilateral gauss distribution/
│   └── unilateral gauss distribution/
└── pdf_svg图片/
    ├── generated PDF figures
    └── generated SVG figures
```

## Requirements

- MATLAB. The scripts use standard numerical routines such as `fzero` and
  `fminbnd`.
- No external data files are required.
- Some scripts define local functions at the end of the file, so a
  reasonably recent MATLAB release is recommended.

## Running the code

1. Open the relevant subfolder in MATLAB.
2. Edit the parameter block near the beginning of the script.
3. Run the script.
4. Exported or generated figures can be compared with the corresponding
   files in `pdf_svg图片/`.

The scripts are organized by model type rather than by manuscript figure
number. The folder and file names identify the quantity being computed, such
as `abmu`, `abtau`, `Dmu`, `tau_star`, `gamma`, and `exponential`.

## Scope of the code

- `discrete delay/`: discrete self-delay and interaction-delay stability
  regions, parameter-plane boundaries, critical delays, and auxiliary curve
  calculations.
- `distribution delay/exponential distribution/`: stability regions and
  limiting surfaces for exponentially distributed delays.
- `distribution delay/Gamma distribution/`: Gamma-kernel stability-region
  calculations using the shape parameters `k_tau` and `k_mu`.
- `distribution delay/bilateral gauss distribution/`: calculations for
  bilateral Gaussian delay kernels.
- `distribution delay/unilateral gauss distribution/`: calculations for
  unilateral Gaussian delay kernels.
- `pdf_svg图片/`: vector figure outputs corresponding to the numerical
  calculations.

## Citation

Citation metadata is provided in `CITATION.cff`. A version-specific Zenodo
record will be created for version 1.0.2.

Repository: <https://github.com/YuJin-Du1/complex-ecosystems-rich-patterns>

Archived release: <https://doi.org/10.5281/zenodo.24774040>

## License

The source code is released under the MIT License. See `LICENSE`.

## Contact

Yujin Du, Tianjin University.
