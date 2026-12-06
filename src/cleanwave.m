function r = cleanwave()
  % Fixed-phase unitless tones. Sampling and filtering are strictly causal.
  r.fs = 2000;
  t = (0:3999)'/r.fs;
  clean = sin(2*pi*40*t) + 0.35*cos(2*pi*80*t);
  x = clean + 0.75*sin(2*pi*420*t);
  fc = 150; n = (-20:20)';
  h = zeros(size(n)); h(n==0) = 2*fc/r.fs;
  h(n~=0) = sin(2*pi*fc*n(n~=0)/r.fs)./(pi*n(n~=0));
  h = h.*(0.54+0.46*cos(pi*n/20)); h = h/sum(h);
  % Prewarped, bilinear-transform, second-order Butterworth.
  k = tan(pi*fc/r.fs); den = 1+sqrt(2)*k+k*k;
  b = k*k*[1 2 1]/den;
  a = [1, 2*(k*k-1)/den, (1-sqrt(2)*k+k*k)/den];
  yf = filter(h,1,x); yi = filter(b,a,x);
  idx = (101:length(t))';
  snr_db = @(ref,y) 10*log10(sum(ref.^2)/sum((ref-y).^2));
  r.delay = [20, round(sqrt(2)/(2*k))]; % samples, IIR low-frequency approximation
  r.snr = [snr_db(clean(idx),x(idx)), snr_db(clean(idx-r.delay(1)),yf(idx)), ...
           snr_db(clean(idx-r.delay(2)),yi(idx))];
  r.poles = roots(a);
  impulse = [1;zeros(511,1)];
  hf = filter(h,1,impulse); hi = filter(b,a,impulse);
  F = (0:256)'*r.fs/512;
  rf = abs(fft(hf)); ri = abs(fft(hi));
  r.response = [F,rf(1:257),ri(1:257)];
  r.impulse = [(0:511)',hf,hi];
  % Decimate a low-pass output then interpolate with gain-corrected FIR.
  dec = yf(1:2:end); up = zeros(size(yf)); up(1:2:end)=dec;
  interp = filter(2*h,1,up);
  r.resample_error = sqrt(mean((interp(idx)-yf(idx-20)).^2));
  r.time = [t,clean,x,yf,yi,interp];
  r.h=h; r.b=b; r.a=a;
end
