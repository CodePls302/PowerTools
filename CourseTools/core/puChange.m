function Znew = puChange(Zold, Sold, Vold, Snew, Vnew)
%PUCHANGE  Move a per-unit impedance to a new base.
%
%   Usage:   Znew = puChange(Zold_pu, Sold, Vold, Snew, Vnew)
%   Inputs:  Zold_pu - impedance in pu on the old base
%            Sold, Vold - old base power and voltage
%            Snew, Vnew - new base power and voltage
%   Output:  Znew - pu impedance on the new base:  Zold*(Vold/Vnew)^2*(Snew/Sold)
%   Example: Xpu = puChange(0.1j, 50e6, 13.8e3, 100e6, 13.8e3)   % = 0.2j
%   See also: puBase
  Znew = Zold*(Vold/Vnew)^2*(Snew/Sold);
end
