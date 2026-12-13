function varargout = lineReg(M, V2fl, I2fl)
%LINEREG  Voltage regulation of a line (2-port) between no load and full load.
%
%   Usage:   r = lineReg(M, V2fl, I2fl)
%   Inputs:  M - line ABCD   V2fl - full-load receiving voltage phasor   I2fl - full-load load current
%   Output:  struct r: V1 (sending voltage held constant), V2nl = V1/A (no-load receiving voltage),
%            reg = (|V2nl| - |V2fl|)/|V2fl|  (fraction; x100 for %)
%   Slides:  L11 sl.27-31
%   Example: r = lineReg(abcdLine(0,1e-6,11e-12,0,250e3,60), 1, 0.9)
%   See also: loadVoltage, noseCurve
  [r.V1, r.I1] = abcdSend(M, V2fl, I2fl);
  r.V2nl = r.V1/M(1,1);
  r.reg = (abs(r.V2nl) - abs(V2fl))/abs(V2fl);
  if nargout, varargout{1} = r; else, pr(r, 'lineReg'); end
end
