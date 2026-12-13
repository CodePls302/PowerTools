function varargout = zigzag(dphi_deg)
%ZIGZAG  Zig-zag connection: winding fraction beta and magnitude ratio for a phase shift.
%
%   Usage:   r = zigzag(dphi_deg)
%   Input:   dphi_deg - required lag of the output (deg), 0 .. 60 (beta < 0 for the other direction)
%   Output:  struct r: beta, ratio = |V'_a|/|V_s,a| = sqrt(beta^2 + beta + 1)
%   Formula: V'_a = V_s,a - beta V_s,c  ->  dphi = atan(beta sqrt(3)/(2 + beta)),
%            beta = 2 tan(dphi)/(sqrt(3) - tan(dphi))
%            Turns ratio to hit a target output |V2| from primary |Vp|:  a = ratio*|Vp|/|V2|
%   Slides:  L5 sl.49-53
%   Example: r = zigzag(30)       % beta = 1, ratio = sqrt(3)
%   See also: phaseShifter, xfmr3ph
  t = tan(dphi_deg*pi/180);
  r.beta = 2*t/(sqrt(3) - t);
  r.ratio = sqrt(r.beta^2 + r.beta + 1);
  if nargout, varargout{1} = r; else, pr(r, 'zigzag'); end
end
