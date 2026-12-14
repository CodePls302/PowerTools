%% master.m  -  PowerTools workspace (ENEE 474 Power Systems)
% HOW TO USE
%   1. Run the SETUP section once (click inside it, then Ctrl+Enter / "Run Section").
%      It puts every CourseTools function (all subfolders) on the MATLAB path.
%   2. Solve each question in its own %% section under YOUR WORK and run it with Ctrl+Enter.
%      Chain the tools: the output of one call is the input of the next.
%   3. The QUICK REFERENCE below lists every function and how to call it.
%      Full details (inputs, outputs, formulas, slide numbers, examples): lookup.txt,
%      or type  help <name>  in the Command Window.
%   4. Solvers return a struct:  r = fault('SLG', ...);  r.If,  r.Vabc, ...
%      Call a solver WITHOUT an output to print a labelled summary:  fault('SLG', ...);
%      pr(x, 'label', 'units') prints any value, phasor, matrix or struct (polar + rectangular).
%   5. WORKED EXAMPLES at the bottom show one chain per exam topic. Copy one and change numbers.
%   6. selftest  checks every tool against an independent calculation.
% CONVENTIONS
%   Phasors are RMS complex numbers, built with ph(mag, deg). Angles you type are in degrees.
%   Machine and line tools work per phase (multiply power by 3 for three-phase totals).
%   Generator convention (current out of E). alpha = exp(-j*2*pi/3) as in the L10 slides.

%% SETUP  (run once per MATLAB session)
here = fileparts(mfilename('fullpath'));
if isempty(here), here = pwd; end
addpath(genpath(fullfile(here, 'CourseTools')));
format short g
fprintf('CourseTools ready. Quick reference below; full details in lookup.txt or help <name>.\n');

%% ======================= YOUR WORK =======================
%% Problem 1
% (write the given values, then call tools in chunks; run with Ctrl+Enter)


%% Problem 2


%% Problem 3


%% ======================= QUICK REFERENCE =======================
% Call syntax of every tool, grouped by topic. Copy a line and fill in your numbers.
% ---------------- core: Phasors, power, per unit, plotting
%   abcSet        Balanced three-phase set [Va; Vb; Vc] from the phase-a phasor.
%       Vabc = abcSet(Va)            % positive sequence (abc): Vb = Va@-120, Vc = Va@+120
%       Vabc = abcSet(Va, 'neg')     % negative sequence (acb)
%   cpow          Complex power S = V*conj(I) and its parts.
%       [S, P, Q, pf] = cpow(V, I)
%   iFromS        Current phasor that carries complex power S at voltage V:  I = conj(S/V).
%       I = iFromS(S, V)
%   line2phase    Balanced phase voltages from the line voltage Vab (positive sequence).
%       Vabc = line2phase(Vab)
%   par           Parallel combination of impedances: Z = 1/(1/Z1 + 1/Z2 + ...).
%       Z = par(Z1, Z2, ...)      or   Z = par([Z1 Z2 Z3])
%   pconst        Physical constants used in the course.
%       c = pconst();   then c.mu0, c.eps0, ...
%   ph            Build a phasor (complex number) from a magnitude and an angle in degrees.
%       z = ph(mag, deg)
%   phase2line    Line voltages [Vab; Vbc; Vca] from phase voltages [Va; Vb; Vc] (any set, balanced or not).
%       Vll = phase2line(Vabc)
%   phasorPlot    Draw complex numbers as phasor arrows (optionally tip-to-tail).
%       phasorPlot(Z)                     % arrows from the origin
%       phasorPlot(Z, labels)             % labels: cell array, e.g. {'V','E''','I'}
%       phasorPlot(Z, labels, tails)      % tails: start point of each arrow (complex)
%   pr            Print numbers, phasors, matrices or whole result structs in readable form.
%       pr(x)                  % label taken from the variable name
%       pr(x, 'label')
%       pr(x, 'label', 'units')
%       pr(resultStruct)       % prints every field of a solver result
%   puBase        Per-unit base quantities.
%       b = puBase(Sbase, Vbase)          % single-phase (or per-phase) bases
%       b = puBase(S3, VLL, '3ph')        % 3-phase: S3 = total VA, VLL = line voltage
%   puChange      Move a per-unit impedance to a new base.
%       Znew = puChange(Zold_pu, Sold, Vold, Snew, Vnew)
%   sPF           Complex power from real power and power factor.
%       S = sPF(P, pf, 'lag')     % 'lag' (inductive, Q>0), 'lead' (capacitive, Q<0), 'unity'
% ---------------- ac: AC and three-phase circuits (Topic 6)
%   d2y           Delta -> Y impedance transformation.
%       [Za, Zb, Zc] = d2y(Zab, Zbc, Zca)
%       Zy = d2y(Zd)                         % balanced: returns Zd/3
%   nodal         Solve node voltages of a linear AC network: Y V = I.
%       [V, Y] = nodal(br, Iinj)
%   pfCorrect     Capacitor sizing for power-factor correction (single- or three-phase).
%       r = pfCorrect(P, pfOld, pfNew, V, f)              % single phase, V across the capacitor
%       r = pfCorrect(P3, pfOld, pfNew, VLL, f, 'Y')      % 3-phase bank, Y-connected capacitors
%       r = pfCorrect(P3, pfOld, pfNew, VLL, f, 'D')      % 3-phase bank, delta-connected capacitors
%       r = pfCorrect(..., conn, 'lead')                  % target pf is LEADING
%   threePhaseYY  Solve a Y-Y three-phase circuit (balanced or not) with line impedances.
%       r = threePhaseYY(Vabc, Zline, Zload)          % no neutral wire (floating load neutral)
%       r = threePhaseYY(Vabc, Zline, Zload, Zn)      % neutral wire impedance Zn (0 = solid)
%   twoWattmeter  Two-wattmeter readings (meters on lines A and B, common lead on C).
%       r = twoWattmeter(Vabc, Iabc)
%   y2d           Y -> Delta impedance transformation.
%       [Zab, Zbc, Zca] = y2d(Za, Zb, Zc)
%       Zd = y2d(Zy)                         % balanced: returns 3*Zy
%   ybus          Bus (nodal) admittance matrix from a branch list.
%       Y = ybus(br)          or   Y = ybus(br, N)
% ---------------- magnetics: Magnetic circuits (Topic 13)
%   magCircuit    Solve a single-loop magnetic circuit (Ohm's law for magnetics).
%       r = magCircuit(N, I, Rlist)          % Rlist = reluctances in series (vector)
%       r = magCircuit(N, I, Rlist, Alist)   % also flux density in each segment
%   reluctance    Reluctance of a magnetic path segment:  R = l/(mu0*mur*A).
%       R = reluctance(l, A, mur)        % mur defaults to 1 (air gap)
% ---------------- transformers: Transformers (Topics 12, 13)
%   bankNodal     Exact 3-phase nodal solve of a delta-delta or open-delta (V-V) bank feeding a Y load.
%       r = bankNodal(VLL, ZY, p, 'DD')     or   r = bankNodal(VLL, ZY, p, 'VV')
%   phaseShifter  Tapped-delta (autotransformer ring) phase shifter: tap fraction for a given shift.
%       r = phaseShifter(dphi_deg)
%   referZ        Refer an impedance across an ideal transformer (a = N1/N2).
%       Zp = referZ(Zs, a, 'toPrimary')     % secondary -> primary:  a^2 * Z
%       Zs = referZ(Zp, a, 'toSecondary')   % primary -> secondary:  Z / a^2
%   vvRating      Capacity of an open-delta (V-V) bank built from two single-phase transformers.
%       r = vvRating(Seach)
%   xfmr3ph       Voltages, currents and ratios of a three-phase transformer connection.
%       r = xfmr3ph(conn, VLL1, a)          or   r = xfmr3ph(conn, VLL1, a, S3)
%   xfmrEffMax    Resistive load that maximizes efficiency (approximate model, fixed V1).
%       r = xfmrEffMax(p, V1)
%   xfmrOC        Open-circuit test -> core-loss resistance and magnetizing reactance.
%       r = xfmrOC(Voc, Ioc, Poc, f)
%   xfmrReg       Voltage regulation: primary voltage needed to hold the secondary at V2 under load.
%       r = xfmrReg(p, V2, S2, pf, 'lag')      % 'lag' or 'lead'
%   xfmrSC        Short-circuit test -> series (winding + leakage) impedance.
%       r = xfmrSC(Vsc, Isc, Psc, f)
%   xfmrSolve     Single-phase transformer with a load, course approximate equivalent circuit.
%       r = xfmrSolve(p, V1, ZL)
%   zigzag        Zig-zag connection: winding fraction beta and magnitude ratio for a phase shift.
%       r = zigzag(dphi_deg)
% ---------------- machines: Synchronous generators (Topic 4)
%   emfFromIf     Internal EMF |E| (RMS, per phase) produced by a field current (linear machine).
%       E = emfFromIf(If, LfM, f)
%   fieldCurrent  Field current needed for an internal EMF |E| (linear, unsaturated machine).
%       If = fieldCurrent(E, LfM, f)
%   salientLimit  Static stability limit (max power) of a salient-pole generator.
%       r = salientLimit(E, V, Xd, Xq)
%   salientP      Power-angle curve of a salient-pole generator (R = 0), per phase.
%       r = salientP(E, V, Xd, Xq, delta_deg)
%   salientSolve  Two-reaction (d-q) phasor solution of a salient-pole generator.
%       r = salientSolve(V, I, R, Xd, Xq)
%   sgCapability  Generator capability (P-Q) chart limits, per phase.
%       r = sgCapability(V, Srated, Emax, R, Xs)      % per-phase V, S, E
%       sgCapability(...)                             % no output: draws the chart
%   sgDelta       Load angle needed to deliver per-phase power P (stable branch).
%       d_deg = sgDelta(P, E, V, Xs)       or   d_deg = sgDelta(P, E, V, Xs, R)
%   sgPower       Per-phase power delivered by a generator with |E| at load angle delta to a bus V.
%       r = sgPower(E, V, delta_deg, Xs)          % R = 0 (classic power-angle equation)
%       r = sgPower(E, V, delta_deg, Xs, R)
%   sgSolve       Synchronous generator per-phase operating point from the load it supplies.
%       r = sgSolve(V, S, R, Xs)                 % per-phase V and S
%       r = sgSolve(V, S, R, Xs, LfM, f)         % also the field current
%   sgVcurve      V-curve of a grid-connected generator: armature current vs field current at fixed P.
%       r = sgVcurve(P, V, R, Xs, Ifvec, k)    % k = |E|/If = w LfM/sqrt(2)
%       r = sgVcurve(P, V, R, Xs, Evec)        % sweep |E| directly
%       sgVcurve(...)                          % no output: plots |I| vs If (or |E|)
%   slipTest      Quadrature reactance from the slip test.
%       Xq = slipTest(Imax, Imin, Xdu)
%   syncSpeed     Synchronous speed of a machine (also the speed of the rotating stator MMF).
%       r = syncSpeed(f, poles)      or   [ns_rpm, wm] = syncSpeed(f, poles)
%   xsFromTests   Synchronous reactance from open-circuit and short-circuit test data.
%       r = xsFromTests(Voc, Isc)       or   r = xsFromTests(Voc, Isc, R)
% ---------------- windings: Windings and rotating fields (Topics 10, 11)
%   mmfField      Air-gap MMF of an m-phase winding: superposition of the phase MMFs at one instant.
%       r = mmfField(Fm, m, P, wt_deg)                 % theta = 0..360 mech deg
%       r = mmfField(Fm, m, P, wt_deg, theta_deg)
%       mmfField(...)                                  % no output: plots phases + total
%   slotTable     Slot-filling (winding layout) table, method of the lecture example.
%       r = slotTable(S, P, m, layers)      % prints the table when called without output
%   windingFactor Pitch, distribution and winding factors of a distributed stator winding.
%       r = windingFactor(S, P, m)                  % full pitch
%       r = windingFactor(S, P, m, cpSlots)         % coil pitch in slots
%       r = windingFactor(S, P, m, cpSlots, h)      % harmonic h (1, 3, 5, 7, ...)
% ---------------- lines: Lines and 2-port ABCD networks (Topics 2, 3, 7)
%   abcd2y        Convert an ABCD matrix to the Y-parameter (admittance) matrix.
%       Y = abcd2y(M)
%   abcd2z        Convert an ABCD matrix to the Z-parameter matrix.
%       Z = abcd2z(M)
%   abcdLine      Exact (long-line) ABCD matrix from per-length R, L, C, G.
%       [M, Z0, gam] = abcdLine(R, L, C, G, len, f)
%   abcdLineZY    Exact line ABCD from per-length series impedance z and shunt admittance y.
%       [M, Z0, gam] = abcdLineZY(z, y, len)
%   abcdPi        ABCD matrix of a pi network: shunt Y1, series Z, shunt Y2 (admittances).
%       M = abcdPi(Y1, Z, Y2)
%       M = abcdPi(Ytot/2, Z, Ytot/2)       % nominal-pi (medium) line
%   abcdRecv      Output (receiving-end) voltage and current from input values: [V2; I2] = M \ [V1; I1].
%       [V2, I2] = abcdRecv(M, V1, I1)
%   abcdSend      Input (sending-end) voltage and current from output (receiving-end) values.
%       [V1, I1] = abcdSend(M, V2, I2)
%   abcdSeries    ABCD matrix of a series impedance.
%       M = abcdSeries(Z)
%   abcdShunt     ABCD matrix of a shunt (parallel, to ground) element given its IMPEDANCE.
%       M = abcdShunt(Z)            % shunt impedance Z (a load across the line)
%   abcdT         ABCD matrix of a T network: series Z1, shunt admittance Y, series Z2.
%       M = abcdT(Z1, Y, Z2)
%   abcdXfmr      ABCD matrix of an ideal transformer, a = N1/N2.
%       M = abcdXfmr(a)
%   gmd           Geometric mean distance: the n-th root of the product of n distances.
%       D = gmd(Dab, Dbc, Dca)      % transposed 3-phase line: (Dab Dbc Dca)^(1/3)
%       D = gmd([d1 d2 ... dn])     % any set of distances (bundle-to-bundle products)
%   gmrBundle     Equivalent radius (GMR) of a bundle of identical sub-conductors.
%       R = gmrBundle(rEach, d)
%   gmrSolid      Geometric mean radius of a solid round conductor: r' = r e^(-1/4).
%       r1 = gmrSolid(r)
%   lineC         Shunt capacitance per meter of an overhead line.
%       C = lineC(Deq, r)                    % 3-phase, line-to-NEUTRAL per phase
%       C = lineC(D, r, '1ph')               % two-wire line, line-to-line
%       C = lineC(Deq, r, '3ph', epsr)       % other dielectric (epsr = relative permittivity)
%   lineGamma     Characteristic impedance, propagation constant and wavelength of a line.
%       r = lineGamma(R, L, C, G, f)        % per-length values (e.g. per meter)
%   lineL         Series inductance per meter of an overhead line.
%       L = lineL(Deq, Ds)              % 3-phase, per phase (transposed: Deq = gmd(Dab,Dbc,Dca))
%       L = lineL(D, Ds, '1ph')         % single-phase two-wire line, total loop inductance
%   lineReg       Voltage regulation of a line (2-port) between no load and full load.
%       r = lineReg(M, V2fl, I2fl)
%   loadVoltage   Voltage and current at a load ZL fed through a 2-port from a source voltage V1.
%       [V2, I2, I1] = loadVoltage(M, V1, ZL)
%   parallelCompX Parallel reactance that makes an input impedance purely resistive.
%       Xp = parallelCompX(Zin)
%   printAbcd     Print a 2x2 ABCD matrix in polar form with units.
%       printAbcd(M)    or   printAbcd(M, 'name')
%   rAcStrand     AC resistance per meter of ONE strand of a wire split into N strands (skin effect).
%       R = rAcStrand(a, rho, f, N)        % N = 1 -> solid wire
%   rTemp         Resistance (or resistivity) at a new temperature, linear model.
%       R2 = rTemp(R1, t1, t2)           % copper, T = 234.5 C
%       R2 = rTemp(R1, t1, t2, T)        % other metal (aluminum ~ 228)
%   z2abcd        Convert Z parameters to an ABCD matrix.
%       M = z2abcd(Z)
%   zin           Input impedance of a 2-port (ABCD) terminated in a load ZL.
%       Z = zin(M, ZL)          % ZL = Inf for an open-circuited output
% ---------------- stability: Stability (Topics 1, 2)
%   eac           Equal-area criterion for one generator on an infinite bus.
%       r = eac(Pm, PmaxPre, PmaxFault, PmaxPost, H, f)            % critical clearing
%       r = eac(Pm, PmaxPre, PmaxFault, PmaxPost, H, f, dc_deg)    % also check a clearing angle
%       r = eac(Pm, PmaxPre, PmaxFault, PmaxPost, [], [])          % angles and areas only (times NaN)
%   eacPlot       Draw the equal-area picture: power curves with the shaded areas A1 and A2.
%       eacPlot(Pm, PmaxPre, PmaxFault, PmaxPost)            % clear at the critical angle
%       eacPlot(Pm, PmaxPre, PmaxFault, PmaxPost, dc_deg)    % clear at your angle
%       eacPlot(Pm, PmaxPre, PmaxFault, PmaxPost, dc_deg, H, f)    % also clearing times
%       eacPlot(Pm, PmaxPre, PmaxFault, PmaxPost, [], H, f)        % critical angle + times
%   noseCurve     Load voltage vs load power through a line (P-V "nose" curve), fixed source voltage.
%       r = noseCurve(M, Vs, pf, 'lag')            % P from 0 up to the maximum (nose)
%       r = noseCurve(M, Vs, pf, 'lag', Pvec)      % chosen load powers
%       noseCurve(...)                             % no output: plots both branches
%   swingSim      Time-domain swing curve (numerical solution of the swing equation, ode45).
%       r = swingSim(H, f, Pm, PmaxPre, PmaxFault, PmaxPost, tc, tend)
%       r = swingSim(..., D)            % add damping
%       swingSim(...)                   % no output: plots delta(t)
%   synchCoef     Synchronizing power coefficient and small-signal swing frequency.
%       r = synchCoef(Pmax, d0_deg, H, f)
% ---------------- faults: Faults (Topic 5)
%   fault         Fault currents and voltages from the sequence networks (Thevenin at the fault point).
%       r = fault(type, Vf, Z0, Z1, Z2)          % bolted fault (Zf = 0)
%       r = fault(type, Vf, Z0, Z1, Z2, Zf)
%   fromSeq       Sequence components [X0; X+; X-] -> phase quantities [Xa; Xb; Xc] = A X012.
%       Xabc = fromSeq(X012)
%   seqA          Symmetrical-component matrix A (course convention) and alpha.
%       [A, alpha] = seqA()
%   toSeq         Phase quantities -> sequence components [X0; X+; X-] = A^-1 [Xa; Xb; Xc].
%       X012 = toSeq(Xabc)
% ---------------- thermo: Thermodynamic efficiency (Topic 8)
%   brayton       Ideal Brayton-cycle (gas turbine) efficiency.
%       eta = brayton(rp)          % gamma = 1.4
%       eta = brayton(rp, gamma)
%   carnot        Carnot (maximum possible) heat-engine efficiency.
%       eta = carnot(TH, TC)          % temperatures in kelvin
%       eta = carnot(TH, TC, 'C')     % temperatures in Celsius (converted)
%   fuelRate      Heat input and fuel consumption of a plant.
%       r = fuelRate(Pout, eta, HV)
%   otto          Ideal Otto-cycle (gasoline engine) efficiency.
%       eta = otto(r)          % gamma = 1.4 (air)
%       eta = otto(r, gamma)
%   rankine       Rankine (steam) cycle efficiency from the four state enthalpies.
%       r = rankine(h1, h2, h3, h4)        % any consistent unit (kJ/kg or Btu/lb)
% ---------------- powerflow: Losses, power flow, dispatch (Topics 7, 9)
%   econDispatch  Economic dispatch by equal incremental cost (lambda), optional losses and limits.
%       r = econDispatch(PL, b, c)                 % no losses
%       r = econDispatch(PL, b, c, B)              % losses Ploss = sum(B_k P_k^2)
%       r = econDispatch(PL, b, c, B, Pmin, Pmax)  % generator limits
%   gaussSeidel   Gauss-Seidel power flow with slack, PV and PQ buses.
%       r = gaussSeidel(Y, type, V0, Psch, Qsch)
%       r = gaussSeidel(Y, type, V0, Psch, Qsch, tol, maxit, accel)
%   lineLoss      Transmission (I^2 R) loss and efficiency for a load P at voltage V.
%       r = lineLoss(P, V, R)                  % DC or single-phase unity pf, R = loop resistance
%       r = lineLoss(P, V, R, pf)              % single phase with power factor
%       r = lineLoss(P3, VLL, R, pf, '3ph')    % 3-phase: R per phase, VLL line voltage
%   powerFlowNR   Newton-Raphson power flow (polar form) with slack, PV and PQ buses.
%       r = powerFlowNR(Y, type, V0, Psch, Qsch)
%       r = powerFlowNR(Y, type, V0, Psch, Qsch, tol, maxit)

%% ---------------- course: instructor tools (CourseTools/course)
%   printPolar(val, 'label', 'deg')     course polar printer (MATLAB only; pr works everywhere)
%   texPolar(val, labels, units, 'deg', 3, 16, 'latex')   polar values rendered in a figure
%   StatorFieldSim                      stator rotating-field simulator GUI (Topic 11)
%   LBTestSimulator                     three-light-bulb synchronizing simulator GUI (Topic 4)
%   selftest                            check every tool;   buildLookup  rebuild lookup.txt

%% ======================= WORKED EXAMPLES (one chain per exam topic) =======================
%% Example 1  Transient stability: equal-area criterion and swing curve (L11 sl.60-73)
r = eac(1.0, 3.0, 0, 3.0, 4, 60);              % Pm, Pmax pre/fault/post (pu), H (s), f (Hz)
fprintf('delta0 = %.2f deg, dcr = %.2f deg, tcr = %.1f ms\n', r.d0_deg, r.dcr_deg, 1e3*r.tcr);
r2 = eac(1.0, 2.0, 0.6, 1.8, 5, 60, 70);       % fault curve 0.6, post-fault 1.8, clear at 70 deg
fprintf('clear at 70 deg: stable = %d, max swing = %.1f deg, tc = %.1f ms\n', r2.stable, r2.dx_deg, 1e3*r2.tc);
figure; swingSim(5, 60, 1.0, 2.0, 0.6, 1.8, r2.tc, 2);       % delta(t) for that clearing time

%% Example 2  Line voltage regulation and voltage stability (L8 sl.73-76, L11 sl.5-32)
M  = abcdLine(0.03e-3, 1.0e-6, 11e-12, 0, 250e3, 60);       % R, L, C, G per meter, length (m), f
printAbcd(M, 'Line');
VR = 345e3/sqrt(3);                                         % receiving phase voltage, 0 deg
IR = iFromS(sPF(300e6/3, 0.9, 'lag'), VR);                  % 300 MW 3-phase at 0.9 lag
[VS, IS] = abcdSend(M, VR, IR);
pr(VS/1e3, 'VS', 'kV');  pr(IS, 'IS', 'A');
g = lineReg(M, VR, IR);  fprintf('regulation = %.2f %%\n', 100*g.reg);
nc = noseCurve(M, abs(VS), 0.9, 'lag');  fprintf('max deliverable P = %.0f MW (3-phase)\n', 3*nc.Pnose/1e6);

%% Example 3  2-port cascade: step-up transformer, line, series impedance, load (L8 sl.10-24)
Mt = abcdXfmr(1/10) * abcdLine(0.05e-3, 1.1e-6, 10e-12, 0, 80e3, 60) * abcdSeries(5 + 20j);
ZL = 380 + 120j;                                            % load on the 138 kV side (per phase)
Vs = 13.8e3/sqrt(3);  Is = Vs/zin(Mt, ZL);                  % source phase voltage and current
[V2, I2] = abcdRecv(Mt, Vs, Is);                            % step to the load end
pr(zin(Mt, ZL), 'Zin', 'ohm');  pr(V2/1e3, 'V2', 'kV');
fprintf('load %.2f MW per phase, efficiency = %.2f %%\n', real(V2*conj(I2))/1e6, 100*real(V2*conj(I2))/real(Vs*conj(Is)));

%% Example 4  Synchronous generator (L7): operating point, field current, V-curve
s = sgSolve(25e3, sPF(10e6, 0.8, 'lead'), 0.4, 15.08, 1.4, 60);   % per phase: V, S, R, Xs, LfM, f
fprintf('|E| = %.0f V, delta = %.2f deg, If = %.1f A\n', s.Emag, s.delta_deg, s.If);
figure; phasorPlot([25e3 s.E s.jXsI], {'V', 'E', 'jXsI'}, [0 0 25e3 + s.IR]);
d = sgDelta(10e6, 30e3, 25e3, 15.08, 0.4);                % angle needed if |E| = 30 kV
sl = salientLimit(180, 120, 24.5, 12.25);                 % salient-pole static limit
fprintf('delta for |E| = 30 kV: %.2f deg; salient dmax = %.1f deg\n', d, sl.dmax_deg);

%% Example 5  Unsymmetrical fault (L10 sl.26-44)
Zg = [0.05j 0.20j 0.15j];  Zl = [0.90j 0.30j 0.30j];       % [zero pos neg] generator and line (pu)
Zn = 0.02j;                                                % generator neutral impedance
Z0 = Zg(1) + 3*Zn + Zl(1); Z1 = Zg(2) + Zl(2); Z2 = Zg(3) + Zl(3);
for t = {'SLG', 'LL', 'DLG', '3PH'}
  rf = fault(t{1}, 1.0, Z0, Z1, Z2);
  fprintf('%-3s fault: If = %.3f pu,  |Va| = %.3f pu\n', t{1}, rf.If, abs(rf.Vabc(1)));
end

%% Example 6  Three-phase circuit, power factor correction, two-wattmeter (L2, L3)
V  = abcSet(ph(277, 0));                                   % 480 V line, phase a at 0 deg
y  = threePhaseYY(V, 0.5 + 1j, [20+10j 18+12j 22+8j]);     % unbalanced Y load, no neutral
tw = twoWattmeter(V, y.I);
fprintf('source P = %.0f W, two-wattmeter W1 + W2 = %.0f W, line loss %.0f W, eta %.2f %%\n', y.Ptot_src, tw.P, y.Ploss, 100*y.eta);
pc = pfCorrect(y.Ptot_load, cos(angle(sum(y.Sload))), 0.95, 480, 60, 'Y');
fprintf('capacitors: %.1f uF per phase (Y)\n', 1e6*pc.C);

%% Example 7  Transmission efficiency (L1 sl.42-47)
for VL = [120 2400 24000]
  q = lineLoss(100e3, VL, 0.0616);
  fprintf('V = %6d V: I = %8.1f A, loss = %9.1f W, eta = %.4f\n', VL, q.I, q.Ploss, q.eta);
end

%% Example 8  Thermodynamic efficiency (L1 sl.12-30)
fprintf('Carnot %.1f %%, Otto(r=8) %.1f %%, Brayton(rp=15) %.1f %%\n', 100*carnot(2300, 293), 100*otto(8), 100*brayton(15));
rk = rankine(3400, 2200, 190, 200);                         % enthalpies kJ/kg
fu = fuelRate(500e6, rk.eta*0.95, 24e6);                    % 95 % generator, coal 24 MJ/kg
fprintf('Rankine eta = %.1f %%, coal = %.0f t/day\n', 100*rk.eta, fu.perDay);

%% Example 9  Single-line diagram -> Y-bus -> power flow (L9)
br = [1 2 0.02+0.06j 0.06j; 1 3 0.08+0.24j 0.05j; 2 3 0.06+0.18j 0.04j];   % [from to Z Ycharge]
Y  = ybus(br);
pf = powerFlowNR(Y, [1 2 3], [1.05 1.02 1], [0 0.5 -0.9], [0 0 -0.3]);    % slack, PV, PQ
for k = 1:3, fprintf('bus %d: %.4f @ %.3f deg\n', k, abs(pf.V(k)), angle(pf.V(k))*180/pi); end
ed = econDispatch(800, [8 9 7.5], [0.004 0.006 0.009], [], [100 100 50], [400 350 300]);
fprintf('dispatch: P = %s MW, lambda = %.3f $/MWh\n', mat2str(round(10*ed.P)/10), ed.lambda);

%% Example 10  Windings and rotating field (L6)
slotTable(24, 4, 3, 2);                                     % prints the 2-layer slot table
wf = windingFactor(24, 4, 3, 5);                            % 5/6 pitch
fprintf('kp = %.4f, kd = %.4f, kw = %.4f\n', wf.kp, wf.kd, wf.kw);
figure; mmfField(100, 3, 4, 0); hold on; mmfField(100, 3, 4, 30);   % field moves 15 mech deg

%% Example 11  Transformers (L4, L5)
oc = xfmrOC(240, 0.8, 45, 60);  sc = xfmrSC(48, 4.2, 120, 60);     % OC on LV, SC on HV side
p  = struct('a', 2400/240, 'Req', sc.Req, 'Xeq', sc.Xeq, 'Rc', oc.Rc*10^2, 'Xm', oc.Xm*10^2);  % refer OC to HV
x  = xfmrSolve(p, 2400, 5.76*0.8 + 5.76*0.6j);              % rated load at 0.8 pf lag
fprintf('V2 = %.1f V, eta = %.2f %%, VR = %.2f %%\n', abs(x.V2), 100*x.eta, 100*x.VR);
t3 = xfmr3ph('DY', 13.8e3, 13.8e3/277, 500e3);
fprintf('D-Y: secondary %.0f V line, shift %d deg\n', t3.VLL2, t3.shift_deg);
z = zigzag(30); s3 = phaseShifter(20);
fprintf('zig-zag beta = %.3f, phase-shifter tap = %.3f\n', z.beta, s3.tau);

%% Example 12  Magnetic circuit (L4 sl.16-31)
Rc = reluctance(0.36, 9e-4, 3000);  Rg = reluctance(0.5e-3, 9e-4);   % core path, air gap
mc = magCircuit(250, 2, [Rc Rg], [9e-4 9e-4]);
fprintf('phi = %.3e Wb, B = %.3f T, L = %.2f mH, gap takes %.0f %% of the MMF\n', ...
        mc.phi, mc.B(1), 1e3*mc.L, 100*mc.Fdrop(2)/mc.F);
