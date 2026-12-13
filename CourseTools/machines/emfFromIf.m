function E = emfFromIf(If, LfM, f)
%EMFFROMIF  Internal EMF |E| (RMS, per phase) produced by a field current (linear machine).
%
%   Usage:   E = emfFromIf(If, LfM, f)
%   Inputs:  If - field current (A)   LfM - mutual inductance (H)   f - Hz
%   Output:  E = w LfM If/sqrt(2)
%   Slides:  L7 sl.38
%   Example: Emax = emfFromIf(100, 1.4, 60)
%   See also: fieldCurrent
  E = 2*pi*f*LfM*If/sqrt(2);
end
