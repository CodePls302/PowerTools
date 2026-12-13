function printAbcd(M, name)
%PRINTABCD  Print a 2x2 ABCD matrix in polar form with units.
%
%   Usage:   printAbcd(M)    or   printAbcd(M, 'name')
%   Output:  lines like  "M A = 0.98 @ 0.5 deg",  "M B = 41.2 ohm @ 85 deg",  C in S, D unitless
%   Example: printAbcd(abcdLine(0.03e-3,1e-6,11e-12,0,100e3,60), 'Line')
%   See also: pr
  if nargin < 2, name = inputname(1); if isempty(name), name = 'M'; end, end
  u = {'', ' ohm'; ' S', ''};
  lab = {'A', 'B'; 'C', 'D'};
  for i = 1:2
    for k = 1:2
      v = M(i,k);
      if abs(v) < 1e-12
        fprintf('%s %s = 0%s\n', name, lab{i,k}, u{i,k});
      else
        fprintf('%s %s = %.5g%s @ %.4f deg\n', name, lab{i,k}, abs(v), u{i,k}, angle(v)*180/pi);
      end
    end
  end
end
