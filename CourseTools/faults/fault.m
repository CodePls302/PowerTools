function varargout = fault(type, Vf, Z0, Z1, Z2, Zf)
%FAULT  Fault currents and voltages from the sequence networks (Thevenin at the fault point).
%
%   Usage:   r = fault(type, Vf, Z0, Z1, Z2)          % bolted fault (Zf = 0)
%            r = fault(type, Vf, Z0, Z1, Z2, Zf)
%   Inputs:  type - 'SLG' (phase a to ground), 'LL' (b to c), 'DLG' (b and c to ground), '3PH'
%            Vf   - pre-fault phase-a voltage at the fault point (positive-sequence Thevenin source)
%            Z0, Z1, Z2 - zero, positive, negative sequence Thevenin impedances seen from the fault
%                         (Z0 includes 3*Zn of grounded neutrals; ungrounded/delta -> Z0 = Inf)
%            Zf   - fault impedance (SLG, DLG: to ground; LL: between b and c; 3PH: per phase)
%   Output:  struct r: I012, Iabc (fault currents leaving the network, per phase),
%            V012, Vabc (phase voltages at the fault point), If (fault current magnitude:
%            SLG |Ia| = 3|I0|, LL |Ib|, DLG |Ib + Ic| = 3|I0| into ground, 3PH |Ia|)
%   Formula: SLG: I0 = I1 = I2 = Vf/(Z0 + Z1 + Z2 + 3Zf)
%            LL : I1 = -I2 = Vf/(Z1 + Z2 + Zf), I0 = 0
%            DLG: I1 = Vf/(Z1 + Z2 || (Z0 + 3Zf)), I2 = -I1 (Z0+3Zf)/(Z2+Z0+3Zf), I0 = -I1 Z2/(Z2+Z0+3Zf)
%            3PH: I1 = Vf/(Z1 + Zf)
%            V0 = -Z0 I0, V1 = Vf - Z1 I1, V2 = -Z2 I2;  phase values = A * sequence values
%   Slides:  L10 sl.26-44
%   Example: r = fault('SLG', 200, 10.8+1j, 7.2+0.4j, 7.2+0.4j, 2+3j)
%   See also: seqA, toSeq, fromSeq, par
  if nargin < 6, Zf = 0; end
  switch upper(type)
    case 'SLG'
      I0 = Vf/(Z0 + Z1 + Z2 + 3*Zf); I1 = I0; I2 = I0;
    case 'LL'
      I1 = Vf/(Z1 + Z2 + Zf); I2 = -I1; I0 = 0;
    case 'DLG'
      Zg = Z0 + 3*Zf;
      if isinf(Zg)
        I1 = Vf/(Z1 + Z2); I2 = -I1; I0 = 0;
      else
        I1 = Vf/(Z1 + Z2*Zg/(Z2 + Zg));
        I2 = -I1*Zg/(Z2 + Zg); I0 = -I1*Z2/(Z2 + Zg);
      end
    case {'3PH', '3P', 'LLL'}
      I1 = Vf/(Z1 + Zf); I0 = 0; I2 = 0;
    otherwise
      error('fault: type must be SLG, LL, DLG or 3PH');
  end
  r.I012 = [I0; I1; I2];
  r.Iabc = fromSeq(r.I012);
  if isinf(Z0), V0 = 0; else, V0 = -Z0*I0; end
  r.V012 = [V0; Vf - Z1*I1; -Z2*I2];
  if strcmpi(type, 'LL') || (strcmpi(type, 'DLG') && isinf(Z0 + 3*Zf))
    r.V012(1) = 0;   % zero-sequence voltage not defined by an ungrounded network; set 0
  end
  r.Vabc = fromSeq(r.V012);
  switch upper(type)
    case 'SLG', r.If = abs(r.Iabc(1));
    case 'LL',  r.If = abs(r.Iabc(2));
    case 'DLG', r.If = abs(r.Iabc(2) + r.Iabc(3));
    otherwise,  r.If = abs(r.Iabc(1));
  end
  if nargout, varargout{1} = r; else, pr(r, upper(type)); end
end
