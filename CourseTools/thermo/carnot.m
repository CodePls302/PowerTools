function eta = carnot(TH, TC, unit)
%CARNOT  Carnot (maximum possible) heat-engine efficiency.
%
%   Usage:   eta = carnot(TH, TC)          % temperatures in kelvin
%            eta = carnot(TH, TC, 'C')     % temperatures in Celsius (converted)
%   Output:  eta = 1 - TC/TH  (fraction)
%   Slides:  L1 sl.17-19  (note: the sl.19 example prints 68.5 %; (2300-293)/2300 = 87.3 %)
%   Example: eta = carnot(2300, 293)
%   See also: otto, rankine, brayton, fuelRate
  if nargin >= 3 && strcmpi(unit, 'C'), TH = TH + 273.15; TC = TC + 273.15; end
  eta = 1 - TC./TH;
end
