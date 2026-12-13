function varargout = slotTable(S, P, m, layers)
%SLOTTABLE  Slot-filling (winding layout) table, method of the lecture example.
%
%   Usage:   r = slotTable(S, P, m, layers)      % prints the table when called without output
%   Inputs:  S - slots   P - poles   m - phases (3)   layers - 1 or 2
%   Output:  struct r: spg (slots per group), k (coils per pole), gamma (mech deg/slot),
%            polePitch, coilPitch, phaseSpacing (all in slots), rho_deg (coil pitch, mech deg),
%            top, bottom (cell arrays of labels per slot, e.g. 'A1+' = phase A, pole 1, current out)
%            For 1 layer both coil sides go in 'top' and 'bottom' is empty.
%   Method:  spg = layers S/(m P); k = spg/2; rho = 360/P - k*gamma (coil pitch);
%            phases spaced 360/((P/2) m) mech deg; signs alternate + - + - by pole.
%   Slides:  L6 sl.41-45
%   Example: slotTable(48, 4, 3, 1)       % lecture example #1
%            slotTable(24, 4, 3, 2)
%   See also: windingFactor, mmfField
  r.spg = layers*S/m/P;
  r.k = r.spg/2;
  r.gamma = 360/S;
  alpha = 360/P;
  r.rho_deg = alpha - r.k*r.gamma;
  r.polePitch = round(alpha/r.gamma);
  r.coilPitch = round(r.rho_deg/r.gamma);
  r.phaseSpacing = round(360/((P/2)*m)/r.gamma);
  top = repmat({''}, 1, S); bot = repmat({''}, 1, S);
  ph = 'ABCDEF';
  wrap = @(s) mod(s - 1, S) + 1;
  clash = 0;
  for n = 1:m
    for pole = 1:P
      sgn = '+-'; sgn = sgn(mod(pole - 1, 2) + 1);
      nsg = '-+'; nsg = nsg(mod(pole - 1, 2) + 1);
      for c = 1:r.k
        sb = wrap(1 + (n - 1)*r.phaseSpacing + (pole - 1)*r.polePitch + (c - 1));
        st = wrap(sb + r.coilPitch);
        a = sprintf('%c%d%c', ph(n), pole, sgn); b = sprintf('%c%d%c', ph(n), pole, nsg);
        if layers == 1
          clash = clash + ~isempty(top{sb}) + ~isempty(top{st});
          top{sb} = a; top{st} = b;
        else
          clash = clash + ~isempty(bot{sb}) + ~isempty(top{st});
          bot{sb} = a; top{st} = b;
        end
      end
    end
  end
  r.top = top; r.bottom = bot; r.clashes = clash;
  if nargout
    varargout{1} = r;
  else
    fprintf('slots/group = %g, coils/pole k = %g, gamma = %g deg/slot\n', r.spg, r.k, r.gamma);
    fprintf('pole pitch = %d slots, coil pitch = %d slots (%g deg), phase spacing = %d slots\n', ...
            r.polePitch, r.coilPitch, r.rho_deg, r.phaseSpacing);
    if clash, fprintf('WARNING: %d slot positions were assigned twice - check S, P, layers\n', clash); end
    w = 12;
    for s0 = 1:w:S
      idx = s0:min(s0 + w - 1, S);
      fprintf('slot   '); fprintf('%5d', idx); fprintf('\n');
      fprintf('%-7s', ternary(layers == 1, 'side', 'top')); fprintf('%5s', top{idx}); fprintf('\n');
      if layers == 2, fprintf('bottom '); fprintf('%5s', bot{idx}); fprintf('\n'); end
      fprintf('\n');
    end
  end
end
function s = ternary(c, a, b)
  if c, s = a; else, s = b; end
end
