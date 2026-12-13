function r1 = gmrSolid(r)
%GMRSOLID  Geometric mean radius of a solid round conductor: r' = r e^(-1/4).
%
%   Usage:   r1 = gmrSolid(r)
%   Notes:   r' includes the conductor's internal inductance. Use r' in lineL; use the plain
%            radius r in lineC (capacitance uses the surface radius).
%   Slides:  L8 sl.54-61
%   Example: lineL(gmd(1,1,2), gmrSolid(0.01))
%   See also: gmrBundle, lineL
  r1 = r*exp(-1/4);
end
