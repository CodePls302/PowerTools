function varargout = sgSolve(V, S, R, Xs, LfM, f)
%SGSOLVE  Synchronous generator per-phase operating point from the load it supplies.
%
%   Usage:   r = sgSolve(V, S, R, Xs)                 % per-phase V and S
%            r = sgSolve(V, S, R, Xs, LfM, f)         % also the field current
%   Inputs:  V   - terminal phase voltage phasor (RMS), normally at 0 deg
%            S   - per-phase complex power delivered (use sPF(P, pf, 'lag'/'lead') or V*conj(V/ZL))
%            R   - armature resistance (ohm)        Xs - synchronous reactance (ohm) = w*Ls
%            LfM - rotor-stator mutual inductance (H), f - Hz  (optional, for If)
%   Output:  struct r: I (armature current), E (internal EMF), Emag, delta_deg (E relative to V),
%            pf, IR, jXsI (KVL terms), Pout, Qout, Pcu = |I|^2 R, Pconv = Re{E I*} (air-gap power),
%            If = sqrt(2)|E|/(w LfM) if LfM given
%   Formula: E = V + (R + jXs) I,   I = conj(S/V)   (generator convention)
%   Slides:  L7 sl.30-33, 47-48, 64-73;  If: L7 sl.38
%   Example: r = sgSolve(25e3, sPF(10e6, 0.8, 'lead'), 0.4, 15.08, 1.4, 60)
%   See also: sgPower, sgDelta, sgVcurve, sPF, fieldCurrent
  r.I = conj(S/V);
  r.IR = R*r.I;
  r.jXsI = 1j*Xs*r.I;
  r.E = V + r.IR + r.jXsI;
  r.Emag = abs(r.E);
  r.delta_deg = (angle(r.E) - angle(V))*180/pi;
  r.pf = cos(angle(V) - angle(r.I));
  r.Pout = real(S); r.Qout = imag(S);
  r.Pcu = abs(r.I)^2*R;
  r.Pconv = real(r.E*conj(r.I));
  if nargin >= 6, r.If = sqrt(2)*r.Emag/(2*pi*f*LfM); end
  if nargout, varargout{1} = r; else, pr(r, 'SG'); end
end
