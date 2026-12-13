function varargout = sgCapability(V, Srated, Emax, R, Xs)
%SGCAPABILITY  Generator capability (P-Q) chart limits, per phase.
%
%   Usage:   r = sgCapability(V, Srated, Emax, R, Xs)      % per-phase V, S, E
%            sgCapability(...)                             % no output: draws the chart
%   Inputs:  V - bus phase voltage magnitude    Srated - per-phase VA rating (armature limit)
%            Emax - |E| at maximum field current (field limit)    R, Xs - armature R and Xs
%   Output:  struct r with curves (vectors): armature limit (Parm, Qarm),
%            field limit (Pfld, Qfld) for delta = 0..thz, stability-limit point Qstab = -V^2 sin(thz)/|Z|,
%            and Qmin_noField = -V^2/Xs (R = 0 under-excitation limit)
%   Formula: S = (V/|Z|)(E e^{j(thz - delta)} - V e^{j thz})  (field limit at E = Emax)
%   Slides:  L7 sl.128-130
%   Example: sgCapability(25e3, 25e6, 2*pi*60*1.4*100/sqrt(2), 0.4, 15.08)
%   See also: sgVcurve, sgSolve
  Z = R + 1j*Xs; Zm = abs(Z); thz = angle(Z);
  th = linspace(-pi/2, pi/2, 400);
  r.Parm = Srated*cos(th); r.Qarm = Srated*sin(th);
  d = linspace(0, thz, 400);
  r.Pfld = V/Zm*(Emax*cos(thz - d) - V*cos(thz));
  r.Qfld = V/Zm*(Emax*sin(thz - d) - V*sin(thz));
  r.Qstab = -V^2*sin(thz)/Zm;
  r.Qmin_noField = -V^2/Xs;
  if nargout
    varargout{1} = r;
  else
    m = r.Pfld >= 0;
    plot(r.Qarm/1e6, r.Parm/1e6, 'b', r.Qfld(m)/1e6, r.Pfld(m)/1e6, 'r', 'LineWidth', 1.8); hold on;
    plot([r.Qstab r.Qstab]/1e6, [0 Srated]/1e6, 'k--');
    grid on; axis equal; xlabel('Q per phase (Mvar)'); ylabel('P per phase (MW)');
    legend('armature limit', 'field limit', 'stability limit (\delta = \theta_z)', 'Location', 'best');
    title('Capability chart');
  end
end
