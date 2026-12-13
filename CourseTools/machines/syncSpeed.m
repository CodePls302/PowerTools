function varargout = syncSpeed(f, poles)
%SYNCSPEED  Synchronous speed of a machine (also the speed of the rotating stator MMF).
%
%   Usage:   r = syncSpeed(f, poles)      or   [ns_rpm, wm] = syncSpeed(f, poles)
%   Inputs:  f - electrical frequency (Hz)    poles - number of poles (p, an even number)
%   Output:  ns_rpm = 120 f/p (rpm),  wm = 4 pi f/p (mechanical rad/s),  we = 2 pi f
%            (struct r with the same fields when one output or none is requested)
%   Slides:  L7 sl.16-17, L6 sl.49, 52
%   Example: [ns, wm] = syncSpeed(60, 6)      % 1200 rpm, 125.66 rad/s
%   See also: mmfField
  r.ns_rpm = 120*f/poles;
  r.wm = 4*pi*f/poles;
  r.we = 2*pi*f;
  if nargout >= 2, varargout = {r.ns_rpm, r.wm}; elseif nargout == 1, varargout{1} = r; else, pr(r, 'sync'); end
end
