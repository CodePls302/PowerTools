function varargout = swingSim(H, f, Pm, PmaxPre, PmaxFault, PmaxPost, tc, tend, D)
%SWINGSIM  Time-domain swing curve (numerical solution of the swing equation, ode45).
%
%   Usage:   r = swingSim(H, f, Pm, PmaxPre, PmaxFault, PmaxPost, tc, tend)
%            r = swingSim(..., D)            % add damping
%            swingSim(...)                   % no output: plots delta(t)
%   Inputs:  H, f, Pm, PmaxPre, PmaxFault, PmaxPost - as in eac (pu, s, Hz)
%            tc   - clearing time (s) after the fault starts at t = 0 (Inf = never cleared)
%            tend - simulation end time (s)
%            D    - damping coefficient (pu), default 0
%   Output:  struct r: t (s), delta_deg, wdev (rad/s, speed deviation d(delta)/dt),
%            dpeak_deg, stable (1 if delta stays below 180 deg)
%   Model:   (2H/w0) d2delta/dt2 = Pm - Pmax(t) sin(delta) - (D/w0) d(delta)/dt,  start at delta0
%   Slides:  L11 sl.40-47, 60
%   Example: swingSim(5, 60, 0.8, 2, 0, 2, 0.20, 2)
%   See also: eac, synchCoef
  if nargin < 9, D = 0; end
  w0 = 2*pi*f;
  d0 = asin(Pm/PmaxPre);
  opt = odeset('RelTol', 1e-8, 'AbsTol', 1e-10);
  rhs = @(Pmx) @(t, x) [x(2); w0/(2*H)*(Pm - Pmx*sin(x(1)) - D*x(2)/w0)];
  if tc >= tend
    [t, x] = ode45(rhs(PmaxFault), [0 tend], [d0; 0], opt);
  else
    [t1, x1] = ode45(rhs(PmaxFault), [0 tc], [d0; 0], opt);
    [t2, x2] = ode45(rhs(PmaxPost), [tc tend], x1(end,:).', opt);
    t = [t1; t2(2:end)]; x = [x1; x2(2:end,:)];
  end
  r.t = t; r.delta_deg = x(:,1)*180/pi; r.wdev = x(:,2);
  r.dpeak_deg = max(r.delta_deg);
  r.stable = r.dpeak_deg < 180;
  if nargout
    varargout{1} = r;
  else
    plot(r.t, r.delta_deg, 'LineWidth', 1.8); grid on; hold on;
    xlabel('t (s)'); ylabel('\delta (deg)');
    title(sprintf('Swing curve, t_c = %g s, peak %.1f deg', tc, r.dpeak_deg));
  end
end
