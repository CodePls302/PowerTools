function varargout = mmfField(Fm, m, P, wt_deg, theta_deg)
%MMFFIELD  Air-gap MMF of an m-phase winding: superposition of the phase MMFs at one instant.
%
%   Usage:   r = mmfField(Fm, m, P, wt_deg)                 % theta = 0..360 mech deg
%            r = mmfField(Fm, m, P, wt_deg, theta_deg)
%            mmfField(...)                                  % no output: plots phases + total
%   Inputs:  Fm - peak MMF of ONE phase (A-turns)   m - phases (2 or 3, any m >= 2)
%            P - poles   wt_deg - electrical time angle w*t (deg)   theta_deg - mechanical angles (deg)
%   Output:  struct r: theta_deg, Fphase (m x N), F (total), Fpeak, thetaPeak_deg (mech),
%            Fexpected = (m/2) Fm  (3/2 Fm for 3 phases, Fm for 2 phases)
%   Model:   phase k (k = 0..m-1) shifted by s = 360/m deg (90 deg for 2 phases) in space AND time:
%            F_k = Fm cos(wt - k s) cos(P theta/2 - k s).  The total rotates at 120 f/P rpm;
%            swapping two phases reverses the direction.
%   Slides:  L6 sl.36-39, 47-51
%   Example: mmfField(100, 3, 2, 0); hold on; mmfField(100, 3, 2, 30)
%   See also: syncSpeed, windingFactor, slotTable
  if nargin < 5, theta_deg = linspace(0, 360, 721); end
  if m == 2, s = 90; else, s = 360/m; end
  th = theta_deg(:).'*pi/180; wt = wt_deg*pi/180; sr = s*pi/180;
  r.theta_deg = theta_deg(:).';
  r.Fphase = zeros(m, numel(th));
  for k = 0:m-1
    r.Fphase(k+1,:) = Fm*cos(wt - k*sr)*cos(P*th/2 - k*sr);
  end
  r.F = sum(r.Fphase, 1);
  [r.Fpeak, i] = max(r.F);
  r.thetaPeak_deg = r.theta_deg(i);
  r.Fexpected = m/2*Fm;
  if nargout
    varargout{1} = r;
  else
    plot(r.theta_deg, r.Fphase, '--', r.theta_deg, r.F, 'k', 'LineWidth', 1.5); grid on;
    xlabel('\theta (mechanical deg)'); ylabel('MMF (A-turns)');
    title(sprintf('\\omega t = %g deg: peak %.4g at %.4g deg', wt_deg, r.Fpeak, r.thetaPeak_deg));
  end
end
