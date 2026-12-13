function [V1, I1] = abcdSend(M, V2, I2)
%ABCDSEND  Input (sending-end) voltage and current from output (receiving-end) values.
%
%   Usage:   [V1, I1] = abcdSend(M, V2, I2)
%   Formula: [V1; I1] = M [V2; I2]    (I2 = current OUT of port 2 into the load)
%   Slides:  L8 sl.10-11
%   Example: M = abcdLine(0.03e-3, 1e-6, 11e-12, 0, 200e3, 60);  Vr = 200e3/sqrt(3);
%            [Vs, Is] = abcdSend(M, Vr, iFromS(sPF(100e6/3, 0.9), Vr))   % per phase
%   See also: abcdRecv, zin, loadVoltage
  x = M*[V2; I2];
  V1 = x(1); I1 = x(2);
end
