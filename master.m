%% master.m  -  PowerTools workspace (ENEE 474 Power Systems)
% HOW TO USE
%   1. Run the SETUP section once (click inside it, then Ctrl+Enter / "Run Section").
%      It puts every CourseTools function (all subfolders) on the MATLAB path.
%   2. Solve each question in its own %% section under YOUR WORK and run it with Ctrl+Enter.
%   3. EXAMPLE LIBRARY (bottom): one worked solution per question type, grouped by exam topic.
%      Find one with Ctrl+F on its tag, e.g.  [T1 Transient stability]  or  t_cr  or  2F.
%      Copy the whole section into YOUR WORK and change ONLY its Givens block.
%      Every example ends with a PowerTools check: each "check" line prints
%      hand value | PowerTools value, and the two should agree.
%   4. Slide references: equation comments cite slides as (L11 sl.71). In Final_Exam_Review.html
%      press Ctrl+F and search  sl.71  (the page shows the lecture and slide, e.g. "L11" then "sl.71"), or scroll to the
%      Slide gallery at the bottom: Lecture 11, slide 71.
%   5. QUICK REFERENCE lists every tool and how to call it. Full details: lookup.txt or  help <name>.
%   6. Solvers return a struct:  r = fault('SLG', ...);  r.If,  r.Vabc, ...
%      Call a solver WITHOUT an output to print a labelled summary:  fault('SLG', ...);
%      pr(x, 'label', 'units') prints any value, phasor, matrix or struct (polar + rectangular).
%   7. selftest  checks every tool against an independent calculation.
% CONVENTIONS
%   Phasors are RMS complex numbers, built with ph(mag, deg). Angles you type are in degrees;
%   inside the solutions angles stay in radians and are converted only when printed.
%   Machine and line tools work per phase (multiply power by 3 for three-phase totals).
%   Generator convention (current out of E). alpha = exp(-j*2*pi/3) as in the L10 slides.

%% SETUP  (run once per MATLAB session)
here = fileparts(mfilename('fullpath'));
if isempty(here), here = pwd; end
addpath(genpath(fullfile(here, 'CourseTools')));
format short g
fprintf('CourseTools ready. Example index and quick reference below; full details in lookup.txt.\n');

%% ======================= YOUR WORK =======================
%% Problem 1
% (copy an example from the EXAMPLE LIBRARY here, then edit only its Givens)


%% Problem 2


%% Problem 3


%% ======================= EXAMPLE INDEX =======================
% Ctrl+F the tag or number (e.g. "1C" or "[T5 Fault analysis]") to jump to the solution below.
%   [T1 Transient stability]
%       1A   Bolted fault (Pe = 0): find delta0, delta_max, delta_cr, t_cr
%       1B   Clearing time given (Pe = 0): angle at clearing delta_c, max swing delta_x, back swing delta_y
%       1C   Fault power NOT zero (r1, r2 curves): delta0, delta0_post, delta_max, delta_cr, t_cr
%       1D   Clearing ANGLE given: is it stable? areas A1, A2 available, max swing
%       1E   Network to Pmax: generator X'd + line + mid-line fault, then delta_cr
%       1F   Small disturbance: synchronizing coefficient Sp and swing frequency
%   [T2a Steady-state stability]
%       2A   Power limit of a line: Pmax = |VS||VR|/|B| and the angle for a given P
%       2B   Constant-PF load behind a source reactance: max power (nose) and the two load voltages
%       2C   Shunt (parallel) compensation at the sending end: Xp, capacitor, currents
%       2D   Series compensation: a series capacitor raises Pmax and lowers delta
%   [T2b Voltage regulation]
%       2E   Lossless line at full load: VS needed, no-load voltage and % regulation
%       2F   Lossy long line from R, L, C, G: Z0, A, B, VS, delta, regulation
%       2G   Fixed source voltage and a load impedance: load voltage and current
%       2H   Regulation versus load power factor (lagging, unity, leading)
%   [T3 2-port]
%       3A   Cascade ABCD (transformer, line, series Z, shunt load): total matrix, Zin, bus and load voltages
%       3B   Two branches from one bus: branch Zin, bus voltage, step back to each load, powers, efficiency
%       3C   Pi and T networks, Z-parameters <-> ABCD, reciprocity check (AD - BC = 1)
%   [T4 Synchronous generator]
%       4A   Grid-connected at given P and pf: current, E, delta, field current, Q
%       4B   Field current raised at constant P: new delta, current and Q (V-curve point)
%       4C   Isolated generator with a load impedance: speed, E needed, field current
%       4D   Salient pole: slip test xq, static stability limit delta_max, Pmax, pull-out torque
%   [T5 Fault analysis]
%       5A   Single line-to-ground (SLG) fault: pre-fault, sequence impedances, fault current and voltages
%       5B   Line-to-line (LL) fault between b and c, and the bolted three-phase fault
%       5C   Double line-to-ground (DLG) fault with a grounded load neutral (ZN): currents and ground current
%       5D   Sequence components of an unbalanced set (and back)
%   [T6 AC power & phasors]
%       6A   Complex power, power factor and current from V and I (or from P and pf)
%       6B   Power-factor correction: capacitor kvar and capacitance (1-phase and 3-phase Y bank)
%       6C   Unbalanced Y-Y with line impedance, no neutral: V_O', currents, powers, efficiency
%       6D   Two-wattmeter readings and the Y <-> Delta equivalent load
%   [T7 Transmission efficiency]
%       7A   DC / single-phase line: loss and efficiency at different load voltages
%       7B   Three-phase line: same power at two line voltages, loss ratio, effect of power factor
%       7C   Minimum efficiency -> maximum line resistance -> maximum copper cable length
%   [T8 Thermodynamic efficiency]
%       8A   Carnot limit (kelvin and Celsius inputs)
%       8B   Otto engine: efficiency, work per cycle, power, torque
%       8C   Rankine steam plant: cycle and plant efficiency, fuel heat, heat rate
%       8D   Brayton (gas turbine) efficiency from the pressure ratio
%   [T9 Single-line diagrams]
%       9A   Y-bus from the drawn branches (line charging and a shunt capacitor)
%       9B   Bus types, scheduled net power, power-flow solution (Gauss-Seidel by hand, Newton-Raphson check)
%       9C   Exact long-line pi into the Y-bus (lines given by R, L, C and length)
%   [T10 Slot filling]
%       10A  Winding layout numbers: slots per group, coils per pole, slot/pole/coil pitch, phase spacing, table
%       10B  Winding factors: pitch factor kp, distribution factor kd, kw (fundamental)
%       10C  Harmonic winding factors: which coil pitch suppresses the 5th harmonic
%   [T11 Field superposition]
%       11A  MMF amplitude: one phase Fm, three phases 3/2 Fm, two phases Fm; synchronous speed
%       11B  Net MMF at a point and instant, and where the peak is at that instant
%       11C  Direction of rotation: swap phases B and C, and a two-phase machine
%   [T12 3-phase & phase-shifting transformers]
%       12A  Connection ratios: turns ratio, secondary line voltage, currents, 30 deg shift
%       12B  Y-Delta bank feeding a Y load: per-phase model, current, output, efficiency
%       12C  Phase shifter (tapped Delta ring): tap fraction, output ratio, Delta-Delta ratio
%       12D  Zig-zag connection: beta, magnitude ratio, turns ratio for a target voltage
%       12E  Open-Delta (V-V) bank: capacity and efficiency versus Delta-Delta
%   [T13 Magnetic circuits]
%       13A  Gapped core: reluctances, flux, B, H in the gap, gap MMF share, inductance
%       13B  Three-leg core with parallel paths: total reluctance, centre flux, flux split
%       13C  Two windings on one core: open-circuit flux and current, then a resistive load (N1 I1 - N2 I2 = R phi)
%       13D  Inverse problem: current needed for a target flux density in the gap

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

%% ======================= EXAMPLE LIBRARY =======================
% Each example: Question, Givens (edit only these), Solution (with slide refs), PowerTools check.

%% [T1 Transient stability] 1A  Bolted fault (Pe = 0): find delta0, delta_max, delta_cr, t_cr
% Question: a generator sends Pm to an infinite bus. The power-angle curve is Pmax*sin(delta)
% before and after the fault. A bolted three-phase fault makes Pe = 0 while it lasts.
% Find the starting angle, the point of no return, the critical clearing angle and time.
clear;
% ---- Givens (edit only this block) ----
f    = 60;          % system frequency [Hz]
H    = 4.0;         % inertia constant [s]
Pm   = 1.0;         % mechanical power [pu]
Pmax = 3.0;         % power-angle curve peak, pre = post fault [pu]
% ---- Solution ----
w0   = 2*pi*f;                                 % synchronous electrical speed [rad/s]
d0   = asin(Pm/Pmax);                          % Pm = Pmax sin(d0)            (L11 sl.69)
dmax = pi - d0;                                % second crossing of Pm         (L11 sl.71)
dcr  = acos(sin(d0)*(pi - 2*d0) - cos(d0));    % EAC.9, A1 = A2 at dmax        (L11 sl.71)
tcr  = sqrt(4*H*(dcr - d0)/(w0*Pm));           % EAC.10, Pe = 0 during fault   (L11 sl.72)
fprintf('delta0 = %.4f deg, delta_max = %.4f deg\n', d0*180/pi, dmax*180/pi);
fprintf('delta_cr = %.4f deg, t_cr = %.2f ms\n', dcr*180/pi, tcr*1e3);
% ---- PowerTools check ----
% eac(Pm, PmaxPre, PmaxFault, PmaxPost, H, f): PmaxFault = 0 for a bolted fault
PmaxFault = 0;
r = eac(Pm, Pmax, PmaxFault, Pmax, H, f);
fprintf('check delta0: %.4f | %.4f deg\n', d0*180/pi, r.d0_deg);
fprintf('check delta_cr: %.4f | %.4f deg\n', dcr*180/pi, r.dcr_deg);
fprintf('check t_cr: %.4f | %.4f ms\n', tcr*1e3, r.tcr*1e3);

%% [T1 Transient stability] 1B  Clearing time given (Pe = 0): angle at clearing delta_c, max swing delta_x, back swing delta_y
% Question: same setup as 1A, but the fault is cleared at tc. Where is the rotor when the fault
% clears, how far does it swing forward and back, and is the system stable?
clear;
% ---- Givens ----
f    = 60;          % [Hz]
H    = 5.0;         % [s]
Pm   = 1.0;         % [pu]
Pmax = 2.5;         % pre = post fault peak [pu]
tc   = 80e-3;       % clearing time [s]
tEnd = 2;           % simulation window for the check [s]
% ---- Solution ----
w0   = 2*pi*f;
d0   = asin(Pm/Pmax);                          % (L11 sl.69)
dmax = pi - d0;                                % (L11 sl.71)
dc   = (w0/(4*H))*Pm*tc^2 + d0;                % EAC.5: Pe = 0 -> delta grows as t^2 (L11 sl.64)
areaForward = @(dx) cos(dx) + (Pm/Pmax)*(dx - d0) - cos(dc);          % EAC.7, A1 = A2 (L11 sl.65)
dx   = fzero(areaForward, [dc, dmax]);         % forward swing [rad]
areaReverse = @(dy) Pm*dy + Pmax*cos(dy) - (Pm*dx + Pmax*cos(dx));    % EAC.8, A3 = A4 (L11 sl.67)
dy   = fzero(areaReverse, [-pi/2, d0]);        % back swing [rad]
stable = dx < dmax;
fprintf('delta_c = %.4f, delta_x = %.4f, delta_y = %.4f deg, stable = %d\n', dc*180/pi, dx*180/pi, dy*180/pi, stable);
% ---- PowerTools check ----
PmaxFault = 0;
s = swingSim(H, f, Pm, Pmax, PmaxFault, Pmax, tc, tEnd);          % simulated swing curve
r = eac(Pm, Pmax, PmaxFault, Pmax, H, f, dc*180/pi);              % areas at this clearing angle
fprintf('check delta_x: %.4f | %.4f deg\n', dx*180/pi, r.dx_deg);
fprintf('check delta_x vs swingSim peak: %.4f | %.4f deg\n', dx*180/pi, s.dpeak_deg);
fprintf('check delta_y vs swingSim min: %.4f | %.4f deg\n', dy*180/pi, min(s.delta_deg));

%% [T1 Transient stability] 1C  Fault power NOT zero (r1, r2 curves): delta0, delta0_post, delta_max, delta_cr, t_cr
% Question: during the fault the curve drops to r1*Pmax; after clearing (a line removed) it is
% r2*Pmax. Find the critical clearing angle and time.
clear;
% ---- Givens ----
f    = 60;          % [Hz]
H    = 5.0;         % [s]
Pm   = 1.0;         % [pu]
Pmax = 2.0;         % pre-fault peak [pu]
r1   = 0.3;         % fault curve = r1*Pmax
r2   = 0.8;         % post-fault curve = r2*Pmax
tSearch = 1.0;      % window to search for t_cr [s]
% ---- Solution ----
w0        = 2*pi*f;
PmaxFault = r1*Pmax;
PmaxPost  = r2*Pmax;
d0     = asin(Pm/Pmax);                        % start on the pre-fault curve (L11 sl.69)
d0post = asin(Pm/PmaxPost);                    % post-fault resting angle     (L11 sl.73)
dmax   = pi - d0post;                          % post-fault point of no return
numerator   = (Pm/Pmax)*(d0 - dmax) + r1*cos(d0) - r2*cos(dmax);   % EAC.11 with dx = dmax (L11 sl.73, 77)
denominator = r1 - r2;
dcr = acos(numerator/denominator);
% No closed form for t_cr when Pe ~= 0: integrate the fault-on swing equation (L11 sl.43-44)
swingFault = @(t, x) [x(2); w0/(2*H)*(Pm - PmaxFault*sin(x(1)))];
odeOptions = odeset('RelTol', 1e-10, 'AbsTol', 1e-12);
[tF, xF]   = ode45(swingFault, [0 tSearch], [d0; 0], odeOptions);
kCross = find(xF(:,1) >= dcr, 1);
tcr    = interp1(xF(kCross-1:kCross, 1), tF(kCross-1:kCross), dcr);
fprintf('delta0 = %.4f, delta0_post = %.4f, delta_max = %.4f deg\n', d0*180/pi, d0post*180/pi, dmax*180/pi);
fprintf('delta_cr = %.4f deg, t_cr = %.2f ms\n', dcr*180/pi, tcr*1e3);
% ---- PowerTools check ----
r = eac(Pm, Pmax, PmaxFault, PmaxPost, H, f);
fprintf('check delta_max: %.4f | %.4f deg\n', dmax*180/pi, r.dmax_deg);
fprintf('check delta_cr: %.4f | %.4f deg\n', dcr*180/pi, r.dcr_deg);
fprintf('check t_cr: %.3f | %.3f ms\n', tcr*1e3, r.tcr*1e3);
eacPlot(Pm, Pmax, PmaxFault, PmaxPost, [], H, f);   % shaded A1 = A2 picture

%% [T1 Transient stability] 1D  Clearing ANGLE given: is it stable? areas A1, A2 available, max swing
% Question: for the curves of 1C, the fault is cleared at delta_c. Compare the accelerating area
% with the decelerating area available before delta_max, and find the max swing if stable.
clear;
% ---- Givens ----
Pm     = 1.0;       % [pu]
Pmax   = 2.0;       % pre-fault peak [pu]
r1     = 0.3;       % fault curve = r1*Pmax
r2     = 0.8;       % post-fault curve = r2*Pmax
dcDeg  = 70;        % clearing angle [deg]
% ---- Solution (areas from L11 sl.61-65, 73) ----
PmaxFault = r1*Pmax;
PmaxPost  = r2*Pmax;
d0   = asin(Pm/Pmax);
dmax = pi - asin(Pm/PmaxPost);
dc   = dcDeg*pi/180;
A1   = Pm*(dc - d0) + PmaxFault*(cos(dc) - cos(d0));            % speed gained (fault curve below Pm)
A2av = PmaxPost*(cos(dc) - cos(dmax)) - Pm*(dmax - dc);         % slowing area available up to dmax
stable = A2av >= A1;
A2 = @(dx) PmaxPost*(cos(dc) - cos(dx)) - Pm*(dx - dc);         % area from dc to dx
if stable
  dx = fzero(@(dx) A2(dx) - A1, [dc, dmax]);
else
  dx = NaN;
end
fprintf('A1 = %.5f, A2 available = %.5f, stable = %d, delta_x = %.4f deg\n', A1, A2av, stable, dx*180/pi);
% ---- PowerTools check (angles and areas need no H or f) ----
r = eac(Pm, Pmax, PmaxFault, PmaxPost, [], [], dcDeg);
fprintf('check A1: %.6f | %.6f\n', A1, r.A1);
fprintf('check A2 available: %.6f | %.6f\n', A2av, r.A2avail);
fprintf('check delta_x: %.4f | %.4f deg\n', dx*180/pi, r.dx_deg);
eacPlot(Pm, Pmax, PmaxFault, PmaxPost, dcDeg);

%% [T1 Transient stability] 1E  Network to Pmax: generator X'd + line + mid-line fault, then delta_cr
% Question: E' behind X'd feeds an infinite bus V through a line (pi model). A fault to ground
% through Zfault occurs at the middle of the line, then clears (line back in service).
% Find Pmax before/during/after from the ABCD matrices, then delta_cr and t_cr.
clear;
% ---- Givens (per unit) ----
f      = 60;        % [Hz]
H      = 5.0;       % [s]
Pm     = 1.0;       % [pu]
Ep     = 1.2;       % |E'| [pu]
V      = 1.0;       % infinite bus |V| [pu]
Xdp    = 0.3;       % generator transient reactance [pu]
Xline  = 0.4;       % line series reactance [pu]
Bsh    = 0.05;      % line shunt admittance at EACH end (j*Bsh) [pu]
Zfault = 0.1j;      % fault impedance to ground at mid-line [pu]
% ---- Solution ----
Mgen  = [1 1j*Xdp; 0 1];                                   % series element [1 Z; 0 1]     (L8 sl.12)
shuntEnd  = [1 0; 1j*Bsh 1];                               % shunt admittance [1 0; Y 1]
halfLine  = [1 1j*Xline/2; 0 1];                           % half the series reactance
Mpre  = Mgen*shuntEnd*[1 1j*Xline; 0 1]*shuntEnd;          % cascade = product (L8 sl.11)
Mflt  = Mgen*shuntEnd*halfLine*[1 0; 1/Zfault 1]*halfLine*shuntEnd;   % fault = shunt at mid-line
Mpost = Mpre;                                              % fault cleared, line restored
PmaxPre   = Ep*V/abs(Mpre(1,2));                           % lossless: P = (E'V/|B|) sin(delta) (L11 sl.51, 53)
PmaxFault = Ep*V/abs(Mflt(1,2));
PmaxPost  = Ep*V/abs(Mpost(1,2));
d0   = asin(Pm/PmaxPre);
dmax = pi - asin(Pm/PmaxPost);
dcr  = acos((Pm*(dmax - d0) + PmaxPost*cos(dmax) - PmaxFault*cos(d0))/(PmaxPost - PmaxFault));   % EAC.11 (L11 sl.73)
fprintf('Pmax pre/fault/post = %.4f %.4f %.4f pu, delta_cr = %.4f deg\n', PmaxPre, PmaxFault, PmaxPost, dcr*180/pi);
% ---- PowerTools check ----
MgenT = abcdSeries(1j*Xdp);
MpreT = MgenT*abcdPi(1j*Bsh, 1j*Xline, 1j*Bsh);
MfltT = MgenT*abcdShunt(1/(1j*Bsh))*abcdSeries(1j*Xline/2)*abcdShunt(Zfault)*abcdSeries(1j*Xline/2)*abcdShunt(1/(1j*Bsh));
r = eac(Pm, Ep*V/abs(MpreT(1,2)), Ep*V/abs(MfltT(1,2)), Ep*V/abs(MpreT(1,2)), H, f);
fprintf('check Pmax fault: %.5f | %.5f pu\n', PmaxFault, Ep*V/abs(MfltT(1,2)));
fprintf('check delta_cr: %.4f | %.4f deg\n', dcr*180/pi, r.dcr_deg);

%% [T1 Transient stability] 1F  Small disturbance: synchronizing coefficient Sp and swing frequency
% Question: after a small disturbance the rotor oscillates about delta0. Find Sp and the
% natural frequency of the oscillation.
clear;
% ---- Givens ----
f    = 60;          % [Hz]
H    = 4.0;         % [s]
Pm   = 1.0;         % [pu]
Pmax = 3.0;         % [pu]
% ---- Solution ----
w0     = 2*pi*f;
d0     = asin(Pm/Pmax);
Sp     = Pmax*cos(d0);                         % synchronizing coefficient (L11 sl.55-56)
gamma  = sqrt(w0*Sp/(2*H));                    % swing frequency [rad/s]
fSwing = gamma/(2*pi);                         % [Hz]
fprintf('Sp = %.4f pu, gamma = %.4f rad/s, f = %.4f Hz, period = %.4f s\n', Sp, gamma, fSwing, 1/fSwing);
% ---- PowerTools check ----
r = synchCoef(Pmax, d0*180/pi, H, f);
fprintf('check Sp: %.5f | %.5f pu\n', Sp, r.Sp);
fprintf('check swing frequency: %.5f | %.5f Hz\n', fSwing, r.fn);

%% [T2a Steady-state stability] 2A  Power limit of a line: Pmax = |VS||VR|/|B| and the angle for a given P
% Question: a lossless line connects two buses held at |VS| and |VR|. Find the line ABCD, the
% steady-state power limit, and the angle delta between VS and VR when the line carries P.
clear;
% ---- Givens (per phase) ----
f       = 60;            % [Hz]
L       = 0.923e-6;      % [H/m]
C       = 14.30e-12;     % [F/m]
lenFrac = 0.1;           % length [wavelengths]
VS      = 200e3;         % |VS| [V rms per phase]
VR      = 200e3;         % |VR| [V rms per phase]
P       = 100e6;         % power carried [W per phase]
% ---- Solution ----
w   = 2*pi*f;
lam = 1/(f*sqrt(L*C));                         % wavelength [m]
len = lenFrac*lam;                             % [m]
Z0  = sqrt(L/C);                               % lossless Z0 [ohm]       (L8 sl.7, 12)
bl  = 2*pi*lenFrac;                            % beta*l [rad]
B   = 1j*Z0*sin(bl);                           % lossless B = jZ0 sin(bl) (L8 sl.12, L11 sl.11)
Pmax  = VS*VR/abs(B);                          % SS.11: limit at delta = 90 deg (L11 sl.7, 15)
delta = asin(P/Pmax);                          % SS.10: P = Pmax sin(delta)
fprintf('|B| = %.3f ohm, Pmax = %.2f MW, delta = %.3f deg\n', abs(B), Pmax/1e6, delta*180/pi);
% ---- PowerTools check ----
M = abcdLine(0, L, C, 0, len, f);              % exact ABCD from per-length values
q = sgPower(VS, VR, delta*180/pi, abs(M(1,2)));   % same power-angle law, X = |B|
fprintf('check |B|: %.4f | %.4f ohm\n', abs(B), abs(M(1,2)));
fprintf('check P at delta: %.4f | %.4f MW\n', P/1e6, q.P/1e6);

%% [T2a Steady-state stability] 2B  Constant-PF load behind a source reactance: max power (nose) and the two load voltages
% Question: a source Vs behind reactance Xs feeds a load at power factor pf. Find the maximum
% power that can be delivered and the two possible load voltages at load power P.
clear;
% ---- Givens ----
Vs     = 7200;      % source voltage [V rms per phase]
Xs     = 5;         % source reactance [ohm]
pf     = 0.9;       % load power factor
pfType = 'lag';     % 'lag' or 'lead'
P      = 3e6;       % load power for the two-voltage part [W]
% ---- Solution ----
sgn = 1;
if strcmp(pfType, 'lead')
  sgn = -1;
end
phi  = sgn*acos(pf);                                          % impedance angle [rad]
Pmax = Vs^2/(2*Xs)*(1 - sin(phi))/cos(phi);                   % nose (L11 sl.26)
quadZ = [P, 2*P*Xs*sin(phi) - Vs^2*cos(phi), P*Xs^2];         % P(|ZL|) = P -> quadratic (L11 sl.24-25)
Zr   = sort(roots(quadZ), 'descend');
VL   = sqrt(P*Zr/cos(phi));                                   % |VL|^2 = P|ZL|/cos(phi)
fprintf('Pmax = %.4f MW; at P: |VL| = %.1f V (upper) and %.1f V (lower)\n', Pmax/1e6, VL(1), VL(2));
% ---- PowerTools check ----
M  = abcdSeries(1j*Xs);                        % source reactance as a 2-port
nc = noseCurve(M, Vs, pf, pfType, P);
nn = noseCurve(M, Vs, pf, pfType);
fprintf('check Pmax: %.5f | %.5f MW\n', Pmax/1e6, nn.Pnose/1e6);
fprintf('check upper |VL|: %.3f | %.3f V\n', VL(1), nc.Vhigh);
fprintf('check lower |VL|: %.3f | %.3f V\n', VL(2), nc.Vlow);

%% [T2a Steady-state stability] 2C  Shunt (parallel) compensation at the sending end: Xp, capacitor, currents
% Question: a lossless line of length l feeds ZL. Find Zin, the parallel reactance that makes
% the input purely resistive, the capacitor value, and the source current before/after.
clear;
% ---- Givens ----
f       = 60;            % [Hz]
L       = 0.923e-6;      % [H/m]
C       = 14.30e-12;     % [F/m]
lenFrac = 0.15;          % [wavelengths]
ZL      = 100 + 60j;     % load [ohm]
VS      = 220e3;         % sending voltage [V rms per phase]
% ---- Solution ----
w   = 2*pi*f;
Z0  = sqrt(L/C);
bl  = 2*pi*lenFrac;
Zin = Z0*(ZL + 1j*Z0*tan(bl))/(Z0 + 1j*ZL*tan(bl));   % SS.15 (L11 sl.8, 17)
Xp  = -real(Zin)^2/imag(Zin) - imag(Zin);              % parallel reactance (L11 sl.18-19)
Ccomp = -1/(w*Xp);                                     % Xp < 0 -> capacitor [F]
Zcomp = 1/(1/Zin + 1/(1j*Xp));                         % compensated input
fprintf('Zin = %.3f %+.3fj, Xp = %.3f ohm, C = %.3f uF\n', real(Zin), imag(Zin), Xp, Ccomp*1e6);
fprintf('|IS| before = %.2f A, after = %.2f A\n', abs(VS/Zin), abs(VS/Zcomp));
% ---- PowerTools check ----
len = lenFrac/(f*sqrt(L*C));                           % length in metres
M   = abcdLine(0, L, C, 0, len, f);
ZinT = zin(M, ZL);
XpT  = parallelCompX(ZinT);
fprintf('check Zin real: %.4f | %.4f ohm\n', real(Zin), real(ZinT));
fprintf('check Xp: %.4f | %.4f ohm\n', Xp, XpT);
fprintf('check compensated R: %.4f | %.4f ohm\n', real(Zcomp), real(par(ZinT, 1j*XpT)));

%% [T2a Steady-state stability] 2D  Series compensation: a series capacitor raises Pmax and lowers delta
% Question: a line of series reactance X connects |VS| and |VR|. A series capacitor cancels a
% fraction k of X. Find Pmax and the angle at power P with and without compensation.
clear;
% ---- Givens (per phase) ----
VS = 1.0;           % [pu]
VR = 1.0;           % [pu]
X  = 0.8;           % line series reactance [pu]
k  = 0.4;           % fraction of X cancelled by the capacitor
P  = 0.9;           % power carried [pu]
% ---- Solution (L11 sl.20, 24: series capacitor reduces line reactance) ----
Xc     = k*X;                                  % capacitor reactance magnitude [pu]
Xnew   = X - Xc;                               % net series reactance
Pmax0  = VS*VR/X;                              % P = (VS VR/X) sin(delta)
Pmax1  = VS*VR/Xnew;
delta0 = asin(P/Pmax0);
delta1 = asin(P/Pmax1);
fprintf('Pmax: %.4f -> %.4f pu; delta at P: %.3f -> %.3f deg\n', Pmax0, Pmax1, delta0*180/pi, delta1*180/pi);
% ---- PowerTools check ----
M  = abcdSeries(1j*X)*abcdSeries(-1j*Xc);      % line then series capacitor
q1 = sgPower(VS, VR, delta1*180/pi, abs(M(1,2)));
fprintf('check Pmax compensated: %.5f | %.5f pu\n', Pmax1, q1.Pmax);
fprintf('check P at delta1: %.5f | %.5f pu\n', P, q1.P);

%% [T2b Voltage regulation] 2E  Lossless line at full load: VS needed, no-load voltage and % regulation
% Question: a lossless line must deliver Prat at power factor pf with |VL| held. Find VS, the
% receiving voltage at no load (VS fixed) and the percent regulation.
clear;
% ---- Givens (per phase) ----
f       = 60;            % [Hz]
L       = 0.923e-6;      % [H/m]
C       = 14.30e-12;     % [F/m]
lenFrac = 0.1;           % [wavelengths]
VLfl    = 200e3;         % full-load receiving voltage [V rms]
Prat    = 100e6;         % full-load power [W]
pf      = 0.9;           % load power factor
pfType  = 'lag';         % 'lag' or 'lead'
% ---- Solution ----
len = lenFrac/(f*sqrt(L*C));                   % [m]
Z0  = sqrt(L/C);
bl  = 2*pi*lenFrac;
A   = cos(bl);                                 % lossless ABCD (L8 sl.12, L11 sl.11)
B   = 1j*Z0*sin(bl);
sgn = -1;
if strcmp(pfType, 'lead')
  sgn = 1;
end
IL  = Prat/(VLfl*pf)*exp(1j*sgn*acos(pf));     % load current [A]
VS  = A*VLfl + B*IL;                           % (L8 sl.10)
VLnl = abs(VS)/abs(A);                         % no load: VR = VS/A (L11 sl.27-29)
reg  = (VLnl - VLfl)/VLfl;
fprintf('|VS| = %.2f kV at %.3f deg, VL no-load = %.2f kV, regulation = %.2f %%\n', abs(VS)/1e3, angle(VS)*180/pi, VLnl/1e3, 100*reg);
% ---- PowerTools check ----
M = abcdLine(0, L, C, 0, len, f);
g = lineReg(M, VLfl, iFromS(sPF(Prat, pf, pfType), VLfl));
fprintf('check |VS|: %.4f | %.4f kV\n', abs(VS)/1e3, abs(g.V1)/1e3);
fprintf('check regulation: %.4f | %.4f %%\n', 100*reg, 100*g.reg);

%% [T2b Voltage regulation] 2F  Lossy long line from R, L, C, G: Z0, A, B, VS, delta, regulation
% Question: a lossy line of given length delivers P at pf with |VL| held. Find Z0, A, B, IL, VS,
% the angle between VS and VL, the no-load voltage and the regulation.
clear;
% ---- Givens (per phase) ----
f      = 60;            % [Hz]
R      = 0.534e-3;      % [ohm/m]
L      = 0.905e-6;      % [H/m]
C      = 13.56e-12;     % [F/m]
G      = 0;             % [S/m]
len    = 250e3;         % [m]
VL     = 132e3;         % load voltage [V rms]
P      = 30e6;          % load power [W]
pf     = 0.95;          % load power factor
pfType = 'lag';         % 'lag' or 'lead'
% ---- Solution ----
w   = 2*pi*f;
z   = R + 1j*w*L;                              % (L8 sl.7)
y   = G + 1j*w*C;
Z0  = sqrt(z/y);
gam = sqrt(z*y);
A   = cosh(gam*len);                           % (L8 sl.9-10)
B   = Z0*sinh(gam*len);
sgn = -1;
if strcmp(pfType, 'lead')
  sgn = 1;
end
IL  = P/(VL*pf)*exp(1j*sgn*acos(pf));
VS  = A*VL + B*IL;
delta = angle(VS) - angle(VL);
VLnl  = abs(VS)/abs(A);                        % (L11 sl.27-29)
reg   = (VLnl - VL)/VL;
fprintf('|Z0| = %.3f ohm, |A| = %.5f, |B| = %.4f ohm\n', abs(Z0), abs(A), abs(B));
fprintf('|VS| = %.3f kV, delta = %.4f deg, VL no-load = %.3f kV, regulation = %.3f %%\n', abs(VS)/1e3, delta*180/pi, VLnl/1e3, 100*reg);
% ---- PowerTools check ----
[M, Z0T] = abcdLine(R, L, C, G, len, f);
g = lineReg(M, VL, iFromS(sPF(P, pf, pfType), VL));
fprintf('check |Z0|: %.4f | %.4f ohm\n', abs(Z0), abs(Z0T));
fprintf('check |VS|: %.4f | %.4f kV\n', abs(VS)/1e3, abs(g.V1)/1e3);
fprintf('check regulation: %.4f | %.4f %%\n', 100*reg, 100*g.reg);

%% [T2b Voltage regulation] 2G  Fixed source voltage and a load impedance: load voltage and current
% Question: the sending end is held at VS and the far end has load ZL. Find VL, IL and the
% voltage drop; then the load voltage if the load is removed.
clear;
% ---- Givens (per phase) ----
f    = 60;            % [Hz]
R    = 0.03e-3;       % [ohm/m]
L    = 1.0e-6;        % [H/m]
C    = 11e-12;        % [F/m]
G    = 0;             % [S/m]
len  = 200e3;         % [m]
VS   = 132e3;         % sending voltage [V rms], reference
ZL   = 400 + 150j;    % load [ohm]
% ---- Solution ----
w   = 2*pi*f;
z   = R + 1j*w*L;
y   = G + 1j*w*C;
Z0  = sqrt(z/y);
gam = sqrt(z*y);
A   = cosh(gam*len);
B   = Z0*sinh(gam*len);
VL  = VS/(A + B/ZL);                           % VS = A VL + B VL/ZL (L8 sl.10, 19)
IL  = VL/ZL;
VLnl = VS/A;                                   % open load (L11 sl.27)
fprintf('|VL| = %.3f kV at %.3f deg, |IL| = %.2f A, no-load |VL| = %.3f kV\n', abs(VL)/1e3, angle(VL)*180/pi, abs(IL), abs(VLnl)/1e3);
% ---- PowerTools check ----
M = abcdLine(R, L, C, G, len, f);
[VLT, ILT] = loadVoltage(M, VS, ZL);
fprintf('check |VL|: %.4f | %.4f kV\n', abs(VL)/1e3, abs(VLT)/1e3);
fprintf('check |IL|: %.4f | %.4f A\n', abs(IL), abs(ILT));

%% [T2b Voltage regulation] 2H  Regulation versus load power factor (lagging, unity, leading)
% Question: the same |S| is delivered at |VL| through the same line at three power factors.
% Compare the required |VS| and the regulation.
clear;
% ---- Givens (per phase) ----
f       = 60;              % [Hz]
L       = 0.923e-6;        % [H/m]
C       = 14.30e-12;       % [F/m]
lenFrac = 0.1;             % [wavelengths]
VL      = 200e3;           % receiving voltage held [V rms]
Smag    = 100e6;           % apparent power [VA]
pfList  = [0.9 1.0 0.9];   % power factors to compare
typeList = {'lag', 'lag', 'lead'};   % (unity uses 'lag' with pf = 1)
% ---- Solution (L11 sl.30-32: leading PF lowers the regulation) ----
len = lenFrac/(f*sqrt(L*C));
Z0  = sqrt(L/C);
bl  = 2*pi*lenFrac;
A   = cos(bl);
B   = 1j*Z0*sin(bl);
M   = abcdLine(0, L, C, 0, len, f);
for k = 1:numel(pfList)
  sgn = -1;
  if strcmp(typeList{k}, 'lead')
    sgn = 1;
  end
  IL  = Smag/VL*exp(1j*sgn*acos(pfList(k)));
  VS  = A*VL + B*IL;
  reg = (abs(VS)/abs(A) - VL)/VL;
  fprintf('pf %.2f %-4s: |VS| = %.2f kV, regulation = %.2f %%\n', pfList(k), typeList{k}, abs(VS)/1e3, 100*reg);
  % ---- PowerTools check ----
  g = lineReg(M, VL, iFromS(sPF(Smag*pfList(k), pfList(k), typeList{k}), VL));
  fprintf('check regulation pf %.2f %s: %.4f | %.4f %%\n', pfList(k), typeList{k}, 100*reg, 100*g.reg);
end

%% [T3 2-port] 3A  Cascade ABCD (transformer, line, series Z, shunt load): total matrix, Zin, bus and load voltages
% Question: a generator (E behind Zg) feeds an ideal transformer, a line, a series impedance and
% a shunt load. Find the total ABCD, the input impedance, V1, the load voltage and the efficiency.
clear;
% ---- Givens ----
f    = 60;              % [Hz]
E    = 1000;            % generator EMF [V rms]
Rg   = 0.8;             % generator resistance [ohm]
Lg   = 10e-3;           % generator inductance [H]
a    = 1/20;            % transformer N1/N2
R    = 0.534e-3;        % [ohm/m]
L    = 0.905e-6;        % [H/m]
C    = 13.56e-12;       % [F/m]
G    = 0;               % [S/m]
len  = 40e3;            % [m]
Zser = 2 + 10j;         % series impedance after the line [ohm]
Zld  = 3000 + 500j;     % shunt load at the end [ohm]
% ---- Solution ----
w   = 2*pi*f;
Zg  = Rg + 1j*w*Lg;
z   = R + 1j*w*L;
y   = G + 1j*w*C;
Z0  = sqrt(z/y);
gam = sqrt(z*y);
M1  = [a 0; 0 1/a];                                                        % transformer (L8 sl.12)
M2  = [cosh(gam*len), Z0*sinh(gam*len); sinh(gam*len)/Z0, cosh(gam*len)];  % line (L8 sl.10)
M3  = [1 Zser; 0 1];                                                       % series Z
M4  = [1 0; 1/Zld 1];                                                      % shunt load
M   = M1*M2*M3*M4;                             % cascade = product in order (L8 sl.11)
Zin = M(1,1)/M(2,1);                           % open output: Zin = A/C (L8 sl.19, 21)
I1  = E/(Zg + Zin);
V1  = Zin*I1;
x   = M\[V1; I1];                              % step to the far end (L8 sl.23)
VL  = x(1);
eta = (abs(VL)^2*real(1/Zld))/real(V1*conj(I1));
fprintf('A = %.5f @ %.4f deg, |Zin| = %.4f ohm, |V1| = %.2f V, |VL| = %.1f V, eta = %.4f %%\n', ...
        abs(M(1,1)), angle(M(1,1))*180/pi, abs(Zin), abs(V1), abs(VL), 100*eta);
% ---- PowerTools check ----
MT = abcdXfmr(a)*abcdLine(R, L, C, G, len, f)*abcdSeries(Zser)*abcdShunt(Zld);
ZinT = zin(MT, Inf);
[VLT, ILT] = abcdRecv(MT, V1, E/(Zg + ZinT));
fprintf('check |A|: %.6f | %.6f\n', abs(M(1,1)), abs(MT(1,1)));
fprintf('check |Zin|: %.5f | %.5f ohm\n', abs(Zin), abs(ZinT));
fprintf('check |VL|: %.3f | %.3f V\n', abs(VL), abs(VLT));

%% [T3 2-port] 3B  Two branches from one bus: branch Zin, bus voltage, step back to each load, powers, efficiency
% Question: bus 1 feeds branch 1 (transformer + long line + load Z3) and branch 2 (short line +
% load Z5) through generator impedance Zg. Find all bus voltages and the load powers.
clear;
% ---- Givens ----
f    = 60;              % [Hz]
E    = 225;             % [V rms]
Rg   = 0.3;             % [ohm]
Lg   = 50e-3;           % [H]
a    = 0.1;             % transformer N1/N2
R    = 0.534e-3;        % [ohm/m]
L    = 0.905e-6;        % [H/m]
C    = 13.56e-12;       % [F/m]
len1 = 100e3;           % branch 1 line [m]
len2 = 5e3;             % branch 2 line [m]
Z3   = 4000 + 1000j;    % load at the end of branch 1 [ohm]
Z5   = 10 + 3j;         % load at the end of branch 2 [ohm]
% ---- Solution ----
w   = 2*pi*f;
Zg  = Rg + 1j*w*Lg;
z   = R + 1j*w*L;
y   = 1j*w*C;
Z0  = sqrt(z/y);
gam = sqrt(z*y);
line = @(d) [cosh(gam*d), Z0*sinh(gam*d); sinh(gam*d)/Z0, cosh(gam*d)];   % (L8 sl.10)
B1 = [a 0; 0 1/a]*line(len1)*[1 0; 1/Z3 1];    % branch 1 cascade (L8 sl.11)
B2 = line(len2)*[1 0; 1/Z5 1];                 % branch 2 cascade
Zin1 = B1(1,1)/B1(2,1);                        % (L8 sl.21)
Zin2 = B2(1,1)/B2(2,1);
Zbus = Zin1*Zin2/(Zin1 + Zin2);                % branches in parallel
Ig   = E/(Zg + Zbus);
V1   = Zbus*Ig;
x3 = ([a 0; 0 1/a]*line(len1)) \ [V1; V1/Zin1];   % step back (L8 sl.23)
x4 = line(len2) \ [V1; V1/Zin2];
P3 = abs(x3(1))^2*real(1/Z3);
P5 = abs(x4(1))^2*real(1/Z5);
eta = (P3 + P5)/real(V1*conj(Ig));
fprintf('|V1| = %.3f V, |V3| = %.3f V, |V4| = %.3f V, P3 = %.2f W, P5 = %.2f W, eta = %.2f %%\n', ...
        abs(V1), abs(x3(1)), abs(x4(1)), P3, P5, 100*eta);
% ---- PowerTools check ----
M1 = abcdXfmr(a)*abcdLine(R, L, C, 0, len1, f);
M2 = abcdLine(R, L, C, 0, len2, f);
ZbusT = par(zin(M1*abcdShunt(Z3), Inf), zin(M2*abcdShunt(Z5), Inf));
[V3T, I3T] = abcdRecv(M1, V1, V1/zin(M1*abcdShunt(Z3), Inf));
fprintf('check |Zbus|: %.5f | %.5f ohm\n', abs(Zbus), abs(ZbusT));
fprintf('check |V3|: %.4f | %.4f V\n', abs(x3(1)), abs(V3T));

%% [T3 2-port] 3C  Pi and T networks, Z-parameters <-> ABCD, reciprocity check (AD - BC = 1)
% Question: write the ABCD of a pi network and of a T network from their elements, convert the
% pi to Z-parameters and back, and check reciprocity.
clear;
% ---- Givens ----
Y1 = 1e-4j;         % pi: shunt admittance at port 1 [S]
Zs = 5 + 40j;       % pi: series impedance [ohm]
Y2 = 2e-4j;         % pi: shunt admittance at port 2 [S]
Z1 = 2 + 20j;       % T: series impedance at port 1 [ohm]
Ysh = 2e-4j;        % T: shunt admittance [S]
Z2 = 3 + 25j;       % T: series impedance at port 2 [ohm]
% ---- Solution (L8 sl.12-14, 16-18) ----
Mpi = [1 + Zs*Y2, Zs; Y1 + Y2 + Y1*Y2*Zs, 1 + Zs*Y1];        % pi network
MT  = [1 + Z1*Ysh, Z1 + Z2 + Z1*Z2*Ysh; Ysh, 1 + Z2*Ysh];      % T network
Zp  = [Mpi(1,1)/Mpi(2,1), det(Mpi)/Mpi(2,1); 1/Mpi(2,1), Mpi(2,2)/Mpi(2,1)];   % z11 = A/C ...
Mback = [Zp(1,1)/Zp(2,1), det(Zp)/Zp(2,1); 1/Zp(2,1), Zp(2,2)/Zp(2,1)];       % A = z11/z21 ...
fprintf('pi: A = %.6f %+.6fj, det = %.6f;  T: B = %.4f %+.4fj, det = %.6f\n', real(Mpi(1,1)), imag(Mpi(1,1)), real(det(Mpi)), real(MT(1,2)), imag(MT(1,2)), real(det(MT)));
fprintf('z11 = %.3f %+.3fj ohm, round trip error = %.2e\n', real(Zp(1,1)), imag(Zp(1,1)), max(abs(Mback(:) - Mpi(:))));
% ---- PowerTools check ----
MpiT = abcdPi(Y1, Zs, Y2);
MTT  = abcdT(Z1, Ysh, Z2);
ZpT  = abcd2z(MpiT);
fprintf('check pi B: %.6f | %.6f ohm\n', abs(Mpi(1,2)), abs(MpiT(1,2)));
fprintf('check T B: %.6f | %.6f ohm\n', abs(MT(1,2)), abs(MTT(1,2)));
fprintf('check |z11|: %.4f | %.4f ohm\n', abs(Zp(1,1)), abs(ZpT(1,1)));
fprintf('check det (reciprocal = 1): %.6f | %.6f\n', real(det(Mpi)), real(det(z2abcd(ZpT))));

%% [T4 Synchronous generator] 4A  Grid-connected at given P and pf: current, E, delta, field current, Q
% Question: a generator on a bus at phase voltage V delivers P3 (three-phase) at power factor pf.
% Find the armature current, the internal EMF and load angle, the field current and Q.
clear;
% ---- Givens ----
f      = 60;        % [Hz]
LS     = 40e-3;     % synchronous inductance [H]
R      = 0.4;       % stator resistance [ohm]
LfM    = 1.4;       % rotor-stator mutual inductance [H]
V      = 25e3;      % phase voltage [V rms], 0 deg
P3     = 30e6;      % three-phase power [W]
pf     = 0.8;       % power factor
pfType = 'lead';    % 'lag' or 'lead'
% ---- Solution ----
w   = 2*pi*f;
Xs  = w*LS;                                    % (L7 sl.45)
P   = P3/3;                                    % per phase
sgn = -1;
if strcmp(pfType, 'lead')
  sgn = 1;
end
I   = P/(V*pf)*exp(1j*sgn*acos(pf));           % lagging: negative angle
E   = V + (R + 1j*Xs)*I;                       % KVL, generator convention (L7 sl.30, 47)
delta = angle(E);
If  = sqrt(2)*abs(E)/(w*LfM);                  % |E| = w LfM If/sqrt(2) (L7 sl.38)
Q3  = 3*imag(V*conj(I));                       % three-phase reactive power
fprintf('|I| = %.2f A, |E| = %.2f V, delta = %.3f deg, If = %.3f A, Q3 = %.3f Mvar\n', abs(I), abs(E), delta*180/pi, If, Q3/1e6);
% ---- PowerTools check ----
s = sgSolve(V, sPF(P, pf, pfType), R, Xs, LfM, f);
fprintf('check |E|: %.4f | %.4f V\n', abs(E), s.Emag);
fprintf('check delta: %.4f | %.4f deg\n', delta*180/pi, s.delta_deg);
fprintf('check If: %.5f | %.5f A\n', If, s.If);

%% [T4 Synchronous generator] 4B  Field current raised at constant P: new delta, current and Q (V-curve point)
% Question: the generator of 4A keeps the same P while the field current is scaled by IfScale.
% Find the new load angle, armature current and reactive power.
clear;
% ---- Givens ----
f       = 60;       % [Hz]
LS      = 25e-3;    % [H]
R       = 0.2;      % [ohm]
V       = 8e3;      % [V rms]
P3      = 36e6;     % [W]
pf      = 0.9;      % initial power factor
pfType  = 'lag';    % initial 'lag' or 'lead'
IfScale = 1.2;      % new If / old If
% ---- Solution ----
w   = 2*pi*f;
Xs  = w*LS;
P   = P3/3;
sgn = -1;
if strcmp(pfType, 'lead')
  sgn = 1;
end
I1  = P/(V*pf)*exp(1j*sgn*acos(pf));
E1  = V + (R + 1j*Xs)*I1;                      % initial EMF (L7 sl.47)
E2  = IfScale*abs(E1);                         % |E| scales with If (L7 sl.38)
Z   = R + 1j*Xs;
cosArg = (P*abs(Z)/V + V*cos(angle(Z)))/E2;    % P = (V/|Z|)(E cos(thz - d) - V cos thz) (L7 sl.73-74)
d2  = angle(Z) - acos(cosArg);
I2  = (E2*exp(1j*d2) - V)/Z;
Q2  = imag(V*conj(I2));
fprintf('new delta = %.3f deg, |I| = %.2f A, Q = %.4f Mvar per phase\n', d2*180/pi, abs(I2), Q2/1e6);
% ---- PowerTools check ----
d2T = sgDelta(P, E2, V, Xs, R);
q   = sgPower(E2, V, d2T, Xs, R);
fprintf('check new delta: %.4f | %.4f deg\n', d2*180/pi, d2T);
fprintf('check Q: %.5f | %.5f Mvar\n', Q2/1e6, q.Q/1e6);

%% [T4 Synchronous generator] 4C  Isolated generator with a load impedance: speed, E needed, field current
% Question: a p-pole generator supplies a load |ZL| at pf (lagging) with terminal voltage V.
% Find the synchronous speed, the current, E, the load angle and the field current.
clear;
% ---- Givens ----
f    = 60;          % [Hz]
p    = 6;           % poles
LS   = 60e-3;       % [H]
R    = 0.5;         % [ohm]
LfM  = 1.6;         % [H]
V    = 120;         % terminal phase voltage [V rms]
ZLmag = 10;         % load impedance magnitude [ohm]
pf   = 0.75;        % load power factor (lagging)
% ---- Solution ----
w   = 2*pi*f;
ns  = 120*f/p;                                 % (L7 sl.17)
Xs  = w*LS;
ZL  = ZLmag*exp(1j*acos(pf));                  % lagging load: positive angle
I   = V/ZL;
E   = V + (R + 1j*Xs)*I;                       % (L7 sl.47)
If  = sqrt(2)*abs(E)/(w*LfM);                  % (L7 sl.38)
fprintf('ns = %g rpm, |I| = %.3f A, |E| = %.2f V, delta = %.2f deg, If = %.4f A\n', ns, abs(I), abs(E), angle(E)*180/pi, If);
% ---- PowerTools check ----
[nsT, wmT] = syncSpeed(f, p);
s = sgSolve(V, V*conj(V/ZL), R, Xs, LfM, f);
fprintf('check ns: %.3f | %.3f rpm\n', ns, nsT);
fprintf('check |E|: %.4f | %.4f V\n', abs(E), s.Emag);
fprintf('check If: %.5f | %.5f A\n', If, s.If);

%% [T4 Synchronous generator] 4D  Salient pole: slip test xq, static stability limit delta_max, Pmax, pull-out torque
% Question: from the slip-test currents find xq, then the angle of maximum power, Pmax and the
% pull-out torque. Compare with a round rotor of the same xd.
clear;
% ---- Givens ----
f      = 50;        % [Hz]
p      = 8;         % poles
LSu    = 30e-3;     % unsaturated synchronous inductance [H]
V      = 6e3;       % phase voltage [V rms]
Imax   = 12;        % slip test: largest current [A]
Imin   = 7.5;       % slip test: smallest current [A]
EoverV = 1.4;       % |E0| = EoverV*|V|
% ---- Solution ----
w    = 2*pi*f;
xd   = w*LSu;
xq   = xd*Imin/Imax;                           % slip test (L7 sl.61)
E0   = EoverV*V;
r    = (E0/(2*V))*(xq/(xd - xq));              % (L7 sl.82-83)
dmax = acos((-r + sqrt(r^2 + 2))/2);
P3   = @(d) 3*(V*E0/xd)*sin(d) + (3*V^2/2)*(1/xq - 1/xd)*sin(2*d);
Pmax3  = P3(dmax);
Wsync  = 4*pi*f/p;                             % mechanical speed [rad/s] (L7 sl.17)
Tmax   = Pmax3/Wsync;
Pround = 3*V*E0/xd;
fprintf('xq = %.4f ohm, delta_max = %.3f deg, Pmax = %.4f MW (round rotor %.4f MW), Tmax = %.2f kN m\n', xq, dmax*180/pi, Pmax3/1e6, Pround/1e6, Tmax/1e3);
% ---- PowerTools check ----
xqT = slipTest(Imax, Imin, xd);
sl  = salientLimit(E0, V, xd, xqT);
[nsT, wmT] = syncSpeed(f, p);
fprintf('check xq: %.5f | %.5f ohm\n', xq, xqT);
fprintf('check delta_max: %.4f | %.4f deg\n', dmax*180/pi, sl.dmax_deg);
fprintf('check Pmax3: %.5f | %.5f MW\n', Pmax3/1e6, sl.Pmax3/1e6);
fprintf('check Tmax: %.4f | %.4f kN m\n', Tmax/1e3, sl.Pmax3/wmT/1e3);

%% [T5 Fault analysis] 5A  Single line-to-ground (SLG) fault: pre-fault, sequence impedances, fault current and voltages
% Question: generator EA (R + jXs pre-fault, X'' during the fault) feeds a balanced Y load Z
% (neutral floating) through Ztrans. Phase a faults to ground through Zf at the load bus.
clear;
% ---- Givens ----
EA     = 200;       % generator internal voltage [V rms]
R      = 0.8;       % generator resistance [ohm]
Xs     = 10;        % synchronous reactance [ohm]
Xpp    = 1;         % subtransient reactance [ohm]
Ztrans = 10;        % line impedance [ohm]
Z      = 20;        % load per phase [ohm]
Zf     = 2 + 3j;    % fault impedance [ohm]
% ---- Solution ----
Vpf  = Z*EA/((R + 1j*Xs) + Ztrans + Z);        % pre-fault Thevenin voltage (L10 sl.28, 30)
Ztp  = Ztrans + R + 1j*Xpp;                    % subtransient path (L10 sl.26)
Zpos = Ztp*Z/(Ztp + Z);                        % positive sequence: Ztp || load (L10 sl.20, 22)
Zneg = Zpos;                                   % negative sequence: same network
Z0   = Ztp;                                    % zero sequence: load neutral floating
I0   = Vpf/(Zpos + Zneg + Z0 + 3*Zf);          % SLG: networks in series (L10 sl.32-35)
alpha = exp(-1j*2*pi/3);                       % course alpha (L10 sl.13)
A    = [1 1 1; 1 alpha alpha^2; 1 alpha^2 alpha];
Iabc = A*[I0; I0; I0];
Vabc = A*[-Z0*I0; Vpf - Zpos*I0; -Zneg*I0];
fprintf('|If,a| = %.4f A, |Vf,a| = %.4f V, |Vf,b| = %.4f V\n', abs(Iabc(1)), abs(Vabc(1)), abs(Vabc(2)));
% ---- PowerTools check ----
faultType = 'SLG';
r = fault(faultType, Vpf, Z0, Zpos, Zneg, Zf);
fprintf('check |If,a|: %.5f | %.5f A\n', abs(Iabc(1)), r.If);
fprintf('check |Vf,b|: %.5f | %.5f V\n', abs(Vabc(2)), abs(r.Vabc(2)));

%% [T5 Fault analysis] 5B  Line-to-line (LL) fault between b and c, and the bolted three-phase fault
% Question: same network as 5A. Find the LL fault current through Zf, then the bolted
% three-phase fault current and the ratio of the two bolted currents.
clear;
% ---- Givens ----
EA     = 200;       % [V rms]
R      = 0.8;       % [ohm]
Xs     = 10;        % [ohm]
Xpp    = 1;         % [ohm]
Ztrans = 10;        % [ohm]
Z      = 20;        % [ohm]
Zf     = 2 + 3j;    % [ohm]
% ---- Solution ----
Vpf  = Z*EA/((R + 1j*Xs) + Ztrans + Z);
Ztp  = Ztrans + R + 1j*Xpp;
Zpos = Ztp*Z/(Ztp + Z);
Zneg = Zpos;
Z0   = Ztp;
alpha = exp(-1j*2*pi/3);
A    = [1 1 1; 1 alpha alpha^2; 1 alpha^2 alpha];
I1ll = Vpf/(Zpos + Zneg + Zf);                 % LL: + and - networks in series with Zf (L10 sl.36-39)
Ill  = A*[0; I1ll; -I1ll];
I3   = Vpf/Zpos;                               % bolted 3-phase: positive network only (L10 sl.26)
I1b  = Vpf/(Zpos + Zneg);                      % bolted LL
Ib_bolted = abs(A(2,:)*[0; I1b; -I1b]);
fprintf('LL |If,b| = %.4f A; bolted: 3-phase %.4f A, LL %.4f A, ratio %.5f (sqrt(3)/2 = %.5f)\n', abs(Ill(2)), abs(I3), Ib_bolted, Ib_bolted/abs(I3), sqrt(3)/2);
% ---- PowerTools check ----
Zbolted = 0;
rLL = fault('LL', Vpf, Z0, Zpos, Zneg, Zf);
r3  = fault('3PH', Vpf, Z0, Zpos, Zneg, Zbolted);
rLb = fault('LL', Vpf, Z0, Zpos, Zneg, Zbolted);
fprintf('check LL |If,b|: %.5f | %.5f A\n', abs(Ill(2)), rLL.If);
fprintf('check 3-phase |If|: %.5f | %.5f A\n', abs(I3), r3.If);
fprintf('check bolted ratio: %.6f | %.6f\n', Ib_bolted/abs(I3), rLb.If/r3.If);

%% [T5 Fault analysis] 5C  Double line-to-ground (DLG) fault with a grounded load neutral (ZN): currents and ground current
% Question: the load neutral is grounded through ZN, so the zero-sequence network includes the
% load branch with 3ZN. Phases b and c fault to ground through Zf. Find I+, I-, I0, the phase
% fault currents and the ground current.
clear;
% ---- Givens ----
EA     = 150;       % [V rms]
R      = 0.5;       % [ohm]
Xs     = 8;         % [ohm]
Xpp    = 1.2;       % [ohm]
Ztrans = 5;         % [ohm]
Z      = 15;        % load per phase [ohm]
ZN     = 4;         % load neutral to ground [ohm]
Zf     = 1;         % fault impedance [ohm]
% ---- Solution ----
Ipf  = EA/((R + 1j*Xs) + Ztrans + Z);          % pre-fault (L10 sl.28, 30)
Vpf  = Z*Ipf;
Ztp  = Ztrans + R + 1j*Xpp;
Zpos = Ztp*Z/(Ztp + Z);                        % (L10 sl.20, 22)
Zneg = Zpos;
Z0   = Ztp*(Z + 3*ZN)/(Ztp + Z + 3*ZN);        % load branch carries 3ZN in zero sequence (L10 sl.17-18)
Zground = Z0 + 3*Zf;
I1   = Vpf/(Zpos + Zneg*Zground/(Zneg + Zground));   % DLG connection (L10 sl.40-44)
V1   = Vpf - Zpos*I1;
I2   = -V1/Zneg;
I0   = -V1/Zground;
alpha = exp(-1j*2*pi/3);
A    = [1 1 1; 1 alpha alpha^2; 1 alpha^2 alpha];
If   = A*[I0; I1; I2];
Ig   = If(2) + If(3);                          % = 3 I0
fprintf('|I+| = %.4f, |I-| = %.4f, |I0| = %.4f A; |If,b| = %.4f, |If,c| = %.4f, |Ig| = %.4f A\n', abs(I1), abs(I2), abs(I0), abs(If(2)), abs(If(3)), abs(Ig));
% ---- PowerTools check ----
r = fault('DLG', Vpf, Z0, Zpos, Zneg, Zf);
fprintf('check |I+|: %.5f | %.5f A\n', abs(I1), abs(r.I012(2)));
fprintf('check |If,b|: %.5f | %.5f A\n', abs(If(2)), abs(r.Iabc(2)));
fprintf('check |Ig|: %.5f | %.5f A\n', abs(Ig), r.If);

%% [T5 Fault analysis] 5D  Sequence components of an unbalanced set (and back)
% Question: given three unbalanced phase voltages, find V0, V+ and V-, then rebuild the phases.
clear;
% ---- Givens ----
VaMag    = 100;    % phase a magnitude [V]
VaAngRad = 0;      % phase a angle [rad]
VbMag    = 85;     % phase b magnitude [V]
VbAngRad = -2.2;   % phase b angle [rad]
VcMag    = 105;    % phase c magnitude [V]
VcAngRad = -4.0;   % phase c angle [rad]
% ---- Solution (L10 sl.13, 16) ----
Vabc  = [VaMag*exp(1j*VaAngRad); VbMag*exp(1j*VbAngRad); VcMag*exp(1j*VcAngRad)];
alpha = exp(-1j*2*pi/3);
A     = [1 1 1; 1 alpha alpha^2; 1 alpha^2 alpha];
V012  = (1/3)*[1 1 1; 1 alpha^2 alpha; 1 alpha alpha^2]*Vabc;   % A^-1 = (1/3) conj-pattern
fprintf('V0 = %.4f @ %.3f, V+ = %.4f @ %.3f, V- = %.4f @ %.3f deg\n', abs(V012(1)), angle(V012(1))*180/pi, abs(V012(2)), angle(V012(2))*180/pi, abs(V012(3)), angle(V012(3))*180/pi);
% ---- PowerTools check ----
V012T = toSeq(Vabc);
VabcT = fromSeq(V012T);
fprintf('check |V+|: %.5f | %.5f V\n', abs(V012(2)), abs(V012T(2)));
fprintf('check |V-|: %.5f | %.5f V\n', abs(V012(3)), abs(V012T(3)));
fprintf('check rebuild |Vb|: %.5f | %.5f V\n', abs(Vabc(2)), abs(VabcT(2)));

%% [T6 AC power & phasors] 6A  Complex power, power factor and current from V and I (or from P and pf)
% Question: a load at voltage V draws current I. Find S, P, Q and the power factor; then find
% the current a load of power P at power factor pf draws from the same voltage.
clear;
% ---- Givens ----
Vmag    = 120;    % voltage magnitude [V rms]
VangDeg = 0;      % voltage angle [deg]
Imag    = 10;     % current magnitude [A rms]
IangDeg = -30;    % current angle [deg]
P2     = 5e3;                    % second load: real power [W]
pf2    = 0.8;                    % second load: power factor
pfType = 'lag';                  % 'lag' or 'lead'
% ---- Solution (L2 sl.24, 30-31, 33) ----
V  = Vmag*exp(1j*VangDeg*pi/180);
I  = Imag*exp(1j*IangDeg*pi/180);
S  = V*conj(I);                                % S = V I*
pf = cos(angle(V) - angle(I));
sgn = 1;
if strcmp(pfType, 'lead')
  sgn = -1;
end
S2 = P2 + 1j*sgn*P2*tan(acos(pf2));            % Q = P tan(phi)
I2 = conj(S2/V);                               % I = (S/V)*
fprintf('S = %.2f %+.2fj VA, pf = %.4f; load 2: |I| = %.3f A at %.2f deg\n', real(S), imag(S), pf, abs(I2), angle(I2)*180/pi);
% ---- PowerTools check ----
[ST, PT, QT, pfT] = cpow(V, I);
I2T = iFromS(sPF(P2, pf2, pfType), V);
fprintf('check P: %.4f | %.4f W\n', real(S), PT);
fprintf('check pf: %.5f | %.5f\n', pf, pfT);
fprintf('check |I2|: %.4f | %.4f A\n', abs(I2), abs(I2T));

%% [T6 AC power & phasors] 6B  Power-factor correction: capacitor kvar and capacitance (1-phase and 3-phase Y bank)
% Question: raise the power factor of a load from pf1 to pf2. Find the capacitor kvar, the
% capacitance and the line current before and after.
clear;
% ---- Givens ----
f    = 60;          % [Hz]
V    = 480;         % voltage across the capacitor/load [V rms] (line voltage for the 3-phase bank)
P    = 50e3;        % real power [W] (total for 3-phase)
pf1  = 0.75;        % present power factor (lagging)
pf2  = 0.95;        % target power factor (lagging)
conn = 'Y';         % '1ph', 'Y' or 'D' for the capacitor bank
% ---- Solution (L2 sl.65, 69, 71) ----
w  = 2*pi*f;
Qc = P*(tan(acos(pf1)) - tan(acos(pf2)));      % total capacitor vars
switch conn
  case 'Y'                                     % each capacitor sees the phase voltage
    Vcap = V/sqrt(3);
    nCap = 3;
    k    = sqrt(3);
  case 'D'                                     % each capacitor sees the line voltage
    Vcap = V;
    nCap = 3;
    k    = sqrt(3);
  otherwise                                    % single phase
    Vcap = V;
    nCap = 1;
    k    = 1;
end
Ceach = (Qc/nCap)/(w*Vcap^2);                  % Q = w C V^2 per capacitor
Ibefore = P/(k*V*pf1);
Iafter  = P/(k*V*pf2);
fprintf('Qc = %.3f kvar, C = %.2f uF each (%s), I: %.2f -> %.2f A\n', Qc/1e3, Ceach*1e6, conn, Ibefore, Iafter);
% ---- PowerTools check ----
r = pfCorrect(P, pf1, pf2, V, f, conn);
fprintf('check Qc: %.4f | %.4f kvar\n', Qc/1e3, r.Qc/1e3);
fprintf('check C each: %.4f | %.4f uF\n', Ceach*1e6, r.C*1e6);
fprintf('check I after: %.4f | %.4f A\n', Iafter, r.Inew);

%% [T6 AC power & phasors] 6C  Unbalanced Y-Y with line impedance, no neutral: V_O', currents, powers, efficiency
% Question: a balanced source feeds an unbalanced Y load through equal line impedances with no
% neutral wire. Find the load-neutral voltage, the line currents, the load power and efficiency.
clear;
% ---- Givens ----
Vph = 120;                       % source phase voltage [V rms]
Ztr = 1 + 1j;                    % line impedance per phase [ohm]
ZL  = [20+10j; 15; 10-5j];       % load impedances Z_A, Z_B, Z_C [ohm]
% ---- Solution (L3 sl.24, 28) ----
V   = Vph*exp(-1j*2*pi/3*[0; 1; 2]);           % positive sequence
Y   = 1./(Ztr + ZL);
VOp = sum(V.*Y)/sum(Y);                        % node O' voltage (no neutral)
I   = (V - VOp).*Y;
Pload = sum(abs(I).^2.*real(ZL));              % RMS phasors: no factor 1/2
Psrc  = real(sum(V.*conj(I)));
eta   = Pload/Psrc;
fprintf('|V_O''| = %.4f V, |I_A| = %.4f A, P_load = %.3f W, eta = %.3f %%\n', abs(VOp), abs(I(1)), Pload, 100*eta);
% ---- PowerTools check ----
y = threePhaseYY(V, Ztr, ZL);
fprintf('check |V_O''|: %.5f | %.5f V\n', abs(VOp), abs(y.VN));
fprintf('check P_load: %.4f | %.4f W\n', Pload, y.Ptot_load);
fprintf('check eta: %.5f | %.5f %%\n', 100*eta, 100*y.eta);

%% [T6 AC power & phasors] 6D  Two-wattmeter readings and the Y <-> Delta equivalent load
% Question: for a balanced Y load, find the two wattmeter readings (meters on A and B, common
% lead on C), check that they add to P, find Q from them, and convert the load to Delta.
clear;
% ---- Givens ----
Vph = 277;                       % phase voltage [V rms]
ZY  = 10 + 5j;                   % balanced Y load per phase [ohm]
% ---- Solution (L3 sl.20, 41, 46) ----
V  = Vph*exp(-1j*2*pi/3*[0; 1; 2]);
I  = V/ZY;
W1 = real((V(1) - V(3))*conj(I(1)));           % meter 1: V_AC, I_A
W2 = real((V(2) - V(3))*conj(I(2)));           % meter 2: V_BC, I_B
Ptot = real(sum(V.*conj(I)));
Qtot = imag(sum(V.*conj(I)));
Qfrom = sqrt(3)*(W1 - W2);                     % balanced load only
ZD = 3*ZY;                                     % balanced Y -> Delta
fprintf('W1 = %.2f W, W2 = %.2f W, W1+W2 = %.2f W (P = %.2f), Q = %.2f var, Z_Delta = %.1f %+.1fj ohm\n', W1, W2, W1 + W2, Ptot, Qfrom, real(ZD), imag(ZD));
% ---- PowerTools check ----
tw = twoWattmeter(V, I);
[ZabT, ZbcT, ZcaT] = y2d(ZY, ZY, ZY);
fprintf('check W1: %.4f | %.4f W\n', W1, tw.W1);
fprintf('check P: %.4f | %.4f W\n', Ptot, tw.P);
fprintf('check Q: %.4f | %.4f var\n', Qtot, tw.Qbal);
fprintf('check |Z_Delta|: %.4f | %.4f ohm\n', abs(ZD), abs(ZabT));

%% [T7 Transmission efficiency] 7A  DC / single-phase line: loss and efficiency at different load voltages
% Question: a load of power P is supplied over a line of total (loop) resistance R. Find the
% current, loss and efficiency at each load voltage.
clear;
% ---- Givens ----
P      = 100e3;               % load power [W]
R      = 0.0616;              % loop resistance [ohm]
Vlist  = [120 2400 24000];    % load voltages to compare [V]
% ---- Solution (L1 sl.44-46) ----
for k = 1:numel(Vlist)
  I     = P/Vlist(k);                          % I_load = P/V
  Ploss = I^2*R;                               % P_loss = I^2 R
  eta   = P/(P + Ploss);                       % eta = P_load/(P_load + P_loss)
  fprintf('V = %6g V: I = %8.2f A, loss = %10.3f W, eta = %.5f\n', Vlist(k), I, Ploss, eta);
  % ---- PowerTools check ----
  q = lineLoss(P, Vlist(k), R);
  fprintf('check eta at %g V: %.6f | %.6f\n', Vlist(k), eta, q.eta);
end

%% [T7 Transmission efficiency] 7B  Three-phase line: same power at two line voltages, loss ratio, effect of power factor
% Question: P (three-phase) is delivered at power factor pf over a line of R per phase. Compare
% the loss and efficiency at two line voltages, then at a corrected power factor.
clear;
% ---- Givens ----
P    = 100e6;       % three-phase load power [W]
pf   = 0.90;        % load power factor
R    = 12;          % line resistance per phase [ohm]
VL1  = 138e3;       % line voltage, case 1 [V]
VL2  = 345e3;       % line voltage, case 2 [V]
pf3  = 0.98;        % corrected power factor at VL1
% ---- Solution (L3 sl.47, L2 sl.33) ----
I1  = P/(sqrt(3)*VL1*pf);
Pl1 = 3*I1^2*R;
I2  = P/(sqrt(3)*VL2*pf);
Pl2 = 3*I2^2*R;
I3  = P/(sqrt(3)*VL1*pf3);
Pl3 = 3*I3^2*R;
fprintf('loss: %.3f MW at %g kV, %.3f MW at %g kV (ratio %.3f = (VL2/VL1)^2 = %.3f); pf %.2f: %.3f MW\n', ...
        Pl1/1e6, VL1/1e3, Pl2/1e6, VL2/1e3, Pl1/Pl2, (VL2/VL1)^2, pf3, Pl3/1e6);
% ---- PowerTools check ----
conn = '3ph';
q1 = lineLoss(P, VL1, R, pf, conn);
q2 = lineLoss(P, VL2, R, pf, conn);
q3 = lineLoss(P, VL1, R, pf3, conn);
fprintf('check loss at VL1: %.5f | %.5f MW\n', Pl1/1e6, q1.Ploss/1e6);
fprintf('check loss at VL2: %.5f | %.5f MW\n', Pl2/1e6, q2.Ploss/1e6);
fprintf('check loss at pf3: %.5f | %.5f MW\n', Pl3/1e6, q3.Ploss/1e6);

%% [T7 Transmission efficiency] 7C  Minimum efficiency -> maximum line resistance -> maximum copper cable length
% Question: a load P at voltage V must be supplied with efficiency at least etaMin. Find the
% largest allowed line resistance and the longest two-wire copper cable of diameter d.
clear;
% ---- Givens ----
P      = 100e3;     % load power [W]
V      = 120;       % load voltage [V]
etaMin = 0.7;       % minimum efficiency
rho    = 1.68e-8;   % copper resistivity [ohm m] (L1 sl.46)
d      = 0.025;     % conductor diameter [m]
% ---- Solution (L1 sl.45-46) ----
Pmaxloss = P/etaMin - P;                       % eta = P/(P + Ploss)
I        = P/V;
Rmax     = Pmaxloss/I^2;                       % Ploss = I^2 R
Area     = pi*(d/2)^2;
lmax     = Rmax*Area/(2*rho);                  % R = rho (2 l)/A for out-and-back conductors
fprintf('Ploss max = %.2f kW, Rmax = %.5f ohm, max length = %.3f km\n', Pmaxloss/1e3, Rmax, lmax/1e3);
% ---- PowerTools check ----
q = lineLoss(P, V, Rmax);
fprintf('check eta at Rmax: %.6f | %.6f\n', etaMin, q.eta);

%% [T8 Thermodynamic efficiency] 8A  Carnot limit (kelvin and Celsius inputs)
% Question: find the maximum (Carnot) efficiency between a hot and a cold reservoir.
clear;
% ---- Givens ----
TH_K = 2300;        % hot reservoir [K]
TC_K = 293;         % cold reservoir [K]
TH_C = 540;         % second case: hot side [C]
TC_C = 30;          % second case: cold side [C]
% ---- Solution (L1 sl.12, 19) ----
etaK = 1 - TC_K/TH_K;                          % eta = 1 - TC/TH, temperatures in kelvin
etaC = 1 - (TC_C + 273.15)/(TH_C + 273.15);    % convert Celsius to kelvin first
fprintf('Carnot: %.4f %% (K inputs), %.4f %% (C inputs)\n', 100*etaK, 100*etaC);
% ---- PowerTools check ----
unitC = 'C';
fprintf('check Carnot K: %.6f | %.6f\n', etaK, carnot(TH_K, TC_K));
fprintf('check Carnot C: %.6f | %.6f\n', etaC, carnot(TH_C, TC_C, unitC));

%% [T8 Thermodynamic efficiency] 8B  Otto engine: efficiency, work per cycle, power, torque
% Question: a 4-stroke engine with compression ratio r absorbs QH per cycle at n rpm. Find the
% efficiency, the work per cycle, the power and the torque.
clear;
% ---- Givens ----
r     = 9;          % compression ratio
gam   = 1.4;        % heat capacity ratio
QH    = 2500;       % heat in per thermodynamic cycle [J]
n     = 3000;       % speed [rpm]
kappa = 2;          % revolutions per thermodynamic cycle (4-stroke)
% ---- Solution (L1 sl.15-16, 30) ----
eta   = 1 - 1/r^(gam - 1);                     % Otto efficiency
W     = eta*QH;                                % work per cycle [J]
dt    = kappa*60/n;                            % time per cycle [s]
P     = W/dt;                                  % power [W]
tau   = P/(n*pi/30);                           % torque [N m]
fprintf('eta = %.4f, W = %.2f J, P = %.3f kW, torque = %.2f N m\n', eta, W, P/1e3, tau);
% ---- PowerTools check ----
fprintf('check Otto eta: %.6f | %.6f\n', eta, otto(r, gam));

%% [T8 Thermodynamic efficiency] 8C  Rankine steam plant: cycle and plant efficiency, fuel heat, heat rate
% Question: from the four state enthalpies find the Rankine efficiency; with boiler and generator
% efficiencies find the plant efficiency, the fuel heat input and fuel use for output P.
clear;
% ---- Givens ----
h1      = 3400;     % turbine inlet [kJ/kg]
h2      = 2200;     % turbine exhaust [kJ/kg]
h3      = 190;      % condenser outlet [kJ/kg]
h4      = 200;      % pump outlet [kJ/kg]
etaB    = 0.90;     % boiler efficiency
etaG    = 0.98;     % generator efficiency
Pelec   = 500e6;    % electrical output [W]
HV      = 24e6;     % fuel heating value [J/kg]
% ---- Solution (L1 sl.26, 28, 30) ----
WT    = h1 - h2;                               % turbine work
WP    = h4 - h3;                               % pump work
Qin   = h1 - h4;                               % heat added
etaR  = (WT - WP)/Qin;                         % Rankine efficiency
etaPl = etaB*etaR*etaG;                        % overall plant efficiency
Pfuel = Pelec/etaPl;                           % fuel heat input [W]
mdot  = Pfuel/HV;                              % fuel mass flow [kg/s]
fprintf('eta_Rankine = %.4f %%, eta_plant = %.4f %%, fuel heat = %.2f MW, fuel = %.2f kg/s\n', 100*etaR, 100*etaPl, Pfuel/1e6, mdot);
% ---- PowerTools check ----
rk = rankine(h1, h2, h3, h4);
fu = fuelRate(Pelec, etaB*rk.eta*etaG, HV);
fprintf('check Rankine eta: %.6f | %.6f\n', etaR, rk.eta);
fprintf('check fuel kg/s: %.5f | %.5f\n', mdot, fu.mdot);

%% [T8 Thermodynamic efficiency] 8D  Brayton (gas turbine) efficiency from the pressure ratio
% Question: find the ideal Brayton efficiency for pressure ratio rp.
clear;
% ---- Givens ----
rp  = 15;           % pressure ratio
gam = 1.4;          % heat capacity ratio
% ---- Solution (L1 sl.29) ----
eta = 1 - 1/rp^((gam - 1)/gam);
fprintf('Brayton eta = %.4f %%\n', 100*eta);
% ---- PowerTools check ----
fprintf('check Brayton eta: %.6f | %.6f\n', eta, brayton(rp, gam));

%% [T9 Single-line diagrams] 9A  Y-bus from the drawn branches (line charging and a shunt capacitor)
% Question: from the single-line diagram's branch list (series impedance and total charging of
% each line) and a capacitor bank at one bus, build the bus admittance matrix.
clear;
% ---- Givens (per unit) ----
%      from to  Zseries       total charging Y
br = [1 2 0.02+0.06j 0;
      1 3 0.08+0.24j 0;
      2 3 0.06+0.18j 0.06j;
      3 4 0.04+0.12j 0];
capBus = 4;         % bus with the capacitor bank
Ycap   = 0.2j;      % capacitor admittance [pu]
N      = 4;         % number of buses
% ---- Solution (L9 sl.32, 35, 37) ----
Y = zeros(N);
for m = 1:size(br, 1)
  i   = br(m,1);                               % from bus
  k   = br(m,2);                               % to bus
  y   = 1/br(m,3);                             % series admittance
  ysh = br(m,4)/2;                             % half the charging at each end
  Y(i,i) = Y(i,i) + y + ysh;
  Y(k,k) = Y(k,k) + y + ysh;
  Y(i,k) = Y(i,k) - y;
  Y(k,i) = Y(k,i) - y;
end
Y(capBus,capBus) = Y(capBus,capBus) + Ycap;    % shunt: diagonal only
fprintf('Y(3,3) = %.4f %+.4fj, Y(1,2) = %.4f %+.4fj\n', real(Y(3,3)), imag(Y(3,3)), real(Y(1,2)), imag(Y(1,2)));
% ---- PowerTools check ----
YT = ybus([br; capBus 0 1/Ycap 0], N);         % a shunt is a branch to bus 0 (ground)
fprintf('check Y33 real: %.6f | %.6f\n', real(Y(3,3)), real(YT(3,3)));
fprintf('check Y33 imag: %.6f | %.6f\n', imag(Y(3,3)), imag(YT(3,3)));
fprintf('check Y44 imag: %.6f | %.6f\n', imag(Y(4,4)), imag(YT(4,4)));

%% [T9 Single-line diagrams] 9B  Bus types, scheduled net power, power-flow solution (Gauss-Seidel by hand, Newton-Raphson check)
% Question: bus 1 is the slack, bus 2 a generator (PV) bus, bus 3 a load (PQ) bus. Scheduled
% net power = generation - load. Solve the bus voltages and the slack power.
clear;
% ---- Givens (per unit) ----
br    = [1 2 0.02+0.06j; 1 3 0.08+0.24j; 2 3 0.06+0.18j];   % from to Zseries
types = [1 2 3];                 % 1 slack, 2 PV, 3 PQ   (L9 sl.8, 31)
Vspec = [1.05 1.02 1.0];         % slack |V| (0 deg), PV |V|, PQ flat-start guess
Pgen  = [0 0.5 0];               % scheduled generation P
Pload = [0 0 0.9];               % load P
Qload = [0 0 0.3];               % load Q
tol   = 1e-10;                   % mismatch tolerance
% ---- Solution: net injections and a Gauss-Seidel solve written out (L9 sl.29-31, 37-38, 43) ----
Psch = Pgen - Pload;             % net scheduled P (loads negative)
Qsch = -Qload;                   % net scheduled Q (PV and slack Q are unknowns)
Y = zeros(3);
for m = 1:size(br,1)
  i = br(m,1);                                 % from bus
  k = br(m,2);                                 % to bus
  y = 1/br(m,3);                               % series admittance
  Y(i,i) = Y(i,i) + y;
  Y(k,k) = Y(k,k) + y;
  Y(i,k) = Y(i,k) - y;
  Y(k,i) = Y(k,i) - y;
end
V = Vspec(:);
for it = 1:2000
  Vold = V;
  for k = 2:3
    if types(k) == 2
      Qk = -imag(conj(V(k))*(Y(k,:)*V));
    else
      Qk = Qsch(k);
    end
    Vk = ((Psch(k) - 1j*Qk)/conj(V(k)) - (Y(k,:)*V - Y(k,k)*V(k)))/Y(k,k);
    if types(k) == 2, Vk = Vspec(k)*Vk/abs(Vk); end
    V(k) = Vk;
  end
  if max(abs(V - Vold)) < tol, break; end
end
Sslack = V(1)*conj(Y(1,:)*V);
fprintf('|V3| = %.5f @ %.4f deg, angle V2 = %.4f deg, slack P = %.5f, Q = %.5f pu\n', abs(V(3)), angle(V(3))*180/pi, angle(V(2))*180/pi, real(Sslack), imag(Sslack));
% ---- PowerTools check ----
YT = ybus(br);
pf = powerFlowNR(YT, types, Vspec, Psch, Qsch);
fprintf('check |V3|: %.6f | %.6f pu\n', abs(V(3)), abs(pf.V(3)));
fprintf('check angle V3: %.5f | %.5f deg\n', angle(V(3))*180/pi, angle(pf.V(3))*180/pi);
fprintf('check slack P: %.6f | %.6f pu\n', real(Sslack), real(pf.S(1)));

%% [T9 Single-line diagrams] 9C  Exact long-line pi into the Y-bus (lines given by R, L, C and length)
% Question: lines of the diagram are given per metre with lengths; a load impedance sits at one
% bus. Turn each line into its exact pi (series B, shunt (A-1)/B each end) and build Y.
clear;
% ---- Givens ----
f      = 60;                    % [Hz]
R      = 0.3e-3;                % [ohm/m]
L      = 1e-6;                  % [H/m]
C      = 20e-12;                % [F/m]
from   = [1 2 2];               % branch list
to     = [2 3 4];
len    = [100e3 50e3 10e3];     % [m]
loadBus = 4;                    % bus with a shunt load
Zload  = 800 + 400j;            % [ohm]
N      = 4;
% ---- Solution (L9 sl.32, 35; L8 sl.10, 18) ----
w   = 2*pi*f;
z   = R + 1j*w*L;
y   = 1j*w*C;
Z0  = sqrt(z/y);
gam = sqrt(z*y);
Y = zeros(N);
for m = 1:numel(from)
  A   = cosh(gam*len(m));                      % line ABCD (L8 sl.10)
  B   = Z0*sinh(gam*len(m));
  ys  = 1/B;                                   % series admittance of the exact pi
  ysh = (A - 1)/B;                             % shunt admittance at each end
  i   = from(m);
  k   = to(m);
  Y(i,i) = Y(i,i) + ys + ysh;
  Y(k,k) = Y(k,k) + ys + ysh;
  Y(i,k) = Y(i,k) - ys;
  Y(k,i) = Y(k,i) - ys;
end
Y(loadBus,loadBus) = Y(loadBus,loadBus) + 1/Zload;
fprintf('|Y22| = %.6f S at %.3f deg\n', abs(Y(2,2)), angle(Y(2,2))*180/pi);
% ---- PowerTools check: [from to Zseries Ycharging_total] with Zseries = B, Ych = 2(A-1)/B ----
brT = zeros(numel(from) + 1, 4);
for m = 1:numel(from)
  M = abcdLine(R, L, C, 0, len(m), f);
  brT(m,:) = [from(m), to(m), M(1,2), 2*(M(1,1) - 1)/M(1,2)];
end
brT(end,:) = [loadBus, 0, Zload, 0];
YT = ybus(brT, N);
fprintf('check |Y22|: %.7f | %.7f S\n', abs(Y(2,2)), abs(YT(2,2)));
fprintf('check |Y44|: %.7f | %.7f S\n', abs(Y(4,4)), abs(YT(4,4)));

%% [T10 Slot filling] 10A  Winding layout numbers: slots per group, coils per pole, slot/pole/coil pitch, phase spacing, table
% Question: for S slots, P poles, m phases and a given number of layers, find the numbers needed
% to fill the slots and print the slot table.
clear;
% ---- Givens ----
S      = 48;        % slots
P      = 4;         % poles
m      = 3;         % phases
layers = 2;         % winding layers
% ---- Solution (L6 sl.12, 39, 41-45) ----
spg   = layers*S/(m*P);                        % slots per phase group
k     = spg/2;                                 % coils per pole
gam   = 360/S;                                 % slot pitch [mech deg]
alpha = 360/P;                                 % pole pitch [mech deg]
rho   = alpha - k*gam;                         % coil pitch [mech deg]
polePitchSlots  = alpha/gam;
coilPitchSlots  = rho/gam;
phaseSpaceSlots = 360/((P/2)*m)/gam;           % next phase starts this many slots later
fprintf('slots/group = %g, k = %g, gamma = %g deg, pole pitch = %g slots, coil pitch = %g slots, phase spacing = %g slots\n', ...
        spg, k, gam, polePitchSlots, coilPitchSlots, phaseSpaceSlots);
% ---- PowerTools check ----
t = slotTable(S, P, m, layers);
fprintf('check slots per group: %g | %g\n', spg, t.spg);
fprintf('check coil pitch slots: %g | %g\n', coilPitchSlots, t.coilPitch);
fprintf('check phase spacing: %g | %g\n', phaseSpaceSlots, t.phaseSpacing);
slotTable(S, P, m, layers);                    % prints the table

%% [T10 Slot filling] 10B  Winding factors: pitch factor kp, distribution factor kd, kw (fundamental)
% Question: find the pitch, distribution and winding factors for a winding with coil pitch
% cpSlots in a machine with S slots and P poles.
clear;
% ---- Givens ----
S       = 48;       % slots
P       = 4;        % poles
m       = 3;        % phases
cpSlots = 10;       % coil pitch [slots]
% ---- Solution (L6 sl.21, 24-25) ----
q      = S/(P*m);                              % slots per pole per phase
gamE   = (P/2)*360/S;                          % slot pitch [elec deg]
rhoE   = cpSlots*gamE;                         % coil pitch [elec deg]
kp     = sin(rhoE/2*pi/180);
kd     = sin(q*gamE/2*pi/180)/(q*sin(gamE/2*pi/180));
kw     = kp*kd;
fprintf('q = %g, gamma_e = %g deg, rho_e = %g deg, kp = %.5f, kd = %.5f, kw = %.5f\n', q, gamE, rhoE, kp, kd, kw);
% ---- PowerTools check ----
wf = windingFactor(S, P, m, cpSlots);
fprintf('check kp: %.6f | %.6f\n', kp, wf.kp);
fprintf('check kd: %.6f | %.6f\n', kd, wf.kd);
fprintf('check kw: %.6f | %.6f\n', kw, wf.kw);

%% [T10 Slot filling] 10C  Harmonic winding factors: which coil pitch suppresses the 5th harmonic
% Question: compute kw for harmonic h at several coil pitches and pick the pitch that best
% suppresses that harmonic while keeping the fundamental high.
clear;
% ---- Givens ----
S        = 48;              % slots
P        = 4;               % poles
m        = 3;               % phases
h        = 5;               % harmonic to suppress
cpList   = [12 11 10 9];    % coil pitches to compare [slots]
% ---- Solution (L6 sl.21-25: k_p,u = sin(u rho/2), k_d,u = sin(u q gamma/2)/(q sin(u gamma/2))) ----
q    = S/(P*m);
gamE = (P/2)*360/S;
for c = cpList
  rhoE = c*gamE;
  kw1  = sin(rhoE/2*pi/180)*sin(q*gamE/2*pi/180)/(q*sin(gamE/2*pi/180));
  kwh  = sin(h*rhoE/2*pi/180)*sin(h*q*gamE/2*pi/180)/(q*sin(h*gamE/2*pi/180));
  fprintf('pitch %2d slots: kw1 = %.4f, kw%d = %+.4f\n', c, kw1, h, kwh);
  % ---- PowerTools check ----
  wh = windingFactor(S, P, m, c, h);
  fprintf('check kw%d at pitch %d: %.6f | %.6f\n', h, c, kwh, wh.kw);
end

%% [T11 Field superposition] 11A  MMF amplitude: one phase Fm, three phases 3/2 Fm, two phases Fm; synchronous speed
% Question: find the single-phase MMF amplitude, the amplitude of the rotating wave for three
% and two phases, and the speed of the wave.
clear;
% ---- Givens ----
k  = 0.92;          % winding factor
N  = 60;            % turns per phase
I0 = 20;            % current amplitude [A]
p  = 6;             % poles
f  = 50;            % [Hz]
% ---- Solution (L6 sl.47-49, 52) ----
Fm   = (4/pi)*(k*N/2)*I0;                      % one phase
F3   = 3/2*Fm;                                 % three phases
F2   = Fm;                                     % two phases (90 deg in space and time)
nsyn = 120*f/p;                                % [rpm]
Om   = 4*pi*f/p;                               % [rad/s]
fprintf('Fm = %.3f, F3 = %.3f, F2 = %.3f A-turns, nsyn = %g rpm (%.4f rad/s)\n', Fm, F3, F2, nsyn, Om);
% ---- PowerTools check ----
wtCheck = 0;                                   % any instant
m3 = mmfField(Fm, 3, p, wtCheck);
m2 = mmfField(Fm, 2, p, wtCheck);
[nsT, wmT] = syncSpeed(f, p);
fprintf('check 3-phase peak: %.4f | %.4f A-turns\n', F3, m3.Fpeak);
fprintf('check 2-phase peak: %.4f | %.4f A-turns\n', F2, m2.Fpeak);
fprintf('check Omega: %.5f | %.5f rad/s\n', Om, wmT);

%% [T11 Field superposition] 11B  Net MMF at a point and instant, and where the peak is at that instant
% Question: find the total MMF at mechanical angle theta at time t, both from the rotating-wave
% formula and by adding the three phases, and find where the peak is.
clear;
% ---- Givens ----
k        = 0.92;    % winding factor
N        = 60;      % turns per phase
I0       = 20;      % [A]
p        = 6;       % poles
f        = 50;      % [Hz]
tCheck   = 3e-3;    % instant [s]
thDeg    = 20;      % mechanical angle [deg]
% ---- Solution (L6 sl.48-49) ----
w    = 2*pi*f;
Fm   = (4/pi)*(k*N/2)*I0;
th   = thDeg*pi/180;
Fnet = 3/2*Fm*cos(w*tCheck - p/2*th);          % rotating wave
Fsum = Fm*(cos(w*tCheck)*cos(p/2*th) + cos(w*tCheck - 2*pi/3)*cos(p/2*th - 2*pi/3) + cos(w*tCheck - 4*pi/3)*cos(p/2*th - 4*pi/3));
thPeak = 2*w*tCheck/p;                         % peak where w t - (p/2) theta = 0 [rad]
fprintf('F(%g deg, %g ms) = %.3f (formula) = %.3f (sum) A-turns, peak at %.3f deg\n', thDeg, tCheck*1e3, Fnet, Fsum, thPeak*180/pi);
% ---- PowerTools check ----
wtDeg = w*tCheck*180/pi;                       % electrical time angle [deg]
mm = mmfField(Fm, 3, p, wtDeg, thDeg);
mp = mmfField(Fm, 3, p, wtDeg, linspace(0, 360/(p/2), 20001));   % one pole pair
fprintf('check F at theta: %.4f | %.4f A-turns\n', Fnet, mm.F);
fprintf('check peak position: %.3f | %.3f deg\n', thPeak*180/pi, mp.thetaPeak_deg);

%% [T11 Field superposition] 11C  Direction of rotation: swap phases B and C, and a two-phase machine
% Question: show where the MMF peak is at two instants for the normal sequence and with B and C
% swapped; repeat for a two-phase machine.
clear;
% ---- Givens ----
Fm     = 100;                % single-phase amplitude [A-turns]
p      = 4;                  % poles
wtList = [0 30];             % electrical time angles to compare [deg]
nGrid  = 36001;              % points over one pole pair
% ---- Solution (L6 sl.36-39, 50-51) ----
th = linspace(0, 360/(p/2), nGrid)*pi/180;     % one pole pair [rad, mechanical]
for wt = wtList*pi/180
  Fabc = Fm*(cos(wt)*cos(p/2*th) + cos(wt - 2*pi/3)*cos(p/2*th - 2*pi/3) + cos(wt - 4*pi/3)*cos(p/2*th - 4*pi/3));
  Facb = Fm*(cos(wt)*cos(p/2*th) + cos(wt - 4*pi/3)*cos(p/2*th - 2*pi/3) + cos(wt - 2*pi/3)*cos(p/2*th - 4*pi/3));
  F2ph = Fm*(cos(wt)*cos(p/2*th) + cos(wt - pi/2)*cos(p/2*th - pi/2));
  [~, iA] = max(Fabc);                         % peak index, normal sequence
  [~, iS] = max(Facb);                         % peak index, B and C swapped
  [~, i2] = max(F2ph);                         % peak index, two-phase
  fprintf('wt = %4.0f deg: peak ABC at %7.3f deg, swapped at %7.3f deg, 2-phase at %7.3f deg (mech)\n', wt*180/pi, th(iA)*180/pi, th(iS)*180/pi, th(i2)*180/pi);
  % ---- PowerTools check (normal sequence and two-phase) ----
  m3 = mmfField(Fm, 3, p, wt*180/pi, th*180/pi);
  m2 = mmfField(Fm, 2, p, wt*180/pi, th*180/pi);
  fprintf('check ABC peak at wt %g: %.4f | %.4f deg\n', wt*180/pi, th(iA)*180/pi, m3.thetaPeak_deg);
  fprintf('check 2-phase peak at wt %g: %.4f | %.4f deg\n', wt*180/pi, th(i2)*180/pi, m2.thetaPeak_deg);
end

%% [T12 3-phase & phase-shifting transformers] 12A  Connection ratios: turns ratio, secondary line voltage, currents, 30 deg shift
% Question: for a bank with connection conn (e.g. Delta-Y), primary line voltage VLL1 and the
% required secondary line voltage VLL2, find the per-winding turns ratio, then the winding and
% line currents at rated S3.
clear;
% ---- Givens ----
conn = 'DY';        % 'YY', 'YD', 'DY' or 'DD' (primary first)
VLL1 = 13200;       % primary line voltage [V]
VLL2 = 240;         % required secondary line voltage [V]
S3   = 500e3;       % three-phase rating [VA]
% ---- Solution (L5 sl.18, 21-24, 37) ----
if conn(1) == 'Y'   % Y winding sees the phase voltage
  Vw1 = VLL1/sqrt(3);
else
  Vw1 = VLL1;
end
if conn(2) == 'Y'   % Delta winding sees the line voltage
  Vw2 = VLL2/sqrt(3);
else
  Vw2 = VLL2;
end
a   = Vw1/Vw2;                                 % per-winding turns ratio N1/N2
IL1 = S3/(sqrt(3)*VLL1);
IL2 = S3/(sqrt(3)*VLL2);
if conn(2) == 'Y'
  Iw2 = IL2;
else
  Iw2 = IL2/sqrt(3);
end
shift = 30*(conn(1) ~= conn(2));               % Y-Delta or Delta-Y: 30 deg (L5 sl.22-23)
fprintf('a = %.4f, IL1 = %.3f A, IL2 = %.2f A, Iw2 = %.2f A, shift = %d deg\n', a, IL1, IL2, Iw2, shift);
% ---- PowerTools check ----
t3 = xfmr3ph(conn, VLL1, a, S3);
fprintf('check VLL2: %.4f | %.4f V\n', VLL2, t3.VLL2);
fprintf('check IL2: %.4f | %.4f A\n', IL2, t3.IL2);
fprintf('check Iw2: %.4f | %.4f A\n', Iw2, t3.Iw2);

%% [T12 3-phase & phase-shifting transformers] 12B  Y-Delta bank feeding a Y load: per-phase model, current, output, efficiency
% Question: each transformer has Req, Xeq, Rc (referred to the primary). The Y-Delta bank feeds a
% balanced Y load Z. Find the secondary line voltage, the winding current, Pout and efficiency.
clear;
% ---- Givens ----
VLL1 = 4160;        % primary line voltage [V] (Y)
a    = 10;          % N1/N2 of each transformer
Req  = 3.0;         % [ohm] referred to primary
Xeq  = 8.0;         % [ohm] referred to primary
Rc   = 20e3;        % core-loss resistance [ohm]
Z    = 0.4 + 0.2j;  % Y load per phase [ohm]
% ---- Solution (L5 sl.31, 33-35, 37; L4 sl.59) ----
VLL2 = VLL1/(a*sqrt(3));                       % Y-Delta line ratio a sqrt(3)
V1   = VLL1/sqrt(3);                           % Y primary winding voltage
ZLp  = a^2*3*Z;                                % Delta winding sees 3Z, referred to primary
I    = V1/abs(Req + 1j*Xeq + ZLp);             % winding (series-branch) current
Pout = 3*I^2*real(ZLp);
Pcu  = 3*I^2*Req;
Pc   = 3*V1^2/Rc;
eta  = Pout/(Pout + Pcu + Pc);
fprintf('VLL2 = %.2f V, I = %.4f A, Pout = %.3f kW, eta = %.5f\n', VLL2, I, Pout/1e3, eta);
% ---- PowerTools check: one transformer, approximate model, load 3Z on its secondary ----
p  = struct('a', a, 'Req', Req, 'Xeq', Xeq, 'Rc', Rc);
x  = xfmrSolve(p, V1, 3*Z);
t3 = xfmr3ph('YD', VLL1, a);
fprintf('check VLL2: %.4f | %.4f V\n', VLL2, t3.VLL2);
fprintf('check winding I: %.5f | %.5f A\n', I, abs(x.I2p));
fprintf('check eta: %.6f | %.6f\n', eta, x.eta);

%% [T12 3-phase & phase-shifting transformers] 12C  Phase shifter (tapped Delta ring): tap fraction, output ratio, Delta-Delta ratio
% Question: network 2 lags network 1 by dphi and has magnitude V2. Find the tap fraction of the
% phase shifter, the voltage ratio out of the shifter, and the Delta-Delta ratio that follows.
clear;
% ---- Givens ----
V1      = 120;      % network 1 phase voltage [V], 0 deg
V2mag   = 115;      % network 2 phase voltage magnitude [V]
dphiDeg = 20;       % required lag [deg]
% ---- Solution (L5 sl.47-48, eq. 3-4) ----
dphi = dphiDeg*pi/180;
tau  = (sqrt(3) + tan(dphi))/(3*tan(dphi) + sqrt(3));
kV   = sqrt(3)/(cos(dphi)*(3*tan(dphi) + sqrt(3)));   % |V'|/|V|
Vsh  = kV*V1;
aDD  = Vsh/V2mag;
Vtap = V1 + (1 - tau)*(V1*exp(-1j*2*pi/3) - V1);       % tap point on the ring (check)
fprintf('tau = %.5f, |V''|/|V| = %.5f, |V''| = %.3f V, a(DD) = %.5f, tap angle = %.3f deg\n', tau, kV, Vsh, aDD, angle(Vtap)*180/pi);
% ---- PowerTools check ----
ps = phaseShifter(dphiDeg);
fprintf('check tau: %.6f | %.6f\n', tau, ps.tau);
fprintf('check ratio: %.6f | %.6f\n', kV, ps.k);

%% [T12 3-phase & phase-shifting transformers] 12D  Zig-zag connection: beta, magnitude ratio, turns ratio for a target voltage
% Question: produce an output that lags by dphi with magnitude V2 from a primary phase voltage Vp
% using a zig-zag secondary. Find beta, the magnitude gain and the turns ratio.
clear;
% ---- Givens ----
Vp      = 120;      % primary phase voltage [V]
V2mag   = 240;      % target output magnitude [V]
dphiDeg = 30;       % required lag [deg]
% ---- Solution (L5 sl.49, 51-53) ----
dphi = dphiDeg*pi/180;
beta = 2*tan(dphi)/(sqrt(3) - tan(dphi));
gain = sqrt(beta^2 + beta + 1);                % |V'a|/|Vs,a|
a    = gain*Vp/V2mag;                          % turns ratio
Vsa  = Vp/a;
Vout = Vsa - beta*Vsa*exp(1j*2*pi/3);          % V'a = Vs,a - beta Vs,c
fprintf('beta = %.5f, gain = %.5f, a = %.5f, check |V''a| = %.3f V at %.3f deg\n', beta, gain, a, abs(Vout), angle(Vout)*180/pi);
% ---- PowerTools check ----
zz = zigzag(dphiDeg);
fprintf('check beta: %.6f | %.6f\n', beta, zz.beta);
fprintf('check gain: %.6f | %.6f\n', gain, zz.ratio);

%% [T12 3-phase & phase-shifting transformers] 12E  Open-Delta (V-V) bank: capacity and efficiency versus Delta-Delta
% Question: two of three identical transformers remain (V-V). Find the bank capacity, and compare
% its efficiency with the full Delta-Delta bank on the same balanced Y load.
clear;
% ---- Givens ----
Seach = 50e3;       % rating of one transformer [VA]
VLL   = 480;        % primary line voltage [V]
a     = 2;          % N1/N2
Req   = 1.0;        % [ohm] referred to primary
Xeq   = 0.377;      % [ohm] referred to primary
Rc    = 800;        % [ohm]
Z     = 20 + 8j;    % balanced Y load per phase [ohm]
% ---- Solution (L5 sl.28-30) ----
Svv   = sqrt(3)*Seach;                         % V-V capacity
ratio = Svv/(3*Seach);                         % = 0.577 of Delta-Delta
ZLp   = a^2*3*Z;                               % D-D: each winding sees 3Z, referred
etaDD = real(ZLp)/(real(ZLp) + Req + abs(Req + 1j*Xeq + ZLp)^2/Rc);   % per-phase model
fprintf('V-V capacity = %.2f kVA (%.4f of D-D), eta D-D (per-phase model) = %.5f\n', Svv/1e3, ratio, etaDD);
% ---- PowerTools check ----
vv = vvRating(Seach);
p  = struct('a', a, 'Req', Req, 'Xeq', Xeq, 'Rc', Rc);
bD = bankNodal(VLL, Z, p, 'DD');               % exact 3-phase nodal solve
bV = bankNodal(VLL, Z, p, 'VV');
fprintf('check V-V capacity: %.4f | %.4f kVA\n', Svv/1e3, vv.Svv/1e3);
fprintf('check eta D-D: %.6f | %.6f\n', etaDD, bD.eta);
fprintf('V-V (nodal): eta = %.5f, line-voltage unbalance = %.3f %%\n', bV.eta, 100*bV.unbalance);

%% [T13 Magnetic circuits] 13A  Gapped core: reluctances, flux, B, H in the gap, gap MMF share, inductance
% Question: an N-turn winding carrying I sits on a core of length lc with an air gap lg. Find
% the reluctances, flux, flux density, gap field, the share of MMF across the gap, and L.
clear;
% ---- Givens ----
N   = 200;          % turns
I   = 2.0;          % [A]
mur = 4000;         % relative permeability
lc  = 0.30;         % core path [m]
A   = 4e-4;         % cross-section [m^2]
lg  = 1e-3;         % air gap [m] (fringing neglected)
% ---- Solution (L4 sl.9, 16-18, 23, 31) ----
mu0  = 4*pi*1e-7;
Rc   = lc/(mur*mu0*A);                         % R = l/(mu A)
Rg   = lg/(mu0*A);
Rt   = Rc + Rg;                                % series add (L4 sl.24)
phi  = N*I/Rt;                                 % MMF = R phi
B    = phi/A;
Hg   = B/mu0;
gapShare = Rg/Rt;
L    = N^2/Rt;                                 % L = N^2/R
fprintf('Rc = %.4e, Rg = %.4e, phi = %.4e Wb, B = %.4f T, Hg = %.4e A/m, gap %.2f %%, L = %.3f mH\n', Rc, Rg, phi, B, Hg, 100*gapShare, L*1e3);
% ---- PowerTools check ----
RcT = reluctance(lc, A, mur);
RgT = reluctance(lg, A);
mc  = magCircuit(N, I, [RcT RgT], [A A]);
fprintf('check phi: %.6e | %.6e Wb\n', phi, mc.phi);
fprintf('check L: %.5f | %.5f mH\n', L*1e3, mc.L*1e3);
fprintf('check gap MMF: %.3f | %.3f A-turns\n', gapShare*N*I, mc.Fdrop(2));

%% [T13 Magnetic circuits] 13B  Three-leg core with parallel paths: total reluctance, centre flux, flux split
% Question: a winding on the centre leg drives flux through two outer legs in parallel (one has
% an air gap). Find the total reluctance, the centre-leg flux and how it splits.
clear;
% ---- Givens ----
N    = 150;         % turns on the centre leg
I    = 0.5;         % [A]
mur  = 3000;        % relative permeability
A    = 3e-4;        % every leg's cross-section [m^2]
lcen = 0.10;        % centre leg [m]
lL   = 0.25;        % left leg path [m]
lR   = 0.25;        % right leg path [m]
gR   = 0.5e-3;      % gap in the right leg [m]
% ---- Solution (L4 sl.24: parallel reluctances combine like resistors) ----
mu0  = 4*pi*1e-7;
Rcen = lcen/(mur*mu0*A);
RL   = lL/(mur*mu0*A);
RR   = lR/(mur*mu0*A) + gR/(mu0*A);
Rpar = 1/(1/RL + 1/RR);
Rtot = Rcen + Rpar;
phi  = N*I/Rtot;
phiR = phi*RL/(RL + RR);                       % flux divider: share goes inversely with reluctance
fprintf('Rtot = %.4e A-t/Wb, phi = %.4e Wb, gapped leg carries %.2f %%\n', Rtot, phi, 100*phiR/phi);
% ---- PowerTools check ----
RparT = par(reluctance(lL, A, mur), reluctance(lR, A, mur) + reluctance(gR, A));
mc    = magCircuit(N, I, [reluctance(lcen, A, mur) RparT]);
fprintf('check Rtot: %.6e | %.6e A-t/Wb\n', Rtot, mc.Rtot);
fprintf('check phi: %.6e | %.6e Wb\n', phi, mc.phi);

%% [T13 Magnetic circuits] 13C  Two windings on one core: open-circuit flux and current, then a resistive load (N1 I1 - N2 I2 = R phi)
% Question: a core (total reluctance from its parts) carries N1 and N2 windings. With the
% secondary open at voltage V2oc, find the flux and primary current; then with a load RL
% drawing Pload, find the primary current phasor.
clear;
% ---- Givens ----
f     = 60;         % [Hz]
mur   = 20000;      % core relative permeability
A     = 1e-4;       % cross-section [m^2]
lcore = 0.198;      % total iron path [m]
lgap  = 2e-3;       % total non-magnetic barrier [m]
N1    = 500;        % primary turns
N2    = 2000;       % secondary turns
V2oc  = 60;         % open-circuit secondary voltage [V peak]
RL    = 10;         % load [ohm]
Pload = 1000;       % load power [W]
% ---- Solution (L4 sl.16-18, 29-31) ----
w     = 2*pi*f;
mu0   = 4*pi*1e-7;
Rtot  = lcore/(mur*mu0*A) + lgap/(mu0*A);      % series iron + gap
phiOc = V2oc/(w*N2);                           % |V| = w N |phi| (peak)
I1oc  = Rtot*phiOc/N1;                         % N1 I1 = R phi (no secondary current)
V2    = sqrt(Pload*RL);                        % rms, 0 deg
I2    = V2/RL;
phi   = V2/(1j*w*N2);                          % rms flux phasor: V = j w N phi
I1    = (Rtot*phi + N2*I2)/N1;                 % N1 I1 - N2 I2 = R phi
fprintf('open circuit: phi = %.4e Wb pk, I1 = %.4f A pk;  loaded: I1 = %.3f %+.3fj A rms\n', phiOc, I1oc, real(I1), imag(I1));
% ---- PowerTools check: total MMF = N1 I1 - N2 I2 drives phi through Rtot ----
Rt  = reluctance(lcore, A, mur) + reluctance(lgap, A);
mcO = magCircuit(N1, I1oc, Rt);
Fnet = N1*I1 - N2*I2;                          % net MMF phasor
oneTurn = 1;                                   % lump the windings into one MMF source
mcL = magCircuit(oneTurn, Fnet, Rt);
fprintf('check open-circuit phi: %.6e | %.6e Wb\n', phiOc, mcO.phi);
fprintf('check loaded |phi|: %.6e | %.6e Wb\n', abs(phi), abs(mcL.phi));

%% [T13 Magnetic circuits] 13D  Inverse problem: current needed for a target flux density in the gap
% Question: what current gives flux density Btarget in the gap of the core of 13A?
clear;
% ---- Givens ----
N       = 200;      % turns
mur     = 4000;     % relative permeability
lc      = 0.30;     % core path [m]
A       = 4e-4;     % cross-section [m^2]
lg      = 1e-3;     % air gap [m]
Btarget = 0.8;      % required flux density [T]
% ---- Solution (L4 sl.16-18, 23) ----
mu0  = 4*pi*1e-7;
Rt   = lc/(mur*mu0*A) + lg/(mu0*A);
phi  = Btarget*A;                              % same flux in core and gap
I    = Rt*phi/N;                               % N I = R phi
fprintf('phi = %.4e Wb, I = %.4f A\n', phi, I);
% ---- PowerTools check ----
mc = magCircuit(N, I, [reluctance(lc, A, mur) reluctance(lg, A)], [A A]);
fprintf('check B: %.6f | %.6f T\n', Btarget, mc.B(2));
