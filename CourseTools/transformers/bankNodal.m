function varargout = bankNodal(VLL, ZY, p, mode)
%BANKNODAL  Exact 3-phase nodal solve of a delta-delta or open-delta (V-V) bank feeding a Y load.
%
%   Usage:   r = bankNodal(VLL, ZY, p, 'DD')     or   r = bankNodal(VLL, ZY, p, 'VV')
%   Inputs:  VLL  - primary line voltage (V RMS), balanced
%            ZY   - load impedance per phase, Y-connected with a floating neutral
%            p    - per-transformer model struct referred to primary: a, Req, Xeq, Rc (or Re)
%            mode - 'DD' (three transformers) or 'VV' (transformer c-a removed)
%   Output:  struct r: Vsec (secondary node voltages), VLL2 (3 secondary line voltage magnitudes),
%            Pout, Pcu, Pcore, eta, unbalance = (max VLL2 - min VLL2)/mean VLL2
%   Notes:   Each winding = EMF (primary line voltage)/a in series with (Req + jXeq)/a^2.
%            Shows the V-V voltage unbalance that a per-phase model cannot.
%   Slides:  L5 sl.24-30, L4 sl.59
%   Example: p = struct('a',2,'Req',0.5,'Xeq',1.5,'Rc',2000); r = bankNodal(480, 20+8j, p, 'VV')
%   See also: vvRating, xfmrSolve
  if ~isfield(p, 'Rc'), p.Rc = p.Re; end
  a  = p.a;
  Z2 = (p.Req + 1j*p.Xeq)/a^2;
  V  = VLL/sqrt(3)*exp(1j*[0, -2*pi/3, 2*pi/3]);
  br = [1 2; 2 3; 3 1];
  if strcmpi(mode, 'VV'), br = br(1:2, :); end
  Y = eye(3)/ZY;  J = zeros(3, 1);
  E = zeros(size(br, 1), 1);
  for k = 1:size(br, 1)
    i = br(k,1); j = br(k,2);
    E(k) = (V(i) - V(j))/a;
    y = 1/Z2;
    Y(i,i) = Y(i,i) + y;  Y(j,j) = Y(j,j) + y;
    Y(i,j) = Y(i,j) - y;  Y(j,i) = Y(j,i) - y;
    J(i) = J(i) + E(k)*y; J(j) = J(j) - E(k)*y;
  end
  Vn = Y \ J;
  r.Vsec = Vn;
  r.Pout = sum(abs(Vn).^2) * real(1/conj(ZY));
  r.Pcu = 0;
  for k = 1:size(br, 1)
    Iw  = (E(k) - (Vn(br(k,1)) - Vn(br(k,2))))/Z2;
    r.Pcu = r.Pcu + abs(Iw)^2*real(Z2);
  end
  r.Pcore = size(br, 1)*VLL^2/p.Rc;
  r.eta = r.Pout/(r.Pout + r.Pcu + r.Pcore);
  r.VLL2 = abs([Vn(1)-Vn(2), Vn(2)-Vn(3), Vn(3)-Vn(1)]);
  r.unbalance = (max(r.VLL2) - min(r.VLL2))/mean(r.VLL2);
  if nargout, varargout{1} = r; else, pr(r, ['bank' upper(mode)]); end
end
