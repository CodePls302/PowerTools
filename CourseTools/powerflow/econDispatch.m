function varargout = econDispatch(PL, b, c, B, Pmin, Pmax)
%ECONDISPATCH  Economic dispatch by equal incremental cost (lambda), optional losses and limits.
%
%   Usage:   r = econDispatch(PL, b, c)                 % no losses
%            r = econDispatch(PL, b, c, B)              % losses Ploss = sum(B_k P_k^2)
%            r = econDispatch(PL, b, c, B, Pmin, Pmax)  % generator limits
%   Inputs:  PL - load power   b, c - cost coefficients per plant: C_k = a_k + b_k P_k + c_k P_k^2
%                 (dC_k/dP_k = b_k + 2 c_k P_k; use c = 0 for a constant incremental cost)
%            B  - loss coefficients (vector, same length; default 0)
%            Pmin, Pmax - limits (default 0 and Inf)
%   Output:  struct r: P (plant outputs), lambda, Ploss, penalty L_k = 1/(1 - 2 B_k P_k),
%            incCost = dC/dP, cost = sum(b P + c P^2) (excludes constant a_k), eta = PL/sum(P)
%   Method:  optimum: (b_k + 2 c_k P_k) L_k = lambda  ->  P_k = (lambda - b_k)/(2 c_k + 2 lambda B_k),
%            clipped to limits; lambda found by bisection so that sum(P) - Ploss = PL
%   Slides:  L9 sl.50-58
%   Example: r = econDispatch(100e3, [0.25 0.10 0.30 0.50], [0 0 0 0], [12 30 5 2]*1e-6)
%   See also: lineLoss
  n = numel(b); b = b(:).'; c = c(:).';
  if nargin < 4 || isempty(B), B = zeros(1, n); end
  if nargin < 5 || isempty(Pmin), Pmin = zeros(1, n); end
  if nargin < 6 || isempty(Pmax), Pmax = Inf(1, n); end
  B = B(:).'; Pmin = Pmin(:).' .* ones(1, n); Pmax = Pmax(:).' .* ones(1, n);
  if all(c == 0) && all(B == 0)
    error('econDispatch: with c = 0 and no losses the cheapest plant takes all load (no unique lambda).');
  end
  Pof = @(lam) min(max((lam - b)./(2*c + 2*lam*B), Pmin), Pmax);
  bal = @(lam) sum(Pof(lam)) - sum(B.*Pof(lam).^2) - PL;
  lo = min(b) + eps; hi = max(b) + 1;
  while bal(hi) < 0 && hi < 1e12, hi = 2*hi; end
  for k = 1:200
    mid = (lo + hi)/2;
    if bal(mid) > 0, hi = mid; else, lo = mid; end
  end
  r.lambda = (lo + hi)/2;
  r.P = Pof(r.lambda);
  r.Ploss = sum(B.*r.P.^2);
  r.penalty = 1./(1 - 2*B.*r.P);
  r.incCost = b + 2*c.*r.P;
  r.cost = sum(b.*r.P + c.*r.P.^2);
  r.eta = PL/sum(r.P);
  if nargout, varargout{1} = r; else, pr(r, 'dispatch'); end
end
