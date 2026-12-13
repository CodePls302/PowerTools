function pr(x, label, units)
%PR  Print numbers, phasors, matrices or whole result structs in readable form.
%
%   Usage:   pr(x)                  % label taken from the variable name
%            pr(x, 'label')
%            pr(x, 'label', 'units')
%            pr(resultStruct)       % prints every field of a solver result
%   Inputs:  x     - real or complex scalar/array, or a struct (fields printed one by one)
%            label - text printed before the value (default: variable name)
%            units - unit text printed after the value, e.g. 'V', 'A', 'ohm'
%   Output:  printed lines. Complex values show polar AND rectangular form:
%              I = 12.0256 @ -3.741 deg   (12 - 0.78459j) A
%            Real values print as  P = 1200 W.  Arrays print one element per line.
%   Notes:   Works in MATLAB and Octave (unlike course/printPolar, which is MATLAB-only).
%   Example: I = (ph(1.2,30) - 1)/(0.5j); pr(I, 'I', 'pu')
%   See also: ph, printPolar, printAbcd
  if nargin < 2 || isempty(label)
    label = inputname(1);
    if isempty(label), label = 'ans'; end
  end
  if nargin < 3, units = ''; end
  if ~isempty(units), units = [' ' units]; end
  if isstruct(x)
    f = fieldnames(x);
    for k = 1:numel(f)
      v = x.(f{k});
      if isnumeric(v) || islogical(v) || isstruct(v)
        if isempty(v), continue; end
        if numel(v) > 12 && ~isstruct(v)
          fprintf('%s.%s = [%dx%d array]\n', label, f{k}, size(v,1), size(v,2));
        else
          pr(v, [label '.' f{k}]);
        end
      elseif ischar(v)
        fprintf('%s.%s = %s\n', label, f{k}, v);
      end
    end
    return
  end
  if ischar(x), fprintf('%s = %s\n', label, x); return; end
  x = double(x);
  n = numel(x);
  for k = 1:n
    if n == 1
      lab = label;
    elseif isvector(x)
      lab = sprintf('%s(%d)', label, k);
    else
      [i, j] = ind2sub(size(x), k);
      lab = sprintf('%s(%d,%d)', label, i, j);
    end
    v = x(k);
    if isreal(v) || abs(imag(v)) < 1e-12*max(1, abs(real(v)))
      fprintf('%s = %.6g%s\n', lab, real(v), units);
    else
      fprintf('%s = %.6g @ %.4f deg   (%.6g %s %.6gj)%s\n', lab, abs(v), angle(v)*180/pi, ...
              real(v), char(43 + 2*(imag(v) < 0)), abs(imag(v)), units);
    end
  end
end
