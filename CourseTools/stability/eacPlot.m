function r = eacPlot(Pm, PmaxPre, PmaxFault, PmaxPost, dc_deg, H, f)
%EACPLOT  Draw the equal-area picture: power curves with the shaded areas A1 and A2.
%
%   Usage:   eacPlot(Pm, PmaxPre, PmaxFault, PmaxPost)                  % clear at the critical angle
%            eacPlot(Pm, PmaxPre, PmaxFault, PmaxPost, dc_deg)          % clear at your angle
%            eacPlot(Pm, PmaxPre, PmaxFault, PmaxPost, dc_deg, H, f)    % also clearing times
%            eacPlot(Pm, PmaxPre, PmaxFault, PmaxPost, [], H, f)        % critical angle + times
%            r = eacPlot(...)                                           % also return the eac results
%   Inputs:  Pm - mechanical power (pu)   PmaxPre, PmaxFault, PmaxPost - curve peaks (pu)
%            dc_deg - clearing angle in degrees ([] or omitted: critical clearing angle)
%            H - inertia constant (s)   f - frequency (Hz). Optional: without them the angles and
%                areas are still exact, but r.tcr and r.tc are NaN (no time is computed).
%   Output:  a figure with the before/during/after curves, the Pm line,
%            A1 (red, speed gained during the fault: Pm above the fault curve, d0 -> dc)
%            A2 (green, speed removed after clearing: post curve above Pm, dc -> stop angle),
%            vertical lines at d0, dc and dmax; title says stable/unstable (and tc if H, f given).
%            r = eac(...) result struct: d0_deg, dmax_deg, dcr_deg, tcr, A1, A2avail, stable,
%            dx_deg (where the rotor stops), tc (time to reach dc)
%   Notes:   Stable if the green area can grow as large as the red one before dmax.
%            If unstable, A2 is drawn up to dmax (all the slowing-down area there is).
%   Slides:  L11 sl.61-71
%   Example: eacPlot(1.0, 1.729, 0.711, 1.729, 100)
%            r = eacPlot(1.0, 1.729, 0.711, 1.729, [], 5, 60)    % critical case, tcr in r.tcr
%   See also: eac, swingSim
  if nargin < 6, H = []; end
  if nargin < 7, f = []; end
  if nargin < 5 || isempty(dc_deg)
    q = eac(Pm, PmaxPre, PmaxFault, PmaxPost, H, f);
    dc_deg = q.dcr_deg;
  end
  r = eac(Pm, PmaxPre, PmaxFault, PmaxPost, H, f, dc_deg);
  if r.stable, dend = r.dx_deg; else, dend = r.dmax_deg; end

  figure; hold on; grid on;
  d1 = linspace(r.d0_deg, dc_deg, 200);
  fill([d1 fliplr(d1)], [Pm*ones(size(d1)) fliplr(PmaxFault*sind(d1))], [1 0.6 0.6], 'EdgeColor', 'none');
  d2 = linspace(dc_deg, dend, 200);
  fill([d2 fliplr(d2)], [PmaxPost*sind(d2) Pm*ones(size(d2))], [0.6 0.9 0.6], 'EdgeColor', 'none');
  d = 0:0.5:180;
  plot(d, PmaxPre*sind(d), 'b', 'LineWidth', 2);
  plot(d, PmaxFault*sind(d), 'r', 'LineWidth', 2);
  plot(d, PmaxPost*sind(d), 'g--', 'LineWidth', 2);
  plot([0 180], [Pm Pm], 'k', 'LineWidth', 1.5);
  yl = [0 1.1*max([PmaxPre PmaxPost Pm])];
  plot([r.d0_deg r.d0_deg], yl, 'k:'); plot([dc_deg dc_deg], yl, 'm:', 'LineWidth', 1.5);
  plot([r.dmax_deg r.dmax_deg], yl, 'k:');
  ylim(yl); xlim([0 180]);
  xlabel('\delta (deg)'); ylabel('P (pu)');
  legend('A_1 (speed gained)', 'A_2 (speed removed)', 'before fault', 'during fault', 'after fault', 'P_m', ...
         '\delta_0', '\delta_c (clearing)', '\delta_{max}', 'Location', 'eastoutside');
  if isnan(r.tc), tstr = ''; else, tstr = sprintf(' (t_c = %.1f ms)', 1e3*r.tc); end
  if r.stable
    title(sprintf('Clear at %.1f deg%s: STABLE, A_1 = %.3f, rotor stops at %.1f deg', dc_deg, tstr, r.A1, r.dx_deg));
  else
    title(sprintf('Clear at %.1f deg%s: UNSTABLE, A_1 = %.3f > A_2 available = %.3f', dc_deg, tstr, r.A1, r.A2avail));
  end
end
