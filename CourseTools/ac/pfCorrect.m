function varargout = pfCorrect(P, pfOld, pfNew, V, f, conn, newType)
%PFCORRECT  Capacitor sizing for power-factor correction (single- or three-phase).
%
%   Usage:   r = pfCorrect(P, pfOld, pfNew, V, f)              % single phase, V across the capacitor
%            r = pfCorrect(P3, pfOld, pfNew, VLL, f, 'Y')      % 3-phase bank, Y-connected capacitors
%            r = pfCorrect(P3, pfOld, pfNew, VLL, f, 'D')      % 3-phase bank, delta-connected capacitors
%            r = pfCorrect(..., conn, 'lead')                  % target pf is LEADING
%   Inputs:  P     - real power of the load (W); total 3-phase power for 'Y'/'D'
%            pfOld - present (lagging) power factor
%            pfNew - target power factor (lagging unless newType = 'lead')
%            V     - RMS voltage: across the load for '1ph'; LINE voltage for 'Y'/'D'
%            f     - frequency (Hz)
%   Output:  struct r: Qold, Qnew, Qc (total var the capacitors must supply), Qeach (per capacitor),
%            Vcap (voltage across each capacitor), C (F per capacitor), Xc (ohm per capacitor),
%            Iold, Inew (line current magnitudes before/after)
%   Formula: Qc = P (tan(acos pfOld) - tan(+/-acos pfNew)),  C = Qeach/(w Vcap^2)
%            Y: Vcap = VLL/sqrt(3), Qeach = Qc/3      D: Vcap = VLL, Qeach = Qc/3
%   Slides:  L2 sl.65-69
%   Example: r = pfCorrect(10e3, 0.7, 0.95, 240, 60)
%   See also: sPF, cpow
  if nargin < 6 || isempty(conn), conn = '1ph'; end
  if nargin < 7 || isempty(newType), newType = 'lag'; end
  w = 2*pi*f;
  r.Qold = P*tan(acos(pfOld));
  r.Qnew = P*tan(acos(pfNew));
  if strcmpi(newType, 'lead'), r.Qnew = -r.Qnew; end
  r.Qc = r.Qold - r.Qnew;
  switch upper(conn)
    case 'Y'
      r.Vcap = V/sqrt(3); r.Qeach = r.Qc/3; k = sqrt(3);
    case 'D'
      r.Vcap = V;         r.Qeach = r.Qc/3; k = sqrt(3);
    otherwise
      r.Vcap = V;         r.Qeach = r.Qc;   k = 1;
  end
  r.C  = r.Qeach/(w*r.Vcap^2);
  r.Xc = r.Vcap^2/r.Qeach;
  r.Iold = P/(k*V*pfOld);
  r.Inew = abs(P + 1j*r.Qnew)/(k*V);
  if nargout, varargout{1} = r; else, pr(r, 'pfCorrect'); end
end
