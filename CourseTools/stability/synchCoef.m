function varargout = synchCoef(Pmax, d0_deg, H, f)
%SYNCHCOEF  Synchronizing power coefficient and small-signal swing frequency.
%
%   Usage:   r = synchCoef(Pmax, d0_deg, H, f)
%   Inputs:  Pmax - peak of the power-angle curve (pu)   d0_deg - operating angle (deg)
%            H - inertia constant (s)   f - Hz
%   Output:  struct r: Sp = Pmax cos(d0)  (> 0 stable, < 0 unstable),
%            wn = sqrt(w0 Sp/(2H)) (rad/s), fn = wn/(2 pi) (Hz), T = 1/fn (s)
%   Slides:  L11 sl.54-59
%   Example: r = synchCoef(2, 30, 5, 60)
%   See also: eac, swingSim
  w0 = 2*pi*f;
  r.Sp = Pmax*cos(d0_deg*pi/180);
  r.wn = sqrt(w0*r.Sp/(2*H));
  r.fn = r.wn/(2*pi);
  r.T = 1/r.fn;
  if nargout, varargout{1} = r; else, pr(r, 'synch'); end
end
