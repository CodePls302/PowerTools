function Vll = phase2line(Vabc)
%PHASE2LINE  Line voltages [Vab; Vbc; Vca] from phase voltages [Va; Vb; Vc] (any set, balanced or not).
%
%   Usage:   Vll = phase2line(Vabc)
%   Input:   Vabc - 3-element vector of phase (line-to-neutral) phasors
%   Output:  Vll  - 3x1 [Va-Vb; Vb-Vc; Vc-Va]
%   Notes:   Balanced positive sequence: Vab = sqrt(3)*Va @ +30 deg.
%   Slides:  L3 sl.8-11, 17
%   Example: Vll = phase2line(abcSet(ph(120,0)))   % 207.85 @ 30, -90, 150
%   See also: line2phase, abcSet
  v = Vabc(:);
  Vll = v - v([2 3 1]);
end
