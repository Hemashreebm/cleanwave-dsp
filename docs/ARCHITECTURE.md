# Architecture

```mermaid
flowchart LR
    A["Synthetic reference and interference"] --> B["FIR, IIR, FFT and rate conversion"] --> C["Metrics and plots"]
```

Requires GNU Octave, NumPy and Matplotlib. The synthetic test uses 40 and 80 Hz tones with a 420 Hz interferer. FIR delay is 20 samples. The IIR delay is a low-frequency approximation.
