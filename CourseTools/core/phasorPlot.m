function phasorPlot(Z, labels, tails)
%PHASORPLOT  Draw complex numbers as phasor arrows (optionally tip-to-tail).
%
%   Usage:   phasorPlot(Z)                     % arrows from the origin
%            phasorPlot(Z, labels)             % labels: cell array, e.g. {'V','E''','I'}
%            phasorPlot(Z, labels, tails)      % tails: start point of each arrow (complex)
%   Inputs:  Z - vector of complex numbers (phasors)
%            labels - cell array of text, one per phasor (optional)
%            tails  - complex start point of each arrow; use the tip of another phasor to draw
%                     KVL tip-to-tail (default all 0)
%   Output:  a figure (adds to the current axes; call figure first for a new one)
%   Example: E = ph(1.2,30); V = 1; I = (E - V)/0.5j;
%            phasorPlot([V E I], {'V','E''','I'})
%            phasorPlot([V E 0.5j*I], {'V','E''','jXI'}, [0 0 V])
%   See also: ph, pr
  n = numel(Z);
  if nargin < 2 || isempty(labels), labels = repmat({''}, 1, n); end
  if nargin < 3 || isempty(tails),  tails  = zeros(1, n);        end

  hold on; axis equal; grid on;
  c = lines(n);                                  % one color per phasor
  L = 0.08 * max(abs([Z(:); Z(:) + tails(:)]));  % arrowhead length scales with the plot
  for k = 1:n
    p0 = tails(k);  p1 = tails(k) + Z(k);
    u  = (p1 - p0) / abs(p1 - p0);               % unit direction of the arrow
    h  = p1 - L * u * exp(1j*[pi/7, -pi/7]);     % the two arrowhead points
    plot(real([p0 p1 NaN h(1) p1 h(2)]), imag([p0 p1 NaN h(1) p1 h(2)]), ...
         'Color', c(k,:), 'LineWidth', 2);
    if tails(k) == 0, at = p1; else, at = (p0 + p1)/2; end   % tip-to-tail arrows: label at the middle
    text(real(at), imag(at), ['  ' labels{k}], 'Color', c(k,:), 'FontSize', 12);
  end
  xlabel('Real'); ylabel('Imaginary');
end
