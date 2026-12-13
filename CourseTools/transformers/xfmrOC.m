function varargout = xfmrOC(Voc, Ioc, Poc, f)
%XFMROC  Open-circuit test -> core-loss resistance and magnetizing reactance.
%
%   Usage:   r = xfmrOC(Voc, Ioc, Poc, f)
%   Inputs:  Voc - test voltage (V RMS, on the side where it was measured)
%            Ioc - test current (A RMS)       Poc - measured power (W)       f - Hz
%   Output:  struct r: S, Q, pf, Rc (= Re, core-loss resistance), Xm, Lm (magnetizing)
%   Formula: Rc = V^2/P,  Q = sqrt((VI)^2 - P^2),  Xm = V^2/Q,  Lm = Xm/w
%   Notes:   Values are referred to the side the test was done on (usually the LV side).
%   Slides:  L4 sl.57
%   Example: r = xfmrOC(120, 0.65, 20, 60)
%   See also: xfmrSC, xfmrSolve
  r.S = Voc*Ioc;
  r.Q = sqrt(r.S^2 - Poc^2);
  r.pf = Poc/r.S;
  r.Rc = Voc^2/Poc;
  r.Xm = Voc^2/r.Q;
  r.Lm = r.Xm/(2*pi*f);
  if nargout, varargout{1} = r; else, pr(r, 'OC'); end
end
