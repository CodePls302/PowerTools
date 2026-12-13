function M = z2abcd(Z)
%Z2ABCD  Convert Z parameters to an ABCD matrix.
%
%   Usage:   M = z2abcd(Z)
%   Formula: A = z11/z21, B = (z11 z22 - z12 z21)/z21, C = 1/z21, D = z22/z21
%   Notes:   The L8 sl.16 summary box writes A = z11/z12, which matches only for reciprocal
%            networks (z12 = z21). This function uses z21, which is always correct.
%   Slides:  L8 sl.14-19
%   Example: M = z2abcd([10 5; 5 10])
%   See also: abcd2z
  dz = Z(1,1)*Z(2,2) - Z(1,2)*Z(2,1);
  M = [Z(1,1)/Z(2,1), dz/Z(2,1); 1/Z(2,1), Z(2,2)/Z(2,1)];
end
