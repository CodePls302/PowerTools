function Xp = parallelCompX(Zin)
%PARALLELCOMPX  Parallel reactance that makes an input impedance purely resistive.
%
%   Usage:   Xp = parallelCompX(Zin)
%   Input:   Zin = Rin + jXin (e.g. zin(M, ZL) of a loaded line)
%   Output:  Xp (ohm): place jXp in parallel with Zin. Xp < 0 means a capacitor, > 0 an inductor.
%   Formula: Xp = -(Rin^2 + Xin^2)/Xin = -Rin^2/Xin - Xin
%   Slides:  L11 sl.18-22
%   Example: M = abcdLine(0, 1e-6, 11e-12, 0, 100e3, 60); Zi = zin(M, 300 + 100j);
%            Xp = parallelCompX(Zi); Zc = par(Zi, 1j*Xp)        % Zc is real
%   See also: zin, par
  Xp = -(real(Zin).^2 + imag(Zin).^2)./imag(Zin);
end
