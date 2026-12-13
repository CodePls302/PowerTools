function [B, Bmag, Bunit] = Bxy(x,y, AcoordCart, BcoordCart, CcoordCart, Ia, Ib, Ic, wr, mu, slots)
%Returns the flux density vector at a given point in the xy plane, with up
%to three current phase sources
B = 0;
pn = 1;
[n m] = size(AcoordCart); % Get the size of the wire location vector, equates to number of poles
            for l = 1:n % loop through each wire location
                if mod(l-1,slots)==0 %For every other wire, reverse the direction of current
                    pn = -pn;
                end
                Ia = Ia*pn;
                Ib = Ib*pn;
                Ic = Ic*pn;
                
                rhoa = sqrt((x-AcoordCart(l,1)).^2 + (y-AcoordCart(l,2)).^2); %Phase A: Magnitude of the vector between the current vector and the observation point
                rhoaXUV = 1./rhoa*[(y-AcoordCart(l,2)), -((x-AcoordCart(l,1)))]; %Phase A: Unit vector cross product of current and observation point vector (direction of magnetic flux)
                
                rhob = sqrt((x-BcoordCart(l,1))^2 + (y-BcoordCart(l,2))^2);%Phase B: Magnitude of the vector between the current vector and the observation point
                rhobXUV = 1./rhob*[(y-BcoordCart(l,2)), -((x-BcoordCart(l,1)))];%Phase B: Unit vector cross product of current and observation point vector (direction of magnetic flux)
                
                rhoc = sqrt((x-CcoordCart(l,1))^2 + (y-CcoordCart(l,2))^2);%Phase C: Magnitude of the vector between the current vector and the observation point
                rhocXUV = 1./rhoc*[(y-CcoordCart(l,2)), -((x-CcoordCart(l,1)))];%Phase C: Unit vector cross product of current and observation point vector (direction of magnetic flux)
                
                %If observation point is within the circumference of the
                %wire, scale enclosed current by enclosed area
                if rhoa<wr
                    B = B + reshape(mu*pn./(2*pi)*( Ia*rhoa/wr^2 * rhoaXUV + Ib/rhob * rhobXUV + Ic/rhoc * rhocXUV), 1,1,2);% B = sum of Flux density from each wire
                elseif rhob<wr
                    B = B + reshape(mu*pn./(2*pi)*( Ia/rhoa * rhoaXUV + Ib*rhob/wr^2 * rhobXUV + Ic/rhoc * rhocXUV), 1,1,2);% B = sum of Flux density from each wire
                elseif rhoc<wr
                    B = B + reshape(mu*pn./(2*pi)*( Ia/rhoa .* rhoaXUV + Ib/rhob * rhobXUV + Ic*rhoc/wr^2 * rhocXUV), 1,1,2);% B = sum of Flux density from each wire
                else
                    B = B + reshape(mu*pn./(2*pi).*( Ia/rhoa .* rhoaXUV + Ib/rhob .* rhobXUV + Ic/rhoc .* rhocXUV), 1,1,2); % B = sum of Flux density from each wire
                    
                    %             Flux(k,i,1) = Flux(k,i,1) + mu*pn.*( Ia(ti)/rhoa .* rhoaXUV(1) + Ib(ti)/rhob .* rhobXUV(1) + Ic/rhoc .* rhocXUV(1));
                    %             Flux(k,i,2) = Flux(k,i,2) + mu*pn.*( Ia(ti)/rhoa .* rhoaXUV(2) + Ib(ti)/rhob .* rhobXUV(2) + Ic/rhoc .* rhocXUV(2));
                end
                
                Bmag = sqrt(B(1)^2 + B(2)^2); %Magnitude of flux
                Bunit = B./Bmag; %unit vector of direction of flux density
                
            end