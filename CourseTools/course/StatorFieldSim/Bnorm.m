function [Bn thetn] = Bnorm(x,y, AcoordCart, BcoordCart, CcoordCart, BarCoord, Ia, Ib, Ic, wr, mu, slots)
BarVect = [(BarCoord(1,1) - BarCoord(2,1)), (BarCoord(1,2) - BarCoord(2,2))];
BarMag = sqrt(BarVect(1)^2 + BarVect(2).^2);
[B, Bmag, Bunit] = Bxy(x,y, AcoordCart, BcoordCart, CcoordCart, Ia, Ib, Ic, wr, mu, slots);
B=reshape(B, 2,1);

% BarDx = BarVect(1);
% BarDy  = BarVect(2);
% 
% Bx = B(1);
% By = B(2);
% 
% Barm = BarDy/BarDx;
% if abs(Barm)>1
% bsign = By*BarDy;
% else
% end


% thet = acos(dot(BarVect, B)./(BarMag*Bmag))
BarPol = zeros(1,2);
Bpol = zeros(1,2);

[BarPol(1) BarPol(2)] = cart2pol(BarVect(1), BarVect(2));
[Bpol(1) Bpol(2)] = cart2pol(B(1), B(2));

% BarPol(2)

thet = (BarPol(1) - Bpol(1));
thetn = BarPol(1)+pi/2;
% thet
Bn = Bmag*sin(thet);