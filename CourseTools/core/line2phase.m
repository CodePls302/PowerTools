function Vabc = line2phase(Vab)
%LINE2PHASE  Balanced phase voltages from the line voltage Vab (positive sequence).
%
%   Usage:   Vabc = line2phase(Vab)
%   Input:   Vab - line-to-line phasor (or just its magnitude, taken at 0 deg)
%   Output:  Vabc - 3x1 phase voltages: Va = Vab/sqrt(3) @ -30 deg, then Vb, Vc
%   Slides:  L3 sl.11, 17
%   Example: Vabc = line2phase(480)       % Va = 277.13 @ -30 deg
%   See also: phase2line, abcSet
  Va = Vab/sqrt(3)*exp(-1j*pi/6);
  Vabc = abcSet(Va);
end
