function If = fieldCurrent(E, LfM, f)
%FIELDCURRENT  Field current needed for an internal EMF |E| (linear, unsaturated machine).
%
%   Usage:   If = fieldCurrent(E, LfM, f)
%   Inputs:  E - |E| per-phase RMS EMF (V)   LfM - rotor-stator mutual inductance (H)   f - Hz
%   Output:  If - DC field current (A)
%   Formula: |E|rms = w LfM If/sqrt(2)  ->  If = sqrt(2)|E|/(w LfM)
%   Slides:  L7 sl.38
%   Example: If = fieldCurrent(30e3, 1.4, 60)
%   See also: emfFromIf, sgSolve
  If = sqrt(2)*abs(E)./(2*pi*f*LfM);
end
