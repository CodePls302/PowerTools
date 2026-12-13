function varargout = xfmr3ph(conn, VLL1, a, S3)
%XFMR3PH  Voltages, currents and ratios of a three-phase transformer connection.
%
%   Usage:   r = xfmr3ph(conn, VLL1, a)          or   r = xfmr3ph(conn, VLL1, a, S3)
%   Inputs:  conn - 'YY', 'YD', 'DY' or 'DD' (primary letter first)
%            VLL1 - primary LINE voltage (V)
%            a    - turns ratio of EACH single-phase winding, N1/N2
%            S3   - (optional) total 3-phase apparent power (VA) for currents
%   Output:  struct r: Vw1, Vw2 (winding voltages), VLL2 (secondary line voltage),
%            ratioLL = VLL1/VLL2, shift_deg (|phase shift| between line voltages: 0 or 30),
%            aY = per-phase equivalent Y-Y ratio (= ratioLL, use it to refer per-phase impedances),
%            IL1, IL2 (line currents), Iw1, Iw2 (winding currents) if S3 given
%   Formula: Y side: Vw = VLL/sqrt(3), Iw = IL;   D side: Vw = VLL, Iw = IL/sqrt(3);   Vw2 = Vw1/a
%            YD: VLL2 = VLL1/(sqrt(3) a)   DY: VLL2 = sqrt(3) VLL1/a   YY, DD: VLL2 = VLL1/a
%   Notes:   The sign of the 30 deg shift depends on which winding ends are tied (dots) - see L5 sl.22-23.
%   Slides:  L5 sl.19-24, 31-37
%   Example: r = xfmr3ph('DY', 13.8e3, 13.8e3/240, 500e3)
%   See also: phaseShifter, zigzag, referZ, vvRating
  conn = upper(conn);
  if conn(1) == 'Y', r.Vw1 = VLL1/sqrt(3); else, r.Vw1 = VLL1; end
  r.Vw2 = r.Vw1/a;
  if conn(2) == 'Y', r.VLL2 = sqrt(3)*r.Vw2; else, r.VLL2 = r.Vw2; end
  r.ratioLL = VLL1/r.VLL2;
  r.aY = r.ratioLL;
  r.shift_deg = 30*(conn(1) ~= conn(2));
  if nargin >= 4
    r.IL1 = S3/(sqrt(3)*VLL1);  r.IL2 = S3/(sqrt(3)*r.VLL2);
    if conn(1) == 'Y', r.Iw1 = r.IL1; else, r.Iw1 = r.IL1/sqrt(3); end
    if conn(2) == 'Y', r.Iw2 = r.IL2; else, r.Iw2 = r.IL2/sqrt(3); end
  end
  if nargout, varargout{1} = r; else, pr(r, conn); end
end
