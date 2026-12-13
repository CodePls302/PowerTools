function varargout = twoWattmeter(Vabc, Iabc)
%TWOWATTMETER  Two-wattmeter readings (meters on lines A and B, common lead on C).
%
%   Usage:   r = twoWattmeter(Vabc, Iabc)
%   Inputs:  Vabc - 3-vector of phase voltages (w.r.t. any common reference)
%            Iabc - 3-vector of line currents (into the load)
%   Output:  struct r: W1 = Re{Vac Ia*}, W2 = Re{Vbc Ib*}, P = W1 + W2,
%            Pcheck = Re{sum V I*} (equals P for a 3-wire load),
%            Qbal = sqrt(3)(W1 - W2) (reactive power, valid for a BALANCED positive-sequence load)
%   Slides:  L3 sl.43-46
%   Example: V = abcSet(ph(120,0)); I = V/(10+5j); r = twoWattmeter(V, I)
%   See also: threePhaseYY, cpow
  V = Vabc(:); I = Iabc(:);
  r.W1 = real((V(1) - V(3))*conj(I(1)));
  r.W2 = real((V(2) - V(3))*conj(I(2)));
  r.P = r.W1 + r.W2;
  r.Pcheck = real(sum(V.*conj(I)));
  r.Qbal = sqrt(3)*(r.W1 - r.W2);
  if nargout, varargout{1} = r; else, pr(r, 'twoWattmeter'); end
end
