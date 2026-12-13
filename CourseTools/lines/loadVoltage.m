function [V2, I2, I1] = loadVoltage(M, V1, ZL)
%LOADVOLTAGE  Voltage and current at a load ZL fed through a 2-port from a source voltage V1.
%
%   Usage:   [V2, I2, I1] = loadVoltage(M, V1, ZL)
%   Formula: V2 = V1/(A + B/ZL),  I2 = V2/ZL,  I1 = C V2 + D I2
%   Slides:  L8 sl.20-24, L11 sl.5-11
%   Example: [VL, IL] = loadVoltage(abcdLine(0,1e-6,11e-12,0,100e3,60), 1, 0.8 + 0.3j)
%   See also: zin, abcdSend, lineReg
  V2 = V1./(M(1,1) + M(1,2)./ZL);
  I2 = V2./ZL;
  I1 = M(2,1)*V2 + M(2,2)*I2;
end
