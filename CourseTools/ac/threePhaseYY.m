function varargout = threePhaseYY(Vabc, Zline, Zload, Zn)
%THREEPHASEYY  Solve a Y-Y three-phase circuit (balanced or not) with line impedances.
%
%   Usage:   r = threePhaseYY(Vabc, Zline, Zload)          % no neutral wire (floating load neutral)
%            r = threePhaseYY(Vabc, Zline, Zload, Zn)      % neutral wire impedance Zn (0 = solid)
%   Inputs:  Vabc  - 3-vector of source phase voltages (e.g. abcSet(ph(120,0)))
%            Zline - line impedance per phase (scalar or 3-vector)
%            Zload - load impedance per phase (scalar or 3-vector)
%            Zn    - neutral impedance; Inf (default) = no neutral connection
%   Output:  struct r:
%            VN    - load neutral voltage O' w.r.t. source neutral O (node-voltage method)
%            I     - 3x1 line currents          In - neutral current
%            Vload - 3x1 load phase voltages    VloadLL - load line voltages
%            Sload, Ssrc, Sline - 3x1 complex powers;  Ptot_load, Ptot_src, Ploss, eta
%   Formula: VN = sum(V_k/Z_k) / (sum(1/Z_k) + 1/Zn),  Z_k = Zline_k + Zload_k,  I_k = (V_k - VN)/Z_k
%   Notes:   Phasors are taken as RMS. If your source is given in PEAK values, halve the powers.
%   Slides:  L3 sl.21-29, 47
%   Example: r = threePhaseYY(abcSet(ph(120,0)), 1+2j, [20 20+10j 15])
%   See also: abcSet, twoWattmeter, cpow
  if nargin < 4 || isempty(Zn), Zn = Inf; end
  V = Vabc(:);
  Zl = Zline(:) .* ones(3,1);  Zd = Zload(:) .* ones(3,1);
  Z = Zl + Zd;
  r.VN = sum(V./Z) / (sum(1./Z) + 1/Zn);
  r.I = (V - r.VN)./Z;
  r.In = sum(r.I);
  r.Vload = Zd.*r.I;
  r.VloadLL = phase2line(r.Vload);
  r.Sload = r.Vload.*conj(r.I);
  r.Ssrc  = V.*conj(r.I);
  r.Sline = abs(r.I).^2.*Zl;
  r.Ptot_load = sum(real(r.Sload));
  r.Ptot_src  = real(sum(r.Ssrc));
  r.Ploss = r.Ptot_src - r.Ptot_load;
  r.eta = r.Ptot_load/r.Ptot_src;
  if nargout, varargout{1} = r; else, pr(r, 'YY'); end
end
