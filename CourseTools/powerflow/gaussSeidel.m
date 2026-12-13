function varargout = gaussSeidel(Y, type, V0, Psch, Qsch, tol, maxit, accel)
%GAUSSSEIDEL  Gauss-Seidel power flow with slack, PV and PQ buses.
%
%   Usage:   r = gaussSeidel(Y, type, V0, Psch, Qsch)
%            r = gaussSeidel(Y, type, V0, Psch, Qsch, tol, maxit, accel)
%   Inputs:  same as powerFlowNR; tol on the voltage change (default 1e-8), maxit (default 500),
%            accel - acceleration factor (default 1; 1.4-1.6 speeds it up)
%   Output:  struct r: V, S (net injections), iter, dVmax (history), converged
%   Method:  V_k <- (1/Ykk) [ (P_k - jQ_k)/conj(V_k) - sum_{n~=k} Ykn V_n ];
%            PV bus: Q_k = -Im{conj(V_k) sum Ykn V_n} first, then |V_k| reset to the spec
%   Slides:  L9 sl.19-21 (Gauss-Seidel), 36-44
%   Example: Y = ybus([1 2 0.02+0.06j; 1 3 0.08+0.24j; 2 3 0.06+0.18j]);
%            r = gaussSeidel(Y, [1 2 3], [1.05 1.02 1], [0 0.4 -0.6], [0 0 -0.25])
%   See also: powerFlowNR, ybus
  if nargin < 6 || isempty(tol), tol = 1e-8; end
  if nargin < 7 || isempty(maxit), maxit = 500; end
  if nargin < 8 || isempty(accel), accel = 1; end
  N = size(Y, 1); type = type(:); V = V0(:); Psch = Psch(:); Qsch = Qsch(:);
  Vspec = abs(V);
  r.dVmax = []; r.converged = false;
  for it = 1:maxit
    Vold = V;
    for k = 1:N
      if type(k) == 1, continue; end
      Q = Qsch(k);
      if type(k) == 2, Q = -imag(conj(V(k))*(Y(k,:)*V)); end
      s = Y(k,:)*V - Y(k,k)*V(k);
      Vnew = ((Psch(k) - 1j*Q)/conj(V(k)) - s)/Y(k,k);
      if type(k) == 2
        Vnew = Vspec(k)*Vnew/abs(Vnew);
      else
        Vnew = V(k) + accel*(Vnew - V(k));
      end
      V(k) = Vnew;
    end
    r.dVmax(end+1) = max(abs(V - Vold));
    if r.dVmax(end) < tol, r.converged = true; break; end
  end
  r.V = V; r.S = V.*conj(Y*V); r.iter = it;
  if nargout
    varargout{1} = r;
  else
    fprintf('Gauss-Seidel: %d iterations, converged = %d\n', r.iter, r.converged);
    for k = 1:N
      fprintf(' bus %d: |V| = %.5f @ %8.4f deg   P = %9.5g   Q = %9.5g\n', k, abs(V(k)), angle(V(k))*180/pi, real(r.S(k)), imag(r.S(k)));
    end
  end
end
