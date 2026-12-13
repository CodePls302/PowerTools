function varargout = lineLoss(P, V, R, pf, type)
%LINELOSS  Transmission (I^2 R) loss and efficiency for a load P at voltage V.
%
%   Usage:   r = lineLoss(P, V, R)                  % DC or single-phase unity pf, R = loop resistance
%            r = lineLoss(P, V, R, pf)              % single phase with power factor
%            r = lineLoss(P3, VLL, R, pf, '3ph')    % 3-phase: R per phase, VLL line voltage
%   Output:  struct r: I (line current), Ploss, Psource = P + Ploss, eta = P/Psource
%   Formula: 1ph: I = P/(V pf), Ploss = I^2 R;   3ph: I = P/(sqrt(3) VLL pf), Ploss = 3 I^2 R
%   Notes:   V is the LOAD voltage. Doubling V cuts the loss by 4 (same P, same R).
%   Slides:  L1 sl.42-47, L3 sl.47
%   Example: r = lineLoss(100e3, 120, 0.0616)       % L1 sl.46 example: eta about 0.7
%   See also: threePhaseYY, cpow
  if nargin < 4 || isempty(pf), pf = 1; end
  if nargin >= 5 && strcmpi(type, '3ph')
    r.I = P/(sqrt(3)*V*pf); r.Ploss = 3*r.I^2*R;
  else
    r.I = P/(V*pf); r.Ploss = r.I^2*R;
  end
  r.Psource = P + r.Ploss;
  r.eta = P/r.Psource;
  if nargout, varargout{1} = r; else, pr(r, 'lineLoss'); end
end
