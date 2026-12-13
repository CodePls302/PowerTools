function [S, P, Q, pf] = cpow(V, I)
%CPOW  Complex power S = V*conj(I) and its parts.
%
%   Usage:   [S, P, Q, pf] = cpow(V, I)
%   Inputs:  V - voltage phasor(s), RMS
%            I - current phasor(s), RMS, flowing in the direction the power is measured
%   Outputs: S  - complex power P + jQ (VA)
%            P  - real power (W)          Q - reactive power (var)
%            pf - power factor cos(angle(V) - angle(I)); sign of Q tells lag (+) / lead (-)
%   Notes:   For PEAK phasors use S = 0.5*V*conj(I) (multiply the result by 0.5).
%            For a balanced 3-phase circuit multiply the per-phase S by 3.
%   Formula: S = V I*,  P = |V||I|cos(phi),  Q = |V||I|sin(phi),  phi = angle(V) - angle(I)
%   Slides:  L2 sl.30-31
%   Example: [S,P,Q,pf] = cpow(ph(120,0), ph(10,-30))
%   See also: sPF, iFromS
  S = V .* conj(I);
  P = real(S); Q = imag(S);
  pf = cos(angle(V) - angle(I));
end
