# Transfer-matrix calculator for 1D multilayers

Compute reflection, transmission and absorption of any stack of plane layers, for TE or TM light at any angle.

![Output of the example](example.png)

## Background

Bragg mirrors, anti-reflection coatings, one-dimensional photonic crystals and gratings with balanced gain and loss (PT-symmetric structures) are all layer stacks. In each layer the field is a forward and a backward wave; a 2 x 2 matrix carries the pair across the layer. Multiplying the matrices gives the exact response of the whole stack, including complex indices.

## Requirements

- Tested with MATLAB R2024b (24.2) on Windows 11. No toolbox is needed.
- Everything else is in this repository.

## How to run

1. Download this repository and open it as the current folder in MATLAB.
2. Type:

```matlab
test_tool      % checks the installation, prints PASS
run_example    % runs the example and draws the figure
```

The example shows a 10-pair Bragg mirror at 0 and 45 degrees, and a PT-symmetric grating that reflects strongly from one side only.

## Files

| File | Content |
|---|---|
| `example.png` | figure made by the example |
| `run_example.m` | example |
| `test_tool.m` | automatic checks |
| `tmm_multilayer.m` | Transfer-matrix reflection/transmission of a 1D multilayer. |

## Functions: inputs and outputs

```text
[R,T,A,r,t] = tmm_multilayer(n0,ns,layers,lambda,theta,pol)
  TMM_MULTILAYER  Transfer-matrix reflection/transmission of a 1D multilayer.
     [R,T,A,r,t] = tmm_multilayer(n0,ns,layers,lambda,theta,pol)
     n0, ns   refractive index of the incidence and exit half-spaces
     layers   [thickness, index] one row per layer, light enters at row 1
              absorbing layers have imag(index) > 0, gain layers < 0
     lambda   vacuum wavelengths (same length unit as thickness)
     theta    incidence angle in radians (default 0)
     pol      'TE' (default) or 'TM'
     r, t     complex amplitude coefficients of the tangential E field
```

## Checks

Closed-form quarter-wave-mirror reflectance (1e-10); energy conservation and reference cases for both polarisations.

## Limits

Plane waves and laterally infinite, isotropic layers only.

## Origin

- Author: G. Alagappan
- Original codes: 2013-09-09
- Rewritten, documented and tested as a stand-alone tool in December 2026.

## Authors and dates

Author: G. Alagappan. Original codes 2013-09-09; rewritten or packaged in December 2026.

## Please cite

No paper was found that describes exactly this code. If you use it, please cite this repository and, where it fits, the related work:

- G. Alagappan and P. Wu, "Geometrically Distributed One-Dimensional Photonic Crystals for Light-Reflection in All Angles", Opt. Exp. 17, 11550 (2009). https://doi.org/10.1364/OE.17.011550
- G. Alagappan and P. Wu, "Design of Sharp Transmission Filters Using Band-Edge Resonances in One-Dimensional Photonic Crystal Hetero-structures", Applied Physics B 96, 709 (2009). https://doi.org/10.1007/s00340-009-3662-1

## Licence

No licence has been chosen yet. Please ask the author before you reuse or redistribute this code.
