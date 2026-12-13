function varargout = fuelRate(Pout, eta, HV)
%FUELRATE  Heat input and fuel consumption of a plant.
%
%   Usage:   r = fuelRate(Pout, eta, HV)
%   Inputs:  Pout - electrical output (W)   eta - overall efficiency (fraction)
%            HV   - fuel heating value (J/kg)  (e.g. coal ~ 24e6, natural gas ~ 50e6)
%   Output:  struct r: Qin = Pout/eta (W), mdot = Qin/HV (kg/s), perHour (kg/h), perDay (tonnes/day),
%            heatRate = 3600/eta (kJ of heat per kWh of electricity)
%   Slides:  L1 sl.4-6, 12, 30
%   Example: r = fuelRate(500e6, 0.38, 24e6)
%   See also: rankine, carnot
  r.Qin = Pout/eta;
  r.mdot = r.Qin/HV;
  r.perHour = r.mdot*3600;
  r.perDay = r.mdot*86400/1000;
  r.heatRate = 3600/eta;
  if nargout, varargout{1} = r; else, pr(r, 'fuel'); end
end
