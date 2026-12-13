function varargout = powerFlowNR(Y, type, V0, Psch, Qsch, tol, maxit)
%POWERFLOWNR  Newton-Raphson power flow (polar form) with slack, PV and PQ buses.
%
%   Usage:   r = powerFlowNR(Y, type, V0, Psch, Qsch)
%            r = powerFlowNR(Y, type, V0, Psch, Qsch, tol, maxit)
%   Inputs:  Y    - NxN bus admittance matrix (see ybus)
%            type - N-vector: 1 = slack (swing), 2 = PV (voltage controlled), 3 = PQ (load)
%            V0   - N-vector starting voltages; slack = its fixed phasor, PV = |V| to hold,
%                   PQ = flat-start guess (e.g. 1)
%            Psch, Qsch - N-vectors of SCHEDULED NET injections = generation - load
%                   (loads negative). Ignored where not specified: P at slack, Q at slack and PV.
%            tol - max mismatch (default 1e-8, in the units of Psch)   maxit - default 30
%   Output:  struct r: V (bus phasors), S (net injections at the solution, incl. slack and PV Q),
%            iter, mismatch (history), J (last Jacobian), converged
%   Method:  mismatch dS = Ssch - V conj(Y V); J from dS/d(angle), dS/d|V|; rows P (PV+PQ),
%            Q (PQ); columns angle (PV+PQ), |V| (PQ);  J dx = dy
%   Slides:  L9 sl.22-28 (NR), 30-35, 45-48
%   Example: Y = ybus([1 2 0.02+0.06j; 1 3 0.08+0.24j; 2 3 0.06+0.18j]);
%            r = powerFlowNR(Y, [1 2 3], [1.05 1.02 1], [0 0.4 -0.6], [0 0 -0.25])
%   See also: gaussSeidel, ybus
  if nargin < 6 || isempty(tol), tol = 1e-8; end
  if nargin < 7 || isempty(maxit), maxit = 30; end
  N = size(Y, 1); type = type(:); V = V0(:); Psch = Psch(:); Qsch = Qsch(:);
  pv = find(type == 2); pq = find(type == 3);
  ang = [pv; pq]; mag = pq;
  r.mismatch = []; r.converged = false;
  for it = 0:maxit
    I = Y*V; S = V.*conj(I);
    dy = [Psch(ang) - real(S(ang)); Qsch(mag) - imag(S(mag))];
    r.mismatch(end+1) = max(abs([dy; 0]));
    if r.mismatch(end) < tol, r.converged = true; break; end
    Vn = V./abs(V);
    dSda = 1j*diag(V)*conj(diag(I) - Y*diag(V));
    dSdm = diag(V)*conj(Y*diag(Vn)) + conj(diag(I))*diag(Vn);
    J = [real(dSda(ang, ang)) real(dSdm(ang, mag)); imag(dSda(mag, ang)) imag(dSdm(mag, mag))];
    dx = J \ dy;
    na = numel(ang);
    th = angle(V); Vm = abs(V);
    th(ang) = th(ang) + dx(1:na);
    Vm(mag) = Vm(mag) + dx(na+1:end);
    V = Vm.*exp(1j*th);
  end
  r.V = V; r.S = V.*conj(Y*V); r.iter = it;
  if exist('J', 'var'), r.J = J; end
  if nargout
    varargout{1} = r;
  else
    fprintf('Newton-Raphson: %d iterations, converged = %d\n', r.iter, r.converged);
    for k = 1:N
      fprintf(' bus %d: |V| = %.5f @ %8.4f deg   P = %9.5g   Q = %9.5g\n', k, abs(V(k)), angle(V(k))*180/pi, real(r.S(k)), imag(r.S(k)));
    end
  end
end
