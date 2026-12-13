function varargout = xfmrSolve(p, V1, ZL)
%XFMRSOLVE  Single-phase transformer with a load, course approximate equivalent circuit.
%
%   Usage:   r = xfmrSolve(p, V1, ZL)
%   Inputs:  p  - struct of model values, ALL referred to the PRIMARY:
%                 p.a   = N1/N2 turns ratio
%                 p.Req = R1 + R2'      p.Xeq = X1l + X2l'
%                 p.Rc  = core-loss resistance (or p.Re; Inf to ignore)   p.Xm = magnetizing X (Inf to ignore)
%            V1 - primary voltage phasor (RMS)
%            ZL - load impedance on the SECONDARY (scalar, or a vector for a sweep)
%   Output:  struct r: I2p (series current, primary side), I2 = a*I2p (load current),
%            V2 (load voltage), V2p (= a*V2), Iexc, I1 (primary current), Zin,
%            Pout, Pcu, Pcore, eta, VR (= (|V1| - |V2p|)/|V2p|)
%   Model:   shunt (Rc || jXm) at the primary terminals, then Req + jXeq, then ideal a:1.
%            I2p = V1/(Req + jXeq + a^2 ZL)
%   Slides:  L4 sl.52-54, 59, 62-69
%   Example: p = struct('a',0.5,'Req',1.2,'Xeq',0.3,'Rc',650,'Xm',188);
%            r = xfmrSolve(p, 120, 60)
%   See also: xfmrOC, xfmrSC, xfmrReg, xfmrEffMax, referZ
  p = normP(p);
  Zs = p.Req + 1j*p.Xeq;
  r.I2p = V1./(Zs + p.a^2*ZL);
  r.I2 = p.a*r.I2p;
  r.V2 = r.I2.*ZL;
  r.V2p = p.a*r.V2;
  r.Iexc = V1/p.Rc + V1/(1j*p.Xm);
  r.I1 = r.I2p + r.Iexc;
  r.Zin = V1./r.I1;
  r.Pout = abs(r.I2).^2.*real(ZL);
  r.Pcu = abs(r.I2p).^2*p.Req;
  r.Pcore = abs(V1).^2/p.Rc;
  r.eta = r.Pout./(r.Pout + r.Pcu + r.Pcore);
  r.VR = (abs(V1) - abs(r.V2p))./abs(r.V2p);
  if nargout, varargout{1} = r; else, pr(r, 'xfmr'); end
end
function p = normP(p)
  if ~isfield(p, 'Rc'), if isfield(p, 'Re'), p.Rc = p.Re; else, p.Rc = Inf; end, end
  if ~isfield(p, 'Xm'), p.Xm = Inf; end
  if ~isfield(p, 'Xeq'), p.Xeq = 0; end
end
