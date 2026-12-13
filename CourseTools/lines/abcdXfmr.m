function M = abcdXfmr(a)
%ABCDXFMR  ABCD matrix of an ideal transformer, a = N1/N2.
%
%   Usage:   M = abcdXfmr(a)
%   Output:  M = [a 0; 0 1/a]
%   Slides:  L8 sl.12
%   Example: M = abcdXfmr(1/10)       % 1:10 step-up
%   See also: abcdSeries, referZ
  M = [a 0; 0 1/a];
end
