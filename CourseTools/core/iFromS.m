function I = iFromS(S, V)
%IFROMS  Current phasor that carries complex power S at voltage V:  I = conj(S/V).
%
%   Usage:   I = iFromS(S, V)
%   Inputs:  S - complex power (per phase for a per-phase circuit)
%            V - voltage phasor across which S is delivered (RMS)
%   Output:  I - current phasor (RMS); lagging current for Q > 0
%   Example: I = iFromS(sPF(10e6, 0.8, 'lead'), 25e3)   % per-phase generator current
%   See also: sPF, cpow
  I = conj(S ./ V);
end
