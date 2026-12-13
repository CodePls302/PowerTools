function Y = ybus(br, N)
%YBUS  Bus (nodal) admittance matrix from a branch list.
%
%   Usage:   Y = ybus(br)          or   Y = ybus(br, N)
%   Input:   br - one row per branch:  [from  to  Zseries]   or   [from  to  Zseries  Ycharging]
%                 from/to = bus numbers 1..N;  to = 0 means a shunt element to ground (reference)
%                 Zseries   = series impedance (complex) of the branch
%                 Ycharging = TOTAL shunt admittance of a pi-model line (half placed at each end), optional
%            N  - number of buses (default: largest bus number in br)
%   Output:  Y - NxN complex matrix: Ykk = sum of admittances at bus k, Ykn = -(admittance k-n)
%   Slides:  L3 sl.48-54 (nodal analysis), L9 sl.32-35 (power-flow Y-bus)
%   Example: br = [1 2 0.02+0.06j; 2 3 0.01+0.03j; 1 3 0.08+0.24j; 3 0 -10j];
%            Y = ybus(br)
%   See also: nodal, powerFlowNR, gaussSeidel
  if nargin < 2, N = max(max(real(br(:,1:2)))); end
  Y = zeros(N);
  for k = 1:size(br, 1)
    i = real(br(k,1)); j = real(br(k,2)); y = 1/br(k,3);
    ysh = 0; if size(br, 2) >= 4, ysh = br(k,4)/2; end
    if j == 0
      Y(i,i) = Y(i,i) + y;
    elseif i == 0
      Y(j,j) = Y(j,j) + y;
    else
      Y(i,i) = Y(i,i) + y + ysh;  Y(j,j) = Y(j,j) + y + ysh;
      Y(i,j) = Y(i,j) - y;        Y(j,i) = Y(j,i) - y;
    end
  end
end
