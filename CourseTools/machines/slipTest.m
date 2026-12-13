function Xq = slipTest(Imax, Imin, Xdu)
%SLIPTEST  Quadrature reactance from the slip test.
%
%   Usage:   Xq = slipTest(Imax, Imin, Xdu)
%   Inputs:  Imax, Imin - largest and smallest stator current during the slip test
%            Xdu - unsaturated direct-axis reactance (from the OC/SC tests)
%   Output:  Xq = Xdu * Imin/Imax
%   Slides:  L7 sl.61
%   Example: Xq = slipTest(10, 5, 24.5)       % 12.25 ohm
%   See also: xsFromTests, salientP
  Xq = Xdu*Imin/Imax;
end
