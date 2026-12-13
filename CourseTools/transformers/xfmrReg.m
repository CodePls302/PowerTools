function varargout = xfmrReg(p, V2, S2, pf, type)
%XFMRREG  Voltage regulation: primary voltage needed to hold the secondary at V2 under load.
%
%   Usage:   r = xfmrReg(p, V2, S2, pf, 'lag')      % 'lag' or 'lead'
%   Inputs:  p    - model struct (a, Req, Xeq referred to primary), see xfmrSolve
%            V2   - secondary voltage magnitude to hold (reference, 0 deg)
%            S2   - load apparent power |S| (VA)   (full load = rating)
%            pf   - load power factor      type - 'lag' (default) or 'lead'
%   Output:  struct r: I2 (secondary current), I2p, V2p = a*V2, V1 (needed primary phasor),
%            VR = (|V1| - |V2p|)/|V2p|  (as a fraction; x100 for %)
%   Formula: V1 = a V2 + (Req + jXeq) I2/a
%   Slides:  L4 sl.68-69
%   Example: p = struct('a',0.5,'Req',1.2,'Xeq',0.3); r = xfmrReg(p, 240, 1000, 0.8, 'lag')
%   See also: xfmrSolve
  if nargin < 5 || isempty(type), type = 'lag'; end
  s = -1; if strcmpi(type, 'lead'), s = 1; end
  if ~isfield(p, 'Xeq'), p.Xeq = 0; end
  r.I2 = S2/V2*exp(1j*s*acos(pf));
  r.I2p = r.I2/p.a;
  r.V2p = p.a*V2;
  r.V1 = r.V2p + (p.Req + 1j*p.Xeq)*r.I2p;
  r.VR = (abs(r.V1) - r.V2p)/r.V2p;
  if nargout, varargout{1} = r; else, pr(r, 'reg'); end
end
