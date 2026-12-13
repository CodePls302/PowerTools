function varargout = vvRating(Seach)
%VVRATING  Capacity of an open-delta (V-V) bank built from two single-phase transformers.
%
%   Usage:   r = vvRating(Seach)
%   Input:   Seach - VA rating of ONE single-phase transformer
%   Output:  struct r: Svv = sqrt(3)*Seach (max 3-phase load), Sdd = 3*Seach (full delta-delta),
%            ratio = Svv/Sdd = 0.577, perUnitUse = Svv/(2*Seach) = 0.866 (use of installed kVA)
%   Slides:  L5 sl.28-30
%   Example: r = vvRating(50e3)
%   See also: xfmr3ph, bankNodal
  r.Svv = sqrt(3)*Seach;
  r.Sdd = 3*Seach;
  r.ratio = r.Svv/r.Sdd;
  r.perUnitUse = r.Svv/(2*Seach);
  if nargout, varargout{1} = r; else, pr(r, 'VV'); end
end
