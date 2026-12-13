function [Bn thetn] = Phinorm(x,y, AcoordCart, BcoordCart, CcoordCart, BarCoord, Ia, Ib, Ic, wr, mu, slots)
BarVect = [(BarCoord(1,1) - BarCoord(2,1)), (BarCoord(1,2) - BarCoord(2,2))];
BarMag = sqrt(BarVect(1)^2 + BarVect(2).^2);
m = (BarCoord(2,2) - BarCoord(1,2))./(BarCoord(2,1) - BarCoord(1,1));
thet = atan(m);
N = 100;
dl = BarMag/N;
dx = (dl*cos(thet));
dy = dl*sin(thet);
if m>100
    y = BarCoord(1,2)+[0:dy:N*dy];
x = (y-BarCoord(1,2))/m + BarCoord(1,1);
else
x = BarCoord(1,1)+[0:dx:N*dx];
y = BarCoord(1,2)+m*(x-BarCoord(1,1));
end
Phi = 0;
for i=1:N
[Bn thetn] =    Bnorm(x(i),y(i), AcoordCart, BcoordCart, CcoordCart, BarCoord, Ia, Ib, Ic, wr, mu, slots);
Phi = Phi + dl*Bn;
end

% for i=1:N
    xm = BarCoord(1,1)+(BarCoord(2,1) - BarCoord(1,1))/2;
    ym = BarCoord(1,2)+(BarCoord(2,2) - BarCoord(1,2))/2;
[Bn thetn] =    Bnorm(xm,ym, AcoordCart, BcoordCart, CcoordCart, BarCoord, Ia, Ib, Ic, wr, mu, slots);
Phi = Phi + BarMag*Bn;
% end


% Phi
end