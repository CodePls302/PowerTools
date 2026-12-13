function Y = abcd2y(M)
%ABCD2Y  Convert an ABCD matrix to the Y-parameter (admittance) matrix.
%
%   Usage:   Y = abcd2y(M)
%   Formula: y11 = D/B, y12 = -(AD - BC)/B, y21 = -1/B, y22 = A/B   (needs B ~= 0)
%   Notes:   For a reciprocal 2-port, -y12 is the series branch and y11 + y12, y22 + y12 are the
%            shunt branches of the equivalent pi (used to turn a line into Y-bus entries).
%   Slides:  L8 sl.14-15, L11 sl.49-50
%   Example: Y = abcd2y(abcdPi(1e-4j, 5+40j, 1e-4j))
%   See also: abcd2z, ybus
  A = M(1,1); B = M(1,2); C = M(2,1); D = M(2,2);
  Y = [D/B, -(A*D - B*C)/B; -1/B, A/B];
end
