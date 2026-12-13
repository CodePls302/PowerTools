function varargout = phaseShifter(dphi_deg)
%PHASESHIFTER  Tapped-delta (autotransformer ring) phase shifter: tap fraction for a given shift.
%
%   Usage:   r = phaseShifter(dphi_deg)
%   Input:   dphi_deg - required phase shift magnitude (deg), 0 < dphi < 60
%   Output:  struct r: tau (tap fraction along the ring side), k = |V'|/|V| (output/input
%            phase-voltage magnitude); scale the magnitude afterwards with a tap changer/ratio
%   Formula: tau = (sqrt(3) + tan dphi)/(3 tan dphi + sqrt(3)),
%            k = sqrt(3)/(cos(dphi) (3 tan dphi + sqrt(3)))
%            Check: V' = Va + (1 - tau)(Vb - Va) has angle -dphi and |V'| = k|Va|
%   Slides:  L5 sl.47-48
%   Example: r = phaseShifter(45)
%   See also: zigzag, xfmr3ph
  t = tan(dphi_deg*pi/180);
  r.tau = (sqrt(3) + t)/(3*t + sqrt(3));
  r.k = sqrt(3)/(cos(dphi_deg*pi/180)*(3*t + sqrt(3)));
  if nargout, varargout{1} = r; else, pr(r, 'shifter'); end
end
