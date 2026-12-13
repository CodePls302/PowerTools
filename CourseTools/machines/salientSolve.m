function varargout = salientSolve(V, I, R, Xd, Xq)
%SALIENTSOLVE  Two-reaction (d-q) phasor solution of a salient-pole generator.
%
%   Usage:   r = salientSolve(V, I, R, Xd, Xq)
%   Inputs:  V - terminal phase voltage phasor   I - armature current phasor (generator convention)
%            R - armature resistance   Xd, Xq - direct and quadrature reactances
%   Output:  struct r: Eq (= V + (R + jXq) I, sets the q-axis / delta), delta_deg,
%            Id, Iq (current components on the d and q axes, phasors), E (excitation EMF),
%            Emag, P = Re{V I*}
%   Formula: E = V + R I + jXd Id + jXq Iq;  q-axis lies along Eq
%   Slides:  L7 sl.52-63, 78-81
%   Example: r = salientSolve(120, ph(10,-30), 0.5, 24.5, 12.25)
%   See also: salientP, salientLimit, slipTest
  r.Eq = V + (R + 1j*Xq)*I;
  q = r.Eq/abs(r.Eq);                    % unit vector along the q axis
  r.delta_deg = (angle(r.Eq) - angle(V))*180/pi;
  r.Iq = real(I*conj(q))*q;              % projection of I on the q axis
  r.Id = I - r.Iq;                       % remainder lies on the d axis
  r.E = V + R*I + 1j*Xd*r.Id + 1j*Xq*r.Iq;
  r.Emag = abs(r.E);
  r.P = real(V*conj(I));
  if nargout, varargout{1} = r; else, pr(r, 'salientSolve'); end
end
