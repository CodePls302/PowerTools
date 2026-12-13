function S = sPF(P, pf, type)
%SPF  Complex power from real power and power factor.
%
%   Usage:   S = sPF(P, pf, 'lag')     % 'lag' (inductive, Q>0), 'lead' (capacitive, Q<0), 'unity'
%   Inputs:  P    - real power (W, or pu)
%            pf   - power factor magnitude, 0..1
%            type - 'lag' (default) or 'lead'
%   Output:  S - complex power P + jQ with Q = P*tan(acos(pf)), signed by type
%   Example: S = sPF(30e6, 0.8, 'lead')     % = 30e6 - 22.5e6j
%   See also: iFromS, cpow
  if nargin < 3 || isempty(type), type = 'lag'; end
  Q = P .* tan(acos(pf));
  if strcmpi(type, 'lead'), Q = -Q; end
  if strcmpi(type, 'unity'), Q = 0*Q; end
  S = P + 1j*Q;
end
