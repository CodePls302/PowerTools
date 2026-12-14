function nfail = selftest()
%SELFTEST  Check every CourseTools function against an independent calculation.
%
%   Usage:   selftest            % prints PASS/FAIL per check and a summary
%            n = selftest;       % number of failures
%   Notes:   Uses lecture examples and identities only (e.g. L8 sl.75 skin-effect value,
%            L1 sl.46 transmission example, L11 sl.69-72 critical clearing time), plus
%            brute-force checks (phase-domain fault solve, NR vs Gauss-Seidel, etc.).
%   Example: selftest
%   See also: master
  c = {};   % {name, got, want, tol}
  w = 2*pi*60;
  % core
  c(end+1,:) = {'ph', ph(2, 90), 2j, 1e-12};
  [~, P, Q, pf] = cpow(ph(120,0), ph(10,-30));
  c(end+1,:) = {'cpow P,Q,pf', [P Q pf], [1200*cosd(30) 1200*sind(30) cosd(30)], 1e-12};
  c(end+1,:) = {'sPF lead', sPF(30e6,0.8,'lead'), 30e6-22.5e6j, 1e-12};
  c(end+1,:) = {'phase2line', phase2line(abcSet(ph(120,0))), sqrt(3)*120*exp(1j*pi/180*[30;-90;150]), 1e-12};
  c(end+1,:) = {'puChange', puChange(0.1j,50e6,13.8e3,100e6,13.8e3), 0.2j, 1e-12};
  % ac
  [za,zb,zc] = d2y(30, 30j, 30); [zab,zbc,zca] = y2d(za,zb,zc);
  c(end+1,:) = {'d2y/y2d round trip', [zab zbc zca], [30 30j 30], 1e-12};
  V = abcSet(ph(120,0)); Zl = 1+2j; Zd = [20; 20+10j; 15]; Zt = Zl + Zd;
  Im = [Zt(1)+Zt(2), -Zt(2); -Zt(2), Zt(2)+Zt(3)] \ [V(1)-V(2); V(2)-V(3)];
  r = threePhaseYY(V, Zl, Zd);
  c(end+1,:) = {'threePhaseYY vs mesh analysis', r.I, [Im(1); Im(2)-Im(1); -Im(2)], 1e-10};
  Ib = V/(10+5j); tw = twoWattmeter(V, Ib); St = sum(V.*conj(Ib));
  c(end+1,:) = {'twoWattmeter P and Q', [tw.P tw.Qbal], [real(St) imag(St)], 1e-10};
  c(end+1,:) = {'nodal = voltage divider', nodal([1 0 1; 1 2 10; 2 0 5j], [120; 0]), [120*(10+5j)/(11+5j); 120*5j/(11+5j)], 1e-10};
  % magnetics + transformers
  mu0 = 4*pi*1e-7; R1 = reluctance(0.3, 4e-4, 2000);
  c(end+1,:) = {'reluctance', R1, 0.3/(mu0*2000*4e-4), 1e-12};
  oc = xfmrOC(240, 0.5, 30, 60); sc = xfmrSC(12, 8, 90, 60);
  c(end+1,:) = {'xfmrOC Rc, Xm', [oc.Rc oc.Xm], [240^2/30 240^2/sqrt(120^2-30^2)], 1e-12};
  c(end+1,:) = {'xfmrSC Req, Xeq', [sc.Req sc.Xeq], [90/64 sqrt(1.5^2-(90/64)^2)], 1e-12};
  p = struct('a', 2, 'Req', 0.8, 'Xeq', 1.1, 'Rc', 900, 'Xm', 300);
  e = xfmrEffMax(p, 240); xs = xfmrSolve(p, 240, e.RLopt*[0.95 1 1.05]);
  c(end+1,:) = {'xfmrEffMax is the maximum', double(xs.eta(2) >= max(xs.eta([1 3]))), 1, 0};
  rg = xfmrReg(p, 120, 2000, 0.8, 'lag');
  c(end+1,:) = {'xfmrReg KVL', rg.V1, 240 + (0.8+1.1j)*(2000/120*exp(-1j*acos(0.8)))/2, 1e-12};
  ps = phaseShifter(40); Vt = 1 + (1-ps.tau)*(ph(1,-120) - 1);
  c(end+1,:) = {'phaseShifter tap construction', [angle(Vt)*180/pi abs(Vt)], [-40 ps.k], 1e-10};
  zz = zigzag(25); Vo = 1 - zz.beta*ph(1,120);
  c(end+1,:) = {'zigzag construction', [angle(Vo)*180/pi abs(Vo)], [-25 zz.ratio], 1e-10};
  t3 = xfmr3ph('DY', 13.8e3, 13.8e3/240, 500e3);
  c(end+1,:) = {'xfmr3ph DY', t3.VLL2, 240*sqrt(3), 1e-12};
  % machines
  [ns, wm] = syncSpeed(60, 6); c(end+1,:) = {'syncSpeed', [ns wm], [1200 40*pi], 1e-12};
  s = sgSolve(7967, sPF(5e6, 0.85, 'lag'), 0.3, 12); E = abs(s.E);
  q = sgPower(E, 7967, sgDelta(5e6, E, 7967, 12, 0.3), 12, 0.3);
  c(end+1,:) = {'sgDelta/sgPower round trip', q.P, 5e6, 1e-9};
  q = sgPower(1.2, 1, 30, 0.5);
  c(end+1,:) = {'sgPower classic (EV/X) sin d', q.P, 1.2, 1e-12};
  sl = salientLimit(180, 120, 24.5, 12.25); dd = linspace(0,180,180001); sq = salientP(180,120,24.5,12.25,dd);
  [pm, im] = max(sq.P);
  c(end+1,:) = {'salientLimit vs brute force', [sl.dmax_deg sl.Pmax], [dd(im) pm], 1e-5};
  ss = salientSolve(120, ph(10,-30), 0, 24.5, 12.25); s2 = salientP(ss.Emag, 120, 24.5, 12.25, ss.delta_deg);
  c(end+1,:) = {'salientSolve consistent with salientP', [ss.P imag(120*conj(ph(10,-30)))], [s2.P s2.Q], 1e-9};
  % windings
  wf = windingFactor(48, 4, 3, 10);
  c(end+1,:) = {'windingFactor (L6 example)', [wf.kp wf.kd], [sind(75) 0.5/(4*sind(7.5))], 1e-12};
  t = slotTable(48, 4, 3, 1);
  c(end+1,:) = {'slotTable L6 sl.41 example', [t.clashes sum(cellfun(@isempty,t.top)) t.coilPitch], [0 0 10], 0};
  q = mmfField(100, 3, 2, 0);
  c(end+1,:) = {'mmfField 3-phase peak 1.5 Fm', q.Fpeak, 150, 1e-9};
  % lines
  c(end+1,:) = {'rAcStrand L8 sl.75 example', rAcStrand(3.6741e-3, 1.77e-8*(5+241.5)/(20+241.5), 60, 10), 4.11588e-3, 1e-5};
  M = abcdLine(0.03e-3, 1e-6, 11e-12, 0, 100e3, 60);
  c(end+1,:) = {'abcd reciprocal (det = 1)', det(M), 1, 1e-9};
  c(end+1,:) = {'abcd2z/z2abcd round trip', z2abcd(abcd2z(M)), M, 1e-9};
  [V2, I2, I1] = loadVoltage(M, 1e5, 200+50j); [V1c, I1c] = abcdSend(M, V2, I2);
  c(end+1,:) = {'loadVoltage/abcdSend', [V1c I1c], [1e5 I1], 1e-9};
  Zi = zin(M, 200+50j);
  c(end+1,:) = {'parallelCompX gives a real Z', imag(par(Zi, 1j*parallelCompX(Zi))), 0, 1e-9};
  % stability
  r = eac(1.0, 3.0, 0, 3.0, 4, 60);
  c(end+1,:) = {'eac L11 sl.69-72 tcr = 239.67 ms', r.tcr*1e3, 239.67, 1e-4};
  r = eac(1.0, 3.0, 0, 3.0, 4, 60, 60); sw = swingSim(4, 60, 1.0, 3.0, 0, 3.0, r.tc, 2);
  c(end+1,:) = {'eac max swing = swingSim peak', r.dx_deg, sw.dpeak_deg, 1e-4};
  r = eac(1.0, 2.0, 0.6, 2.0, 5, 60);
  a = swingSim(5, 60, 1, 2, 0.6, 2, 0.999*r.tcr, 3); b = swingSim(5, 60, 1, 2, 0.6, 2, 1.01*r.tcr, 3);
  c(end+1,:) = {'eac tcr with fault power (stable/unstable)', [a.stable b.stable], [1 0], 0};
  set(0, 'DefaultFigureVisible', 'off'); h0 = get(0, 'Children');
  q1 = eac(1.0, 1.729, 0.711, 1.729, 5, 60, 85); q2 = eacPlot(1.0, 1.729, 0.711, 1.729, 85, 5, 60);
  q3 = eacPlot(1.0, 1.729, 0.711, 1.729, 85);
  close(setdiff(get(0, 'Children'), h0)); set(0, 'DefaultFigureVisible', 'on');
  c(end+1,:) = {'eacPlot = eac (angles, areas, times)', [q2.dx_deg q2.A1 q2.tc q2.tcr], [q1.dx_deg q1.A1 q1.tc q1.tcr], 1e-12};
  c(end+1,:) = {'eacPlot without H, f: times NaN, angles same', [isnan(q3.tc) isnan(q3.tcr) q3.dx_deg], [1 1 q1.dx_deg], 1e-12};
  nc = noseCurve(M, 1e5, 0.95, 'lag', 2e7); S1 = nc.P*(1 + 1j*tan(acos(0.95)));
  c(end+1,:) = {'noseCurve point re-solved', nc.Vhigh, abs(loadVoltage(M, 1e5, nc.Vhigh^2/conj(S1))), 1e-8};
  % faults: compare with a phase-domain nodal solve
  Zs = 0.5 + 4j; Zn = 1 + 1j; Zf = 0.3 + 0.2j; Vf = 7967;
  types = {'SLG', 'DLG', '3PH'};
  for k = 1:3
    Vp = phaseSolve(abcSet(Vf), Zs, Zn, types{k}, Zf);
    rf = fault(types{k}, Vf, Zs + 3*Zn, Zs, Zs, Zf);
    c(end+1,:) = {['fault ' types{k} ' vs phase-domain solve'], rf.Vabc, Vp(1:3), 1e-6};
  end
  % thermo
  c(end+1,:) = {'carnot / otto', [carnot(2300,293) otto(8)], [(2300-293)/2300 1-8^-0.4], 1e-12};
  % power flow
  Y = ybus([1 2 0.02+0.06j 0.06j; 1 3 0.08+0.24j 0.05j; 2 3 0.06+0.18j 0.04j; 2 4 0.06+0.18j 0.04j; 3 4 0.01+0.03j 0.02j]);
  ty = [1 2 3 3]; V0 = [1.06 1.04 1 1]; Ps = [0 0.5 -0.45 -0.4]; Qs = [0 0 -0.15 -0.05];
  rn = powerFlowNR(Y, ty, V0, Ps, Qs); rgs = gaussSeidel(Y, ty, V0, Ps, Qs, 1e-10, 5000, 1.4);
  c(end+1,:) = {'powerFlowNR = gaussSeidel', rn.V, rgs.V, 1e-7};
  c(end+1,:) = {'powerFlowNR meets schedule', [real(rn.S(2:4)); imag(rn.S(3:4)); abs(rn.V(2))], [Ps(2:4).'; Qs(3:4).'; 1.04], 1e-8};
  b = [0.2 0.12 0.35]; B = [10 25 6]*1e-6; PL = 50e3;
  A1 = sum(1./(4*B)); A2 = sum(b.^2./(4*B)); u = sqrt((A1 - PL)/A2);
  ed = econDispatch(PL, b, [0 0 0], B);
  c(end+1,:) = {'econDispatch vs closed form (linear cost)', ed.P, (1 - b*u)./(2*B), 1e-8};
  q = lineLoss(100e3, 120, 0.0616);
  c(end+1,:) = {'lineLoss L1 sl.46 example (eta ~ 0.7)', q.eta, 0.7, 2e-3};
  % report
  nfail = 0;
  for k = 1:size(c, 1)
    got = c{k,2}; want = c{k,3};
    err = max(abs(got(:) - want(:))./max(1, abs(want(:))));
    ok = err <= c{k,4} + 1e-15;
    nfail = nfail + ~ok;
    if ok, s = 'PASS'; else, s = 'FAIL'; end
    fprintf('%s  %-46s err %.2e\n', s, c{k,1}, err);
  end
  fprintf('\n%d checks, %d failed\n', size(c, 1), nfail);

end

function Vk = phaseSolve(E, Zs, Zn, kind, Zf)
% Phase-domain nodal solve: unknowns [Va Vb Vc Vn] w.r.t. ground; source Y with neutral impedance Zn.
  y = 1/Zs; Y = zeros(4); I = zeros(4, 1);
  for k = 1:3
    Y(k,k) = Y(k,k) + y; Y(k,4) = Y(k,4) - y; Y(4,k) = Y(4,k) - y; Y(4,4) = Y(4,4) + y;
    I(k) = I(k) + E(k)*y; I(4) = I(4) - E(k)*y;
  end
  Y(4,4) = Y(4,4) + 1/Zn; yf = 1/Zf; G = 1e9;
  switch kind
    case 'SLG', Y(1,1) = Y(1,1) + yf;
    case 'DLG', Y(2,2) = Y(2,2) + G + yf; Y(3,3) = Y(3,3) + G; Y(2,3) = Y(2,3) - G; Y(3,2) = Y(3,2) - G;
    case '3PH', for k = 1:3, Y(k,k) = Y(k,k) + yf; end
  end
  Vk = Y \ I;
end
