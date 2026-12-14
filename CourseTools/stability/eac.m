function varargout = eac(Pm, PmaxPre, PmaxFault, PmaxPost, H, f, dc_deg)
%EAC  Equal-area criterion for one generator on an infinite bus.
%
%   Usage:   r = eac(Pm, PmaxPre, PmaxFault, PmaxPost, H, f)            % critical clearing
%            r = eac(Pm, PmaxPre, PmaxFault, PmaxPost, H, f, dc_deg)    % also check a clearing angle
%   Inputs:  Pm        - mechanical input power (pu, constant during the swing)
%            PmaxPre   - peak of the pre-fault power-angle curve (sets delta0)
%            PmaxFault - peak during the fault (0 for a bolted fault at the generator bus)
%            PmaxPost  - peak after the fault is cleared (= PmaxPre if the network is restored)
%            H - inertia constant (s, on the machine base)   f - system frequency (Hz)
%                Pass [] for H and f if you only need angles and areas: the times come back NaN.
%            dc_deg    - (optional) actual clearing angle to test
%   Output:  struct r:
%            d0_deg   = asin(Pm/PmaxPre)                         initial angle
%            dmax_deg = 180 - asin(Pm/PmaxPost)                  largest angle that can come back
%            dcr_deg  : cos(dcr) = [Pm(dmax - d0) + PmaxPost cos(dmax) - PmaxFault cos(d0)]
%                                   / (PmaxPost - PmaxFault)    critical clearing angle
%            tcr (s)  : PmaxFault = 0 -> sqrt(4 H (dcr - d0)/(w0 Pm)); otherwise by integrating
%                       the fault-on swing equation (2H/w0) d''= Pm - PmaxFault sin d
%            with dc_deg: A1 (accelerating area), A2avail (max decelerating area), stable (1/0),
%            dx_deg (largest swing reached if stable), tc (clearing time for that angle)
%   Notes:   Angles in degrees out; areas in pu*rad. w0 = 2 pi f.
%   Slides:  L11 sl.60-73
%   Example: r = eac(0.8, 2.0, 0, 2.0, 5, 60)
%            r = eac(0.8, 2.0, 0, 2.0, [], [])          % angles only (tcr = NaN)
%            r = eac(1.0, 2.0, 0.5, 1.5, 4, 60, 70)
%   See also: swingSim, synchCoef, sgPower
  if nargin < 6 || isempty(H) || isempty(f), H = NaN; f = NaN; end
  w0 = 2*pi*f;
  d0 = asin(Pm/PmaxPre);
  dmax = pi - asin(Pm/PmaxPost);
  r.d0_deg = d0*180/pi;
  r.dmax_deg = dmax*180/pi;
  c = (Pm*(dmax - d0) + PmaxPost*cos(dmax) - PmaxFault*cos(d0))/(PmaxPost - PmaxFault);
  if abs(c) > 1
    r.dcr_deg = NaN; r.tcr = NaN;
  else
    dcr = acos(c);
    r.dcr_deg = dcr*180/pi;
    r.tcr = timeToAngle(Pm, PmaxFault, H, w0, d0, dcr);
  end
  if nargin >= 7
    dc = dc_deg*pi/180;
    r.A1 = Pm*(dc - d0) + PmaxFault*(cos(dc) - cos(d0));
    r.A2avail = PmaxPost*(cos(dc) - cos(dmax)) - Pm*(dmax - dc);
    r.stable = r.A2avail >= r.A1;
    r.tc = timeToAngle(Pm, PmaxFault, H, w0, d0, dc);
    if r.stable
      g = @(dx) PmaxPost*(cos(dc) - cos(dx)) - Pm*(dx - dc) - r.A1;
      r.dx_deg = fzero(g, [dc, dmax])*180/pi;
    else
      r.dx_deg = NaN;
    end
  end
  if nargout, varargout{1} = r; else, pr(r, 'EAC'); end
end
function t = timeToAngle(Pm, Pf, H, w0, d0, dt)
  if isnan(H) || isnan(w0), t = NaN; return; end
  if Pf == 0
    t = sqrt(4*H*(dt - d0)/(w0*Pm));
    return
  end
  opt = odeset('RelTol', 1e-9, 'AbsTol', 1e-11);
  [tt, x] = ode45(@(t, x) [x(2); w0/(2*H)*(Pm - Pf*sin(x(1)))], [0 10], [d0; 0], opt);
  k = find(x(:,1) >= dt, 1);
  if isempty(k), t = Inf; else, t = interp1(x(k-1:k,1), tt(k-1:k), dt); end
end
