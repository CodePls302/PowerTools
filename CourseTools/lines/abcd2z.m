function Z = abcd2z(M)
%ABCD2Z  Convert an ABCD matrix to the Z-parameter matrix.
%
%   Usage:   Z = abcd2z(M)
%   Formula: z11 = A/C, z12 = (AD - BC)/C, z21 = 1/C, z22 = D/C   (needs C ~= 0)
%   Slides:  L8 sl.14-19
%   Example: Z = abcd2z(abcdT(1j, 0.01j, 1j))
%   See also: z2abcd, abcd2y
  A = M(1,1); B = M(1,2); C = M(2,1); D = M(2,2);
  Z = [A/C, (A*D - B*C)/C; 1/C, D/C];
end
