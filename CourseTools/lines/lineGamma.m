function varargout = lineGamma(R, L, C, G, f)
%LINEGAMMA  Characteristic impedance, propagation constant and wavelength of a line.
%
%   Usage:   r = lineGamma(R, L, C, G, f)        % per-length values (e.g. per meter)
%   Output:  struct r: z, y (per length), Z0, gam, alpha (Np/length), beta (rad/length),
%            lambda = 2 pi/beta (wavelength), vp = w/beta (phase velocity)
%   Slides:  L8 sl.3-9, 73
%   Example: r = lineGamma(0, 1e-6, 11e-12, 0, 60)     % lambda about 4.8e6 m
%   See also: abcdLine
  w = 2*pi*f;
  r.z = R + 1j*w*L; r.y = G + 1j*w*C;
  r.Z0 = sqrt(r.z/r.y); r.gam = sqrt(r.z*r.y);
  r.alpha = real(r.gam); r.beta = imag(r.gam);
  r.lambda = 2*pi/r.beta; r.vp = w/r.beta;
  if nargout, varargout{1} = r; else, pr(r, 'line'); end
end
