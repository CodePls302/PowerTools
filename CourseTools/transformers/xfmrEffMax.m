function varargout = xfmrEffMax(p, V1)
%XFMREFFMAX  Resistive load that maximizes efficiency (approximate model, fixed V1).
%
%   Usage:   r = xfmrEffMax(p, V1)
%   Inputs:  p  - model struct (a, Req, Xeq, Rc referred to primary), see xfmrSolve
%            V1 - primary voltage magnitude (held fixed)
%   Output:  struct r: RLopt (secondary load resistance), xopt = a^2*RLopt (referred),
%            etaMax, Pcore, Pcu, Pout at the optimum,
%            RLclassic = load from the textbook "copper loss = core loss" rule (for comparison)
%   Formula: eta(x) = x/(x + Req + ((x+Req)^2 + Xeq^2)/Rc),  x = a^2 RL
%            d(eta)/dx = 0  ->  x_opt = sqrt(Req*Rc + Req^2 + Xeq^2)
%   Slides:  L4 sl.62-66
%   Example: p = struct('a',0.5,'Req',1.2,'Xeq',0.3016,'Rc',650); r = xfmrEffMax(p, 120)
%   See also: xfmrSolve
  if ~isfield(p, 'Rc'), p.Rc = p.Re; end
  if ~isfield(p, 'Xeq'), p.Xeq = 0; end
  r.xopt = sqrt(p.Req*p.Rc + p.Req^2 + p.Xeq^2);
  r.RLopt = r.xopt/p.a^2;
  I = abs(V1)/abs(r.xopt + p.Req + 1j*p.Xeq);
  r.Pout = I^2*r.xopt; r.Pcu = I^2*p.Req; r.Pcore = abs(V1)^2/p.Rc;
  r.etaMax = r.Pout/(r.Pout + r.Pcu + r.Pcore);
  Icl = sqrt(r.Pcore/p.Req);
  r.RLclassic = (sqrt((abs(V1)/Icl)^2 - p.Xeq^2) - p.Req)/p.a^2;
  if nargout, varargout{1} = r; else, pr(r, 'effMax'); end
end
