import numpy as np
import matplotlib.pyplot as plt
t, clean, noisy, fir, iir, interp = np.loadtxt("examples/time.csv",delimiter=",").T
f, hf, hi = np.loadtxt("examples/response.csv",delimiter=",").T
s, pf, pi = np.loadtxt("examples/impulse.csv",delimiter=",").T
fig, axes = plt.subplots(2,2,figsize=(10,6))
a,b,c,d=axes.flat
a.plot(t[:160]*1000,noisy[:160],label="Input",alpha=.55)
a.plot(t[:160]*1000,clean[:160],label="Reference")
a.set(xlabel="Time (ms)",ylabel="Amplitude"); a.legend()
for mag,name in [(hf,"FIR"),(hi,"IIR")]:
    b.plot(f,20*np.log10(np.maximum(mag,1e-6)),label=name)
b.set(xlabel="Frequency (Hz)",ylabel="Gain (dB)",ylim=(-90,3)); b.legend()
c.plot(s[:55],pf[:55],label="FIR");c.plot(s[:55],pi[:55],label="IIR")
c.set(xlabel="Sample index",ylabel="Impulse response");c.legend()
d.plot(np.fft.rfftfreq(len(t),1/2000),2*np.abs(np.fft.rfft(noisy))/len(t))
d.set(xlabel="Frequency (Hz)",ylabel="Input peak amplitude",xlim=(0,600))
fig.tight_layout();fig.savefig("examples/filter-bench.png",dpi=150)
