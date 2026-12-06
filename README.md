# CleanWave

Digital Filter and Spectral Verification Bench. At 2 kHz sampling, a synthetic test measured delay-aligned output SNR of 44.34 dB for the FIR and 23.07 dB for the IIR, from a 3.00 dB input.

![Generated Digital signal processing result](examples/filter-bench.png)

[Architecture](docs/ARCHITECTURE.md) · [Curriculum](docs/SYLLABUS_MAPPING.md) · [Evidence](docs/TEST_EVIDENCE.md) · [Status](STATUS.md)

## Setup and verification

Python 3, GNU Octave, NumPy and Matplotlib. The tested numerical runtime was GNU Octave 8.4.0.

Install the plotting dependencies with `python -m pip install -r requirements.txt`.

On Windows, use a native simulator on PATH or set `ECE_WSL_DISTRO` to the name of your WSL Linux distribution with the named simulator installed. The runner defaults to `ECEPortfolioLab`.

### Run

Requires GNU Octave, NumPy and Matplotlib. The synthetic test uses 40 and 80 Hz tones with a 420 Hz interferer. FIR delay is 20 samples. The IIR delay is a low-frequency approximation.

```powershell
py scripts/verify.py
```

Use `python3 scripts/verify.py` on other platforms.

## Results and scope

- Nine GNU Octave checks covered convolution, FFT agreement, stability, attenuation and sample-rate conversion.

Uses fixed-phase 40 and 80 Hz reference tones with 420 Hz interference. Distinct from the earlier team audio-filter project.

## Limitations and next checks

The SNR figures apply to fixed synthetic tones and the stated delay alignment. Add a second synthetic disturbance case to study sensitivity to interference.

## Attribution and license

See [attribution](docs/ORIGINALITY.md) for the implementation history and team context. The repository does not declare a project-wide open-source license.
