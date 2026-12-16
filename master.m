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
%       1A   Bolted fault, clearing time given: delta_c, delta_x, delta_y, delta_max, delta_cr, t_cr, Sp [Review: T1 Worked example 1]
%       1B   Time-domain swing curve with ode45: max/min swing for tc, t_cr by bisection, effect of damping D [Review: T1 Worked example 2]
%       1C   Equal-area with different numbers: delta0, delta_max, delta_c, delta_x, delta_y, delta_cr, t_cr, swing frequency [Review: T1 Practice problem 1]
%       1D   Fault power NOT zero (r1, r2): delta0_post, delta_max, delta_cr, t_cr, delta_c and delta_x for tc [Review: T1 Practice problem 2]
%       1E   Clearing ANGLE given: is it stable? areas A1, A2 available, max swing
%       1F   Network to Pmax: generator X'd + line + mid-line fault, then delta_cr
%       1G   Small disturbance: synchronizing coefficient Sp and swing frequency
%   [T2a Steady-state stability]
%       2A   Constant-PF load behind a source reactance: max power per PF, two load voltages, voltage sag, nose sweep [Review: T2 Worked example 2]
%       2B   Shunt compensation at the sending end of a 0.15-wavelength line: Zin, Xp, capacitor, currents [Review: T2 Practice problem 2]
%       2C   Power limit of a line: Pmax = |VS||VR|/|B| and the angle for a given P
%       2D   Series compensation: a series capacitor raises Pmax and lowers delta
%   [T2b Voltage regulation]
%       2E   Lossless 0.1-wavelength line: ABCD, power limit, full-load VS, no-load voltage, regulation, length table [Review: T2 Worked example 1]
%       2F   Lossy 250 km line: Z0, A, B, IL, VS, delta, no-load voltage, regulation, power-limit estimate [Review: T2 Practice problem 1]
%       2G   Fixed source voltage and a load impedance: load voltage and current
%       2H   Regulation versus load power factor (lagging, unity, leading)
%   [T2c Line parameters]
%       2I   R, L, C, G per metre from conductor geometry (HW4 Q2): skin effect, stranding and twist, GMD and GMR [Review: T2 Worked example 3]
%   [T3 2-port]
%       3A   Two-branch network from generator to loads (HW4 Q3): component ABCD, branch Zin, bus voltages, powers, efficiency [Review: T3 Worked example 1]
%       3B   Four-component cascade: transformer, line, series impedance, shunt load: A, C, det, Zin, V1, VL, efficiency [Review: T3 Practice problem]
%       3C   Pi and T networks, Z-parameters <-> ABCD, reciprocity check (AD - BC = 1)
%   [T4 Synchronous generator]
%       4A   Grid-connected generator at leading pf (HW4 Q1a): Xs, I, E, delta, field current, P and Q [Review: T4 Worked example 1]
%       4B   Isolated generator (HW3 P5): speed, current, E, field current, then slip test and salient-pole limit [Review: T4 Worked example 2]
%       4C   Raising the field current at fixed power: I, Xs, E, delta, If, Q, then new delta and current [Review: T4 Practice problem 1]
%       4D   Salient-pole stability limit: speed, xd, xq, r, delta_max, Pmax, round-rotor comparison, pull-out torque [Review: T4 Practice problem 2]
%   [T5 Fault analysis]
%       5A   Sequence transform of an unbalanced set, then the SLG fault of HW4 Q6 [Review: T5 Worked example 1]
%       5B   LL, DLG and three-phase faults on the HW4 Q6 network through Zf [Review: T5 Worked example 2]
%       5C   Double line-to-ground fault with a grounded load neutral: E'', Z+, Z0, I+, I-, I0, phase currents, voltages [Review: T5 Practice problem 1]
%       5D   Three-phase versus line-to-line, bolted and through Zf, and the sqrt(3)/2 ratio [Review: T5 Practice problem 2]
%   [T6 AC power & phasors]
%       6A   Balanced and unbalanced Y-Y with line impedance (HW2 P1, peak phasors): V_O', currents, load voltages, powers [Review: T6 Worked example 1]
%       6B   Nodal analysis with a Y load, then Y -> Delta conversion and Delta currents (HW2 P2) [Review: T6 Worked example 2]
%       6C   Power factor correction (single phase): S1, Q1, Q2, Qc, capacitance, current before and after [Review: T6 Practice problem 1]
%       6D   Unbalanced Y-Y, no neutral, two-wattmeter check (peak phasors) [Review: T6 Practice problem 2]
%       6E   Complex power, power factor and current from V and I (or from P and pf)
%       6F   Two-wattmeter readings and the Y <-> Delta equivalent load
%   [T7 Transmission efficiency]
%       7A   Load power, source power, line loss and efficiency of an unbalanced Y-Y line (HW2 P1b, peak phasors) [Review: T7 Worked example 1]
%       7B   Loss and efficiency of a 2-port network (HW4 Q3c-iv), with and without the generator resistance [Review: T7 Worked example 2]
%       7C   Same power at two line voltages (138 kV vs 345 kV), loss ratio, power-factor correction [Review: T7 Practice problem]
%       7D   DC / single-phase line: loss and efficiency at different load voltages
%       7E   Minimum efficiency -> maximum line resistance -> maximum copper cable length
%   [T8 Thermodynamic efficiency]
%       8A   500 MW steam plant, Rankine cycle A (BTU units): cycle and plant efficiency, fuel, heat rate, steam flow, Carnot [Review: T8 Worked example 1]
%       8B   Power of a 4-stroke Otto engine, plus Carnot checks in kelvin and Celsius [Review: T8 Worked example 2]
%       8C   Rankine cycle C plant (300 MW): cycle and plant efficiency, fuel and waste heat, heat rate, steam flow, Carnot [Review: T8 Practice problem]
%       8D   Rankine steam plant: cycle and plant efficiency, fuel heat, heat rate
%       8E   Brayton (gas turbine) efficiency from the pressure ratio
%   [T9 Single-line diagrams]
%       9A   Draw the SLD of HW4 Q4a as data: buses, what sits on each, bus types, scheduled powers, Y-bus pattern [Review: T9 Worked example 1]
%       9B   From the drawn branches to the Y-bus (HW4 Q4b system): exact long-line pi for each line [Review: T9 Worked example 2]
%       9C   Read a four-bus system, then build its Y-bus (line charging and a capacitor bank) [Review: T9 Practice problem]
%       9D   Bus types, scheduled net power, power-flow solution (Gauss-Seidel by hand, Newton-Raphson check)
%   [T9b Power flow]
%       9E   Newton-Raphson power flow (HW4 Q4b): Jacobian entries, bus voltages, slack power, overall and branch efficiency [Review: T9 Worked example 3]
%       9F   Economic dispatch of four plants with losses (HW4 Q5): lambda, plant powers, penalty factors, efficiency, cost [Review: T9 Worked example 4]
%   [T10 Slot filling]
%       10A  Winding layout for 24 slots, 4 poles, 3 phases, 2 layers: numbers, slot table, winding factors [Review: T10 Worked example 1]
%       10B  48 slots, 4 poles, 3 phases, 2 layers: same method with new givens [Review: T10 Practice problem]
%       10C  Winding factors: pitch factor kp, distribution factor kd, kw (fundamental)
%       10D  Harmonic winding factors: which coil pitch suppresses the 5th harmonic
%   [T11 Field superposition]
%       11A  Air-gap MMF of a 2-phase machine (HW3 P4f): amplitude and peak position over time [Review: T11 Worked example 1]
%       11B  Three phases add up to (3/2) Fm cos(wt - p theta/2): direct sum, peak travel, phase swap [Review: T11 Worked example 2]
%       11C  A 6-pole, 50 Hz machine: Fm, 3-phase amplitude, speed, MMF at a point and instant, peak position [Review: T11 Practice problem]
%       11D  Direction of rotation: swap phases B and C, and a two-phase machine
%   [T12 3-phase & phase-shifting transformers]
%       12A  Delta-Y turns ratio and secondary line voltage phasor (HW2 P7) [Review: T12 Worked example 1]
%       12B  Delta-Delta bank efficiency, then open-Delta (V-V), capacity and efficiency sweep (HW3 P1) [Review: T12 Worked example 2]
%       12C  Matching two networks: phase shifter + Delta-Delta (45 deg), and zig-zag (30 deg) (HW3 P3) [Review: T12 Worked example 3]
%       12D  Y-Delta bank efficiency: secondary voltage, winding current, output power, efficiency [Review: T12 Practice problem 1]
%       12E  Phase shifter or zig-zag for a 20 deg lag at 115 V [Review: T12 Practice problem 2]
%   [T13 Magnetic circuits]
%       13A  Non-contact charging port (HW2 P3): reluctances, open-circuit flux and current, loaded primary current [Review: T13 Worked example 1]
%       13B  Perpendicular recording write head (HW2 P4): funnel reluctance and the write-current window [Review: T13 Worked example 2]
%       13C  Gapped C-core: core and gap reluctance, flux, B, H, gap MMF share, inductance [Review: T13 Practice problem 1]
%       13D  Three-leg core with parallel paths: reluctances, centre flux, flux split, inductance [Review: T13 Practice problem 2]
%       13E  Inverse problem: current needed for a target flux density in the gap
%
% REVIEW PAGE MAP: every worked example / try-it on Final_Exam_Review.html and its example here
%   T1   Worked example 1             -> 1A
%   T1   Worked example 2             -> 1B
%   T1   Practice problem 1           -> 1C
%   T1   Practice problem 2           -> 1D
%   T2   Worked example 2             -> 2A
%   T2   Practice problem 2           -> 2B
%   T2   Worked example 1             -> 2E
%   T2   Practice problem 1           -> 2F
%   T2   Worked example 3             -> 2I
%   T3   Worked example 1             -> 3A
%   T3   Practice problem             -> 3B
%   T4   Worked example 1             -> 4A
%   T4   Worked example 2             -> 4B
%   T4   Practice problem 1           -> 4C
%   T4   Practice problem 2           -> 4D
%   T5   Worked example 1             -> 5A
%   T5   Worked example 2             -> 5B
%   T5   Practice problem 1           -> 5C
%   T5   Practice problem 2           -> 5D
%   T6   Worked example 1             -> 6A
%   T6   Worked example 2             -> 6B
%   T6   Practice problem 1           -> 6C
%   T6   Practice problem 2           -> 6D
%   T7   Worked example 1             -> 7A
%   T7   Worked example 2             -> 7B
%   T7   Practice problem             -> 7C
%   T8   Worked example 1             -> 8A
%   T8   Worked example 2             -> 8B
%   T8   Practice problem             -> 8C
%   T9   Worked example 1             -> 9A
%   T9   Worked example 2             -> 9B
%   T9   Practice problem             -> 9C
%   T9   Worked example 3             -> 9E
%   T9   Worked example 4             -> 9F
%   T10  Worked example 1             -> 10A
%   T10  Practice problem             -> 10B
%   T11  Worked example 1             -> 11A
%   T11  Worked example 2             -> 11B
%   T11  Practice problem             -> 11C
%   T12  Worked example 1             -> 12A
%   T12  Worked example 2             -> 12B
%   T12  Worked example 3             -> 12C
%   T12  Practice problem 1           -> 12D
%   T12  Practice problem 2           -> 12E
%   T13  Worked example 1             -> 13A
%   T13  Worked example 2             -> 13B
%   T13  Practice problem 1           -> 13C
%   T13  Practice problem 2           -> 13D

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

%% [T1 Transient stability] 1A Bolted fault, clearing time given: delta_c, delta_x, delta_y, delta_max, delta_cr, t_cr, Sp [Review: T1 Worked example 1]
% Question: Pm = 1 pu, Pmax = 3 pu (before and after), H = 4 s, bolted fault (Pe = 0) cleared at
% 60 ms. Find the clearing angle, the forward and reverse swings, the critical clearing angle and
% time, and the small-signal swing frequency.
clear;
% Worked example 1: equal-area criterion, fault power = 0 (L11 sl.69-72 numbers)
% ---- Givens ----
f    = 60;          % system frequency [Hz]
H    = 4.0;         % inertia constant [s]
Pm   = 1.0;         % mechanical power [pu]
Pmax = 3.0;         % peak of the power-angle curve, pre-fault = post-fault [pu]
tc   = 60e-3;       % clearing time [s]

% ---- Solution ----
w0 = 2*pi*f;                                   % synchronous electrical speed [rad/s]

d0 = asin(Pm/Pmax);                            % pre-fault angle [rad] (L11 sl.69)
fprintf('delta0    = %.4f deg\n', d0*180/pi);

dmax = pi - d0;                                % unstable limit [rad] (L11 sl.71)
fprintf('delta_max = %.4f deg\n', dmax*180/pi);

dc = (w0/(4*H))*Pm*tc^2 + d0;                  % EAC.5: angle at clearing [rad] (L11 sl.64)
fprintf('delta_c   = %.4f deg\n', dc*180/pi);

% EAC.7: A1 = A2  ->  cos(dc) = cos(dx) + (Pm/Pmax)(dx - d0); solve for the forward swing dx
areaForward = @(dx) cos(dx) + (Pm/Pmax)*(dx - d0) - cos(dc);
dx = fzero(areaForward, [dc, dmax]);           % [rad]
fprintf('delta_x   = %.4f deg\n', dx*180/pi);

% EAC.8: A3 = A4  ->  Pm dy + Pmax cos(dy) = Pm dx + Pmax cos(dx); solve for the reverse swing dy
areaReverse = @(dy) Pm*dy + Pmax*cos(dy) - (Pm*dx + Pmax*cos(dx));
dy = fzero(areaReverse, [-pi/2, d0]);          % reverse swing lies below d0 [rad]
fprintf('delta_y   = %.4f deg\n', dy*180/pi);

dcr = acos(sin(d0)*(pi - 2*d0) - cos(d0));     % EAC.9: critical clearing angle [rad] (L11 sl.71)
tcr = sqrt(4*H*(dcr - d0)/(w0*Pm));            % EAC.10: critical clearing time [s] (L11 sl.72)
fprintf('delta_cr  = %.4f deg = %.4f rad\n', dcr*180/pi, dcr);
fprintf('t_cr      = %.2f ms\n', tcr*1e3);
fprintf('delta_x < delta_max ? %d\n', dx < dmax);

Sp    = Pmax*cos(d0);                          % synchronizing coefficient [pu] (L11 sl.56)
gamma = sqrt(w0*Sp/(2*H));                     % small-signal swing frequency [rad/s]
fSwing = gamma/(2*pi);                         % [Hz]
fprintf('Sp = %.4f pu, gamma = %.3f rad/s = %.3f Hz\n', Sp, gamma, fSwing);
% ---- PowerTools check ----
PmaxFault = 0;
r  = eac(Pm, Pmax, PmaxFault, Pmax, H, f, dc*180/pi);
sc = synchCoef(Pmax, d0*180/pi, H, f);
fprintf('check delta_x: %.4f | %.4f deg\n', dx*180/pi, r.dx_deg);
fprintf('check delta_cr: %.4f | %.4f deg\n', dcr*180/pi, r.dcr_deg);
fprintf('check t_cr: %.4f | %.4f ms\n', tcr*1e3, r.tcr*1e3);
fprintf('check swing frequency: %.5f | %.5f Hz\n', fSwing, sc.fn);

%% [T1 Transient stability] 1B Time-domain swing curve with ode45: max/min swing for tc, t_cr by bisection, effect of damping D [Review: T1 Worked example 2]
% Question: same machine as Worked example 1. Integrate the swing equation (exact speed form) to
% get the swing for tc = 60 ms, find t_cr by bisection on the clearing time, and compare damping.
clear;
% Worked example 2: time-domain swing equation with ode45
% ---- Givens ----
f       = 60;          % system frequency [Hz]
H       = 4.0;         % inertia constant [s]
Pm      = 1.0;         % mechanical power [pu]
Pmax    = 3.0;         % peak of the power-angle curve, pre = post fault [pu]
PmaxF   = 0;           % peak during the fault (bolted fault) [pu]
tc      = 60e-3;       % clearing time for parts A and C [s]
tEnd    = 1.5;         % simulation length for parts A and B [s]
tcLow   = 0.05;        % part B: clearing time known to be stable [s]
tcHigh  = 0.50;        % part B: clearing time known to be unstable [s]
nBisect = 40;          % part B: number of bisection steps
tEndC   = 5;           % part C: simulation length [s]
DList   = [0 2 200];   % part C: damping coefficients to compare [pu]
tLate   = 4;           % part C: measure the swing after this time [s]

% ---- Setup ----
w0   = 2*pi*f;                                 % synchronous electrical speed [rad/s]
d0   = asin(Pm/Pmax);                          % pre-fault angle [rad]
dmax = pi - d0;                                % unstable limit [rad]
% State x = [delta; dw], dw = omega - w0 [rad/s]   (TS.12, TS.14; L11 sl.43-45)
%   d(delta)/dt = dw
%   d(dw)/dt    = w0^2/(2H (w0 + dw)) * (Pm - Pe - D/w0^2 * dw)
swing = @(x, Pe, D) [x(2); w0^2/(2*H*(w0 + x(2)))*(Pm - Pe - D/w0^2*x(2))];
PeFault = @(delta) PmaxF*sin(delta);           % electrical power during the fault
PePost  = @(delta) Pmax*sin(delta);            % electrical power after clearing
odeOptions = odeset('RelTol', 1e-9, 'AbsTol', 1e-10);
x0 = [d0; 0];                                  % start at d0 with no extra speed

% ---- Part A: clear at tc, no damping ----
D = 0;
[tF, xF] = ode45(@(t, x) swing(x, PeFault(x(1)), D), [0 tc], x0, odeOptions);
[tP, xP] = ode45(@(t, x) swing(x, PePost(x(1)), D), [tc tEnd], xF(end,:)', odeOptions);
deltaPost = xP(:,1);                           % rotor angle after clearing [rad]
fprintf('Part A: tc = %.0f ms\n', tc*1e3);
fprintf('  delta(tc)   = %.4f deg\n', xF(end,1)*180/pi);
fprintf('  max delta   = %.4f deg  (EAC, worked example 1: 34.5934)\n', max(deltaPost)*180/pi);
fprintf('  min delta   = %.4f deg  (EAC, worked example 1: 4.8091)\n', min(deltaPost)*180/pi);

% ---- Part B: critical clearing time by bisection ----
lo = tcLow;
hi = tcHigh;
for k = 1:nBisect
  tcTry = (lo + hi)/2;
  [tF, xF] = ode45(@(t, x) swing(x, PeFault(x(1)), D), [0 tcTry], x0, odeOptions);
  [tP, xP] = ode45(@(t, x) swing(x, PePost(x(1)), D), [tcTry tEnd], xF(end,:)', odeOptions);
  if max(xP(:,1)) > dmax      % passed the unstable point -> unstable
    hi = tcTry;
  else
    lo = tcTry;
  end
end
tcrOde    = (lo + hi)/2;                       % [s]
tcrClosed = sqrt(4*H*(acos(sin(d0)*(pi - 2*d0) - cos(d0)) - d0)/(w0*Pm));   % EAC.9-10 [s]
fprintf('Part B: critical clearing time (ode45, exact omega) = %.2f ms\n', tcrOde*1e3);
fprintf('        closed form EAC.10 (omega ~ w0)             = %.2f ms\n', tcrClosed*1e3);

% ---- Part C: damping, clear at tc, watch the last second ----
for i = 1:numel(DList)
  D = DList(i);
  [tF, xF] = ode45(@(t, x) swing(x, PeFault(x(1)), D), [0 tc], x0, odeOptions);
  [tP, xP] = ode45(@(t, x) swing(x, PePost(x(1)), D), [tc tEndC], xF(end,:)', odeOptions);
  deltaLate = xP(tP > tLate, 1);               % angles in the last second [rad]
  amplitude = 0.5*(max(deltaLate) - min(deltaLate));
  fprintf('Part C: D = %3d, swing amplitude in last second = %.4f deg\n', D, amplitude*180/pi);
end
% Plot the part A swing curve:
% figure; plot([tF; tP], [xF(:,1); xP(:,1)]*180/pi); xlabel('t [s]'); ylabel('\delta [deg]'); grid on
% ---- PowerTools check (swingSim and eac use the course form with omega ~ w0, so expect ~0.1 % difference) ----
sw = swingSim(H, f, Pm, Pmax, PmaxF, Pmax, tc, tEnd);
r  = eac(Pm, Pmax, PmaxF, Pmax, H, f);
fprintf('check max swing: %.4f | %.4f deg\n', max(deltaPost)*180/pi, sw.dpeak_deg);
fprintf('check t_cr closed form: %.4f | %.4f ms\n', tcrClosed*1e3, r.tcr*1e3);
fprintf('PowerTools t_cr (course form) = %.2f ms vs ode45 exact speed form = %.2f ms\n', r.tcr*1e3, tcrOde*1e3);

%% [T1 Transient stability] 1C Equal-area with different numbers: delta0, delta_max, delta_c, delta_x, delta_y, delta_cr, t_cr, swing frequency [Review: T1 Practice problem 1]
% Question: Pm = 1 pu, Pmax = 2.5 pu, H = 5 s, bolted fault cleared at 80 ms.
clear;
% Now-you-try 1: equal-area criterion, fault power = 0
% ---- Givens ----
f    = 60;          % system frequency [Hz]
H    = 5.0;         % inertia constant [s]
Pm   = 1.0;         % mechanical power [pu]
Pmax = 2.5;         % peak of the power-angle curve, pre = post fault [pu]
tc   = 80e-3;       % clearing time [s]

% ---- Solution ----
w0 = 2*pi*f;                                   % synchronous electrical speed [rad/s]
d0 = asin(Pm/Pmax);                            % pre-fault angle [rad]
fprintf('delta0    = %.4f deg\n', d0*180/pi);
dmax = pi - d0;                                % unstable limit [rad]
fprintf('delta_max = %.4f deg\n', dmax*180/pi);
dc = (w0/(4*H))*Pm*tc^2 + d0;                  % EAC.5: angle at clearing [rad]
fprintf('delta_c   = %.4f deg\n', dc*180/pi);
areaForward = @(dx) cos(dx) + (Pm/Pmax)*(dx - d0) - cos(dc);          % EAC.7
dx = fzero(areaForward, [dc, dmax]);
fprintf('delta_x   = %.4f deg\n', dx*180/pi);
areaReverse = @(dy) Pm*dy + Pmax*cos(dy) - (Pm*dx + Pmax*cos(dx));    % EAC.8
dy = fzero(areaReverse, [-pi/2, d0]);
fprintf('delta_y   = %.4f deg\n', dy*180/pi);
dcr = acos(sin(d0)*(pi - 2*d0) - cos(d0));     % EAC.9 [rad]
tcr = sqrt(4*H*(dcr - d0)/(w0*Pm));            % EAC.10 [s]
fprintf('delta_cr  = %.4f deg\n', dcr*180/pi);
fprintf('t_cr      = %.2f ms\n', tcr*1e3);
Sp     = Pmax*cos(d0);                         % synchronizing coefficient [pu] (L11 sl.56)
gamma  = sqrt(w0*Sp/(2*H));                    % swing frequency [rad/s]
fSwing = gamma/(2*pi);                         % [Hz]
fprintf('Sp = %.4f pu, gamma = %.4f rad/s, f_swing = %.4f Hz\n', Sp, gamma, fSwing);
% ---- PowerTools check ----
PmaxFault = 0;
r  = eac(Pm, Pmax, PmaxFault, Pmax, H, f, dc*180/pi);
sc = synchCoef(Pmax, d0*180/pi, H, f);
fprintf('check delta_x: %.4f | %.4f deg\n', dx*180/pi, r.dx_deg);
fprintf('check delta_cr: %.4f | %.4f deg\n', dcr*180/pi, r.dcr_deg);
fprintf('check t_cr: %.4f | %.4f ms\n', tcr*1e3, r.tcr*1e3);
fprintf('check swing frequency: %.5f | %.5f Hz\n', fSwing, sc.fn);

%% [T1 Transient stability] 1D Fault power NOT zero (r1, r2): delta0_post, delta_max, delta_cr, t_cr, delta_c and delta_x for tc [Review: T1 Practice problem 2]
% Question: Pmax = 2 pu before, r1*Pmax during the fault, r2*Pmax after; Pm = 1 pu, H = 5 s.
% Find the critical clearing angle and time, then the angle at clearing and the max swing for tc = 150 ms.
clear;
% Now-you-try 2: fault power not zero (L11 sl.73, 77): r1 during fault, r2 after
% ---- Givens ----
f       = 60;          % system frequency [Hz]
H       = 5.0;         % inertia constant [s]
Pm      = 1.0;         % mechanical power [pu]
Pmax    = 2.0;         % pre-fault curve peak [pu]
r1      = 0.3;         % fault curve = r1*Pmax
r2      = 0.8;         % post-fault curve = r2*Pmax
tcClear = 150e-3;      % clearing time to analyse [s]
tSearch = 1.0;         % window to search for t_cr [s]
tEnd    = 3.0;         % simulation length after clearing [s]
tcStep  = 5e-3;        % check clearing this much before/after t_cr [s]

% ---- Solution ----
w0 = 2*pi*f;                                   % synchronous electrical speed [rad/s]
PmaxFault = r1*Pmax;                           % [pu]
PmaxPost  = r2*Pmax;                           % [pu]
d0     = asin(Pm/Pmax);                        % pre-fault angle [rad]
d0post = asin(Pm/PmaxPost);                    % post-fault stable equilibrium [rad]
dmax   = pi - d0post;                          % post-fault unstable limit [rad]
fprintf('delta0         = %.4f deg\n', d0*180/pi);
fprintf('delta0_post    = %.4f deg\n', d0post*180/pi);
fprintf('delta_max_post = %.4f deg\n', dmax*180/pi);

numerator   = (Pm/Pmax)*(d0 - dmax) + r1*cos(d0) - r2*cos(dmax);   % EAC.11 with dx = dmax
denominator = r1 - r2;
dcr = acos(numerator/denominator);             % [rad]
fprintf('delta_cr       = %.4f deg\n', dcr*180/pi);

% Critical clearing time: integrate the fault-on swing equation until delta = delta_cr
PeFault    = @(delta) PmaxFault*sin(delta);
PePost     = @(delta) PmaxPost*sin(delta);
swingFault = @(t, x) [x(2); w0^2/(2*H*(w0 + x(2)))*(Pm - PeFault(x(1)))];
swingPost  = @(t, x) [x(2); w0^2/(2*H*(w0 + x(2)))*(Pm - PePost(x(1)))];
odeOptions = odeset('RelTol', 1e-10, 'AbsTol', 1e-10);
x0 = [d0; 0];
[tFault, xFault] = ode45(swingFault, [0 tSearch], x0, odeOptions);
deltaFault = xFault(:,1);
kCross = find(deltaFault >= dcr, 1);
tcr = interp1(deltaFault(kCross-1:kCross), tFault(kCross-1:kCross), dcr);   % [s]
fprintf('t_cr (ode45)   = %.2f ms\n', tcr*1e3);

% Check: clear just before and just after t_cr
tcCheck = [tcr - tcStep, tcr + tcStep];
for i = 1:numel(tcCheck)
  [tF, xF] = ode45(swingFault, [0 tcCheck(i)], x0, odeOptions);
  [tP, xP] = ode45(swingPost, [tcCheck(i) tEnd], xF(end,:)', odeOptions);
  fprintf('tc = %.1f ms: max delta = %.2f deg\n', tcCheck(i)*1e3, max(xP(:,1))*180/pi);
end

% Clearing at tcClear: angle at clearing, then the maximum swing
[tF, xF] = ode45(swingFault, [0 tcClear], x0, odeOptions);
dc = xF(end,1);                                % [rad]
[tP, xP] = ode45(swingPost, [tcClear tEnd], xF(end,:)', odeOptions);
fprintf('tc = %.0f ms: delta_c = %.4f deg, max delta (simulated) = %.4f deg\n', tcClear*1e3, dc*180/pi, max(xP(:,1))*180/pi);
A1 = Pm*(dc - d0) + PmaxFault*(cos(dc) - cos(d0));        % speed gained during the fault
A2 = @(dx) PmaxPost*(cos(dc) - cos(dx)) - Pm*(dx - dc);   % speed removed from dc to dx
dx = fzero(@(dx) A2(dx) - A1, [dc, dmax]);     % [rad]
fprintf('EAC.11 delta_x for tc = %.0f ms: %.4f deg\n', tcClear*1e3, dx*180/pi);
% ---- PowerTools check (eac integrates the course form; the page uses the exact speed form) ----
r  = eac(Pm, Pmax, PmaxFault, PmaxPost, H, f);
rc = eac(Pm, Pmax, PmaxFault, PmaxPost, H, f, dc*180/pi);
fprintf('check delta_max: %.4f | %.4f deg\n', dmax*180/pi, r.dmax_deg);
fprintf('check delta_cr: %.4f | %.4f deg\n', dcr*180/pi, r.dcr_deg);
fprintf('check delta_x for tc: %.4f | %.4f deg\n', dx*180/pi, rc.dx_deg);
fprintf('PowerTools t_cr (course form) = %.2f ms vs page exact form = %.2f ms\n', r.tcr*1e3, tcr*1e3);
eacPlot(Pm, Pmax, PmaxFault, PmaxPost, [], H, f);

%% [T1 Transient stability] 1E  Clearing ANGLE given: is it stable? areas A1, A2 available, max swing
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

%% [T1 Transient stability] 1F  Network to Pmax: generator X'd + line + mid-line fault, then delta_cr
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

%% [T1 Transient stability] 1G  Small disturbance: synchronizing coefficient Sp and swing frequency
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

%% [T2a Steady-state stability] 2A Constant-PF load behind a source reactance: max power per PF, two load voltages, voltage sag, nose sweep [Review: T2 Worked example 2]
% Question: Vs = 7200 V behind Xs = 5 ohm. Find Pmax for three power factors, the two load
% voltages at 3 MW (0.9 lag), and how the voltage sags with load.
clear;
% Worked example 2: constant-PF load behind a source reactance (nose curves, L11 sl.24-26)
% ---- Givens ----
Vs      = 7200;                     % source voltage [V rms per phase]
Xs      = 5;                        % source reactance [ohm]
pfList  = [0.9  1.0  0.95];         % load power factors to compare
sgnList = [ 1    1   -1  ];         % +1 lagging (inductive), -1 leading
names   = {'0.9 lagging', '1.0', '0.95 leading'};
Pload   = 3e6;                      % load power for the two-voltage question [W]
pfLoad  = 0.9;                      % its power factor (lagging)
Psag    = [2.5e6 2.75e6];           % powers for the voltage-sag comparison [W]
Zsweep  = logspace(-1, 3, 2000);    % |ZL| values for the nose-curve sweep [ohm]

% ---- Maximum power for each power factor (L11 sl.26) ----
for k = 1:numel(pfList)
  phi   = sgnList(k)*acos(pfList(k));          % impedance angle [rad], + = lagging
  PmaxK = Vs^2/(2*Xs)*(1 - sin(phi))/cos(phi); % [W]
  fprintf('PF %-13s phi = %+7.3f deg  Pmax = %.3f MW\n', names{k}, phi*180/pi, PmaxK/1e6);
end

% ---- Two load voltages at Pload, pfLoad lagging ----
% P = Vs^2 Z cos(phi)/(Z^2 + 2 Xs Z sin(phi) + Xs^2)  ->  quadratic in Z = |ZL|
phiLoad = acos(pfLoad);                        % [rad]
quadZ   = [Pload, 2*Pload*Xs*sin(phiLoad) - Vs^2*cos(phiLoad), Pload*Xs^2];
Zroots  = sort(roots(quadZ), 'descend');       % [high |Z|; low |Z|]
VLroots = sqrt(Pload*Zroots/cos(phiLoad));     % |VL|^2 = P|ZL|/cos(phi) (L11 sl.26)
for k = 1:2
  fprintf('|ZL| = %7.3f ohm -> |VL| = %7.1f V (%.3f of Vs)\n', Zroots(k), VLroots(k), VLroots(k)/Vs);
end
ZLhigh = Zroots(1)*exp(1j*phiLoad);            % upper-branch load impedance
VLchk  = abs(Vs*ZLhigh/(ZLhigh + 1j*Xs));      % voltage divider (L11 sl.24)
fprintf('divider check |VL| = %.1f V\n', VLchk);

% ---- Voltage sag for higher load power on the upper branch ----
for k = [1 3]
  phi = sgnList(k)*acos(pfList(k));
  for Pk = Psag
    quadK = [Pk, 2*Pk*Xs*sin(phi) - Vs^2*cos(phi), Pk*Xs^2];
    Zhigh = max(real(roots(quadK)));
    fprintf('PF %-13s P = %.2f MW |VL| = %.1f V\n', names{k}, Pk/1e6, sqrt(Pk*Zhigh/cos(phi)));
  end
end

% ---- Nose-curve sweep over |ZL| ----
for k = 1:numel(pfList)
  phi = sgnList(k)*acos(pfList(k));
  RL  = Zsweep*cos(phi);
  XL  = Zsweep*sin(phi);
  Pl  = Vs^2*RL./(RL.^2 + (Xs + XL).^2);       % load power [W]
  Vl  = Vs*Zsweep./sqrt(RL.^2 + (Xs + XL).^2); % load voltage [V]
  [Pnose, iNose] = max(Pl);
  fprintf('%s: sweep Pmax = %.3f MW at |VL| = %.3f pu\n', names{k}, Pnose/1e6, Vl(iNose)/Vs);
end
% plot(Pl/1e6, Vl/Vs) draws the nose curve for the last PF
% ---- PowerTools check ----
M = abcdSeries(1j*Xs);                           % the source reactance as a 2-port
nc = noseCurve(M, Vs, pfLoad, 'lag', Pload);
fprintf('check upper |VL|: %.3f | %.3f V\n', VLroots(1), nc.Vhigh);
fprintf('check lower |VL|: %.3f | %.3f V\n', VLroots(2), nc.Vlow);
for k = 1:numel(pfList)
  if sgnList(k) > 0
    typ = 'lag';
  else
    typ = 'lead';
  end
  phi = sgnList(k)*acos(pfList(k));
  PmaxK = Vs^2/(2*Xs)*(1 - sin(phi))/cos(phi);
  nn = noseCurve(M, Vs, pfList(k), typ);
  fprintf('check Pmax %s: %.5f | %.5f MW\n', names{k}, PmaxK/1e6, nn.Pnose/1e6);
end

%% [T2a Steady-state stability] 2B Shunt compensation at the sending end of a 0.15-wavelength line: Zin, Xp, capacitor, currents [Review: T2 Practice problem 2]
% Question: lossless 0.15-wavelength line feeding 100 + j60 ohm; VS = 220 kV.
clear;
% Try 2: shunt compensation at the sending end of a lossless line
% ---- Givens ----
f       = 60;            % frequency [Hz]
L       = 0.923e-6;      % [H/m]
C       = 14.30e-12;     % [F/m]
lenFrac = 0.15;          % line length [wavelengths]
ZL      = 100 + 60j;     % load per phase [ohm]
VS      = 220e3;         % sending voltage [V rms per phase]

% ---- Solution ----
w  = 2*pi*f;
Z0 = sqrt(L/C);                                % [ohm]
bl = 2*pi*lenFrac;                             % beta*l [rad]
fprintf('Z0 = %.3f ohm, beta*l = %.2f deg\n', Z0, bl*180/pi);
Zin = Z0*(ZL + 1j*Z0*tan(bl))/(Z0 + 1j*ZL*tan(bl));     % SS.15
fprintf('Zin = %.3f %+.3fj ohm\n', real(Zin), imag(Zin));
Rin = real(Zin);
Xin = imag(Zin);
Xp  = -Rin^2/Xin - Xin;                        % parallel reactance (L11 sl.18)
fprintf('Xp = %.3f ohm\n', Xp);
Ccomp = -1/(w*Xp);                             % capacitor if Xp < 0 [F]
fprintf('Ccomp = %.3f uF\n', Ccomp*1e6);
Zcomp = 1/(1/Zin + 1/(1j*Xp));
fprintf('Zin with shunt = %.3f %+.3fj ohm\n', real(Zcomp), imag(Zcomp));
ISbefore = VS/Zin;                             % [A]
ISafter  = VS/Zcomp;                           % [A]
Pdelivered = real(VS*conj(ISafter));           % [W]
Qshunt     = VS^2/abs(Xp);                     % [var]
fprintf('|IS| before = %.2f A, after = %.2f A\n', abs(ISbefore), abs(ISafter));
fprintf('P = %.2f MW both cases\n', Pdelivered/1e6);
fprintf('Reactive power of shunt element = %.3f Mvar per phase\n', Qshunt/1e6);
% ---- PowerTools check ----
len  = lenFrac/(f*sqrt(L*C));                    % line length [m]
M    = abcdLine(0, L, C, 0, len, f);
ZinT = zin(M, ZL);
XpT  = parallelCompX(ZinT);
fprintf('check Zin real: %.4f | %.4f ohm\n', real(Zin), real(ZinT));
fprintf('check Xp: %.4f | %.4f ohm\n', Xp, XpT);
fprintf('check compensated R: %.4f | %.4f ohm\n', real(Zcomp), real(par(ZinT, 1j*XpT)));

%% [T2a Steady-state stability] 2C  Power limit of a line: Pmax = |VS||VR|/|B| and the angle for a given P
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

%% [T2b Voltage regulation] 2E Lossless 0.1-wavelength line: ABCD, power limit, full-load VS, no-load voltage, regulation, length table [Review: T2 Worked example 1]
% Question: lossless 60 Hz line, 0.1 wavelength. Find the ABCD, the power limit at 200 kV both
% ends, VS for 100 MW at 0.9 lag with VL = 200 kV, the no-load voltage and the regulation.
clear;
% Worked example 1: lossless 60 Hz line, 0.1 wavelength, full-load regulation
% ---- Givens ----
f        = 60;          % frequency [Hz]
R        = 0;           % series resistance [ohm/m]
L        = 0.923e-6;    % series inductance [H/m] (L11 sl.11)
C        = 14.30e-12;   % shunt capacitance [F/m]
G        = 0;           % shunt conductance [S/m]
lenFrac  = 0.1;         % line length as a fraction of the wavelength
Vend     = 200e3;       % (b) |VS| = |VL| for the power limit [V rms per phase]
VLfl     = 200e3;       % (c) full-load receiving voltage [V rms per phase]
PF       = 0.9;         % (c) load power factor, lagging
Prat     = 100e6;       % (c) rated load power per phase [W]
lenList  = [0.05 0.10 0.15 0.20 0.24];   % (f) lengths to compare [wavelengths]

% ---- (a) ABCD of the line from R, L, C, G (L8 sl.10) ----
w   = 2*pi*f;                                  % [rad/s]
lam = 1/(f*sqrt(L*C));                         % wavelength [m]
len = lenFrac*lam;                             % line length [m]
z   = R + 1j*w*L;                              % series impedance per metre
y   = G + 1j*w*C;                              % shunt admittance per metre
Z0  = sqrt(z/y);                               % characteristic impedance [ohm]
gam = sqrt(z*y);                               % propagation constant [1/m]
A   = cosh(gam*len);
B   = Z0*sinh(gam*len);
Cc  = sinh(gam*len)/Z0;
D   = cosh(gam*len);
bl  = imag(gam)*len;                           % beta*l [rad]
fprintf('wavelength = %.2f km, length = %.2f km\n', lam/1e3, len/1e3);
fprintf('Z0 = %.3f ohm, beta*l = %.3f deg\n', real(Z0), bl*180/pi);
fprintf('A = D = %.4f\n', real(A));
fprintf('B = j%.4f ohm\n', imag(B));
fprintf('C = j%.4e S\n', imag(Cc));
fprintf('AD - BC = %.4f\n', real(A*D - B*Cc));

% ---- (b) maximum power with |VS| = |VL| = Vend (SS.11, L11 sl.10-11) ----
PmaxB = Vend^2/(real(Z0)*sin(bl));             % [W per phase]
fprintf('Pmax = %.2f MW per phase\n', PmaxB/1e6);

% ---- (c) full-load impedance and current (SS.17-18, L11 sl.28) ----
ZLmag = VLfl^2*PF/Prat;                        % SS.18 [ohm]
ZL    = ZLmag*exp(1j*acos(PF));                % lagging PF -> positive angle
IL    = VLfl/ZL;                               % load current [A]
fprintf('|ZL| = %.1f ohm, ZL = %.2f %+.2fj ohm\n', ZLmag, real(ZL), imag(ZL));
fprintf('|IL| = %.2f A at %.2f deg\n', abs(IL), angle(IL)*180/pi);

% ---- (d) source voltage: ABCD and SS.19 agree ----
VS  = A*VLfl + B*IL;                           % [V]
tbl = tan(bl);
VS19 = VLfl*(ZL + 1j*Z0*tbl)/(cos(bl)*(ZL + 1j*Z0*tbl) - 1j*sin(bl)*(Z0 + 1j*ZL*tbl));
fprintf('VS (ABCD)  = %.2f kV at %.3f deg\n', abs(VS)/1e3, angle(VS)*180/pi);
fprintf('VS (SS.19) = %.2f kV at %.3f deg\n', abs(VS19)/1e3, angle(VS19)*180/pi);
delta = angle(VS) - angle(VLfl);               % VS relative to VL [rad]
PL    = VLfl*abs(VS)*sin(delta)/abs(B);        % SS.10 [W]
PmaxD = VLfl*abs(VS)/abs(B);                   % power limit at this VS [W]
fprintf('delta = %.3f deg, PL = %.2f MW (SS.10)\n', delta*180/pi, PL/1e6);
fprintf('Pmax at this VS = %.2f MW\n', PmaxD/1e6);

% ---- (e) no-load voltage and regulation (SS.19-20, L11 sl.29) ----
VLnl = abs(VS)/abs(A);                         % = |VS| sec(beta l) [V]
reg  = (VLnl - VLfl)/VLfl;                     % fraction
fprintf('VL no-load = %.2f kV, regulation = %.2f %%\n', VLnl/1e3, 100*reg);

% ---- (f) how Pmax and sec(beta l) change with length ----
blList   = 2*pi*lenList;                       % beta*l for each length [rad]
PmaxList = Vend^2./(real(Z0)*sin(blList));     % [W]
secList  = 1./cos(blList);
fprintf('l/lambda  Pmax [MW]  sec(bl)\n');
for k = 1:numel(lenList)
  fprintf('%.2f      %8.1f   %7.4f\n', lenList(k), PmaxList(k)/1e6, secList(k));
end
% ---- PowerTools check ----
M = abcdLine(R, L, C, G, len, f);
g = lineReg(M, VLfl, IL);
deltaLimitDeg = 90;                              % power limit occurs at 90 deg
q = sgPower(Vend, Vend, deltaLimitDeg, abs(M(1,2)));
fprintf('check |B|: %.4f | %.4f ohm\n', abs(B), abs(M(1,2)));
fprintf('check Pmax: %.4f | %.4f MW\n', PmaxB/1e6, q.P/1e6);
fprintf('check |VS|: %.4f | %.4f kV\n', abs(VS)/1e3, abs(g.V1)/1e3);
fprintf('check regulation: %.4f | %.4f %%\n', 100*reg, 100*g.reg);

%% [T2b Voltage regulation] 2F Lossy 250 km line: Z0, A, B, IL, VS, delta, no-load voltage, regulation, power-limit estimate [Review: T2 Practice problem 1]
% Question: R, L, C per metre, 250 km, VL = 132 kV held, 30 MW at 0.95 lag per phase.
clear;
% Try 1: lossy 250 km line, constant VL; find VS, delta, regulation
% ---- Givens ----
f   = 60;           % frequency [Hz]
R   = 0.534e-3;     % [ohm/m]
L   = 0.905e-6;     % [H/m]
C   = 13.56e-12;    % [F/m]
G   = 0;            % [S/m]
len = 250e3;        % line length [m]
VL  = 132e3;        % load voltage, held constant [V rms per phase]
P   = 30e6;         % load power per phase [W]
pf  = 0.95;         % load power factor, lagging

% ---- Solution (L8 sl.7, 9-10; L11 sl.27-29) ----
w   = 2*pi*f;
z   = R + 1j*w*L;                              % series impedance per metre
y   = G + 1j*w*C;                              % shunt admittance per metre
Z0  = sqrt(z/y);                               % [ohm]
gam = sqrt(z*y);                               % [1/m]
A   = cosh(gam*len);
B   = Z0*sinh(gam*len);
Cc  = sinh(gam*len)/Z0;
D   = cosh(gam*len);
fprintf('|Z0| = %.3f ohm at %.3f deg\n', abs(Z0), angle(Z0)*180/pi);
fprintf('gamma*l = %.5f %+.5fj\n', real(gam*len), imag(gam*len));
fprintf('|A| = %.5f at %.4f deg\n', abs(A), angle(A)*180/pi);
fprintf('|B| = %.4f ohm at %.4f deg\n', abs(B), angle(B)*180/pi);
fprintf('|C| = %.5e S at %.4f deg\n', abs(Cc), angle(Cc)*180/pi);
IL = P/(VL*pf)*exp(-1j*acos(pf));              % lagging load current [A]
fprintf('|IL| = %.2f A at %.3f deg\n', abs(IL), angle(IL)*180/pi);
VS = A*VL + B*IL;                              % [V]
IS = Cc*VL + D*IL;                             % [A]
fprintf('|VS| = %.3f kV at %.4f deg\n', abs(VS)/1e3, angle(VS)*180/pi);
fprintf('|IS| = %.2f A at %.3f deg\n', abs(IS), angle(IS)*180/pi);
VLnl = abs(VS)/abs(A);                         % no-load receiving voltage [V]
reg  = (VLnl - VL)/VL;                         % regulation (fraction)
fprintf('VL no-load = %.3f kV\n', VLnl/1e3);
fprintf('Regulation = %.3f %%\n', 100*reg);
Pmax = abs(VS)*VL/abs(B);                      % lossless-formula estimate [W]
fprintf('Approx Pmax = |VS||VL|/|B| = %.2f MW per phase\n', Pmax/1e6);
% ---- PowerTools check ----
[M, Z0T] = abcdLine(R, L, C, G, len, f);
g = lineReg(M, VL, IL);
fprintf('check |Z0|: %.4f | %.4f ohm\n', abs(Z0), abs(Z0T));
fprintf('check |VS|: %.4f | %.4f kV\n', abs(VS)/1e3, abs(g.V1)/1e3);
fprintf('check VL no-load: %.4f | %.4f kV\n', VLnl/1e3, abs(g.V2nl)/1e3);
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

%% [T2c Line parameters] 2I R, L, C, G per metre from conductor geometry (HW4 Q2): skin effect, stranding and twist, GMD and GMR [Review: T2 Worked example 3]
% Question: 0 AWG copper; stranded and twisted version; transposed lines with D,D,2D and D,1.5D,2D
% spacings; a line in deionized water. Find R (solid and stranded), L, C and G per metre.
clear;
% Line parameters from conductor geometry (HW4 Q2), per phase, per metre
% ---- Givens ----
f       = 60;                  % frequency [Hz]
mu0     = 4*pi*1e-7;           % permeability of free space [H/m]
rhoCu   = 1.77e-8;             % hard-drawn copper resistivity at 20 C [ohm m] (L8 sl.74)
dSolid  = 8.2525e-3;           % 0 AWG solid wire diameter [m]
dStrand = 1.6284e-3;           % strand diameter for part b [m]
kTwist  = 8;                   % twists per metre for part b
DL      = 0.5;                 % spacing D for the inductance line (D, D, 2D) [m]
DC      = 0.3;                 % spacing D for the capacitance line (D, 1.5D, 2D) [m]
epsW    = 711.8769e-12;        % permittivity of deionized water [F/m]
sigW    = 5.5e-8;              % conductivity of deionized water [S/m]
Cgiven  = 10e-12;              % capacitance given in part e [F/m]

% ---- a) AC resistance of the solid wire (L8 sl.30, 32, 74) ----
a     = dSolid/2;                              % wire radius [m]
sigCu = 1/rhoCu;
delta = 1/sqrt(pi*f*mu0*sigCu);                % skin depth [m]
Rac   = @(x) mu0*f*(x - exp(-x).*sin(x))./((x + exp(-x).*cos(x) - 1).^2 + (x - exp(-x).*sin(x)).^2);
Rsolid = Rac(a/delta);                         % [ohm/m]
Rdc    = rhoCu/(pi*a^2);
fprintf('a) skin depth = %.4f mm, R_ac = %.4e ohm/m (R_dc = %.4e), single-phase line = %.4e ohm/m\n', ...
        delta*1e3, Rsolid, Rdc, 2*Rsolid);

% ---- b) stranded and twisted, same copper area (L8 sl.39-40, 75) ----
N       = round((dSolid/dStrand)^2);           % strands at equal metal area
Rstrand = Rac(a/(delta*sqrt(N)));              % one strand of radius a/sqrt(N)
helix   = sqrt((4*pi*kTwist*a/3)^2 + 1);       % twisted length / straight length
Rcable  = Rstrand/N*helix;
fprintf('b) N = %d strands, helix factor = %.6f, R = %.4e ohm/m\n', N, helix, Rcable);

% ---- c) inductance of a transposed line (L8 sl.61-63) ----
GMDL = (DL*DL*2*DL)^(1/3);
rP   = a*exp(-1/4);                            % GMR of a solid round wire
Lpm  = mu0/(2*pi)*log(GMDL/rP);
fprintf('c) GMD = %.5f m, r'' = %.5f mm, L = %.4f uH/m\n', GMDL, rP*1e3, Lpm*1e6);

% ---- d) capacitance in water (L8 sl.71) ----
GMDC = (DC*1.5*DC*2*DC)^(1/3);
Cpm  = 2*pi*epsW/log(GMDC/a);
fprintf('d) GMD = %.5f m, C = %.2f pF/m\n', GMDC, Cpm*1e12);

% ---- e) shunt conductance shares the capacitance geometry (L8 sl.72) ----
Gpm = Cgiven*sigW/epsW;
fprintf('e) G = %.4e S/m\n', Gpm);
% ---- PowerTools check ----
eps0 = 8.854187817e-12;                        % permittivity of free space [F/m]
fprintf('check R solid: %.6e | %.6e ohm/m\n', Rsolid, rAcStrand(a, rhoCu, f, 1));
fprintf('check R stranded+twisted: %.6e | %.6e ohm/m\n', Rcable, rAcStrand(a, rhoCu, f, N)/N*helix);
fprintf('check L: %.6e | %.6e H/m\n', Lpm, lineL(gmd(DL, DL, 2*DL), gmrSolid(a)));
fprintf('check C: %.6e | %.6e F/m\n', Cpm, lineC(gmd(DC, 1.5*DC, 2*DC), a, '3ph', epsW/eps0));

%% [T3 2-port] 3A Two-branch network from generator to loads (HW4 Q3): component ABCD, branch Zin, bus voltages, powers, efficiency [Review: T3 Worked example 1]
% Question: generator E behind Zg feeds bus 1; branch 1 = transformer + 100 km line + Z3, branch 2 =
% 5 km line + Z5. Find every ABCD, the input impedances, bus voltages, load powers and efficiency.
clear;
% HW4 Q3: cascade ABCD, input impedance, bus voltages, powers, efficiency
% ---- Givens ----
f    = 60;              % frequency [Hz]
E    = 225;             % generator EMF [V rms]
Rg   = 0.3;             % generator resistance [ohm]
Lg   = 50e-3;           % generator inductance [H]
a    = 0.1;             % transformer ratio N1/N2
R    = 0.534e-3;        % line resistance [ohm/m]
L    = 0.905e-6;        % line inductance [H/m]
C    = 13.56e-12;       % line capacitance [F/m]
G    = 0;               % line conductance [S/m]
len2 = 100e3;           % component 2: line length [m]
len4 = 5e3;             % component 4: line length [m]
Z3   = 4000 + 1000j;    % component 3: shunt load [ohm]
Z5   = 10 + 3j;         % component 5: shunt load [ohm]

% ---- Building blocks: each returns a 2x2 ABCD matrix (L8 sl.10, 12) ----
w   = 2*pi*f;
Zg  = Rg + 1j*w*Lg;                            % generator series impedance [ohm]
z   = R + 1j*w*L;                              % series impedance per metre
y   = G + 1j*w*C;                              % shunt admittance per metre
Z0  = sqrt(z/y);                               % characteristic impedance [ohm]
gam = sqrt(z*y);                               % propagation constant [1/m]
series = @(Z) [1 Z; 0 1];                      % series impedance
shunt  = @(Z) [1 0; 1/Z 1];                    % shunt impedance
xfmr   = @(n) [n 0; 0 1/n];                    % ideal transformer
line   = @(len) [cosh(gam*len), Z0*sinh(gam*len); sinh(gam*len)/Z0, cosh(gam*len)];
pol    = @(x) [abs(x), angle(x)*180/pi];       % magnitude and angle [deg] for printing

% ---- a) ABCD of each component ----
Mg = series(Zg);
M1 = xfmr(a);
M2 = line(len2);
M3 = shunt(Z3);
M4 = line(len4);
M5 = shunt(Z5);
names = {'Gen', 'Comp1', 'Comp2', 'Comp3', 'Comp4', 'Comp5'};
Ms    = {Mg, M1, M2, M3, M4, M5};
for k = 1:numel(Ms)
  M = Ms{k};
  fprintf('%s: A=%.5g@%.3f  B=%.5g@%.3f  C=%.5g@%.3f  D=%.5g@%.3f  det=%.4f\n', names{k}, ...
    pol(M(1,1)), pol(M(1,2)), pol(M(2,1)), pol(M(2,2)), real(det(M)));
end

% ---- b) branch matrices and input impedances (open far end: Zin = A/C, L8 sl.21) ----
B1 = M1*M2*M3;                                 % branch 1: transformer, long line, load 3
B2 = M4*M5;                                    % branch 2: short line, load 5
Zin1  = B1(1,1)/B1(2,1);
Zin2  = B2(1,1)/B2(2,1);
Zload = Zin1*Zin2/(Zin1 + Zin2);               % both branches in parallel at bus 1
fprintf('Zin1 = %.3f @ %.3f deg\n', pol(Zin1));
fprintf('Zin2 = %.3f @ %.3f deg\n', pol(Zin2));
fprintf('Zload = %.3f @ %.3f deg\n', pol(Zload));

% ---- c-i) bus 1 ----
Ig = E/(Zg + Zload);                           % generator current [A]
V1 = Zload*Ig;                                 % bus 1 voltage [V]
I1 = V1/Zin1;                                  % into branch 1 [A]
I4 = V1/Zin2;                                  % into branch 2 [A]
S1 = V1*conj(Ig);                              % power into the network [VA]
fprintf('Igen = %.3f @ %.3f deg\n', pol(Ig));
fprintf('V1 = %.3f @ %.3f deg\n', pol(V1));
fprintf('I1 = %.4f @ %.3f deg, I4 = %.4f @ %.3f deg\n', pol(I1), pol(I4));
fprintf('P1 = %.2f W, Q1 = %.2f var\n', real(S1), imag(S1));

% ---- c-ii) bus 3: step backward through the inverse matrices (L8 sl.23) ----
x2 = M1\[V1; I1];                              % [V; I] at bus 2
x3 = M2\x2;                                    % [V; I] at bus 3
V2 = x2(1);
V3 = x3(1);
I3 = V3/Z3;
S3 = V3*conj(I3);
fprintf('V2 = %.3f @ %.3f deg\n', pol(V2));
fprintf('V3 = %.3f @ %.3f deg\n', pol(V3));
fprintf('P3 = %.2f W\n', real(S3));

% ---- c-iii) bus 4 ----
x4 = M4\[V1; I4];
V4 = x4(1);
I5 = V4/Z5;
S5 = V4*conj(I5);
fprintf('V4 = %.3f @ %.3f deg\n', pol(V4));
fprintf('P5 = %.2f W\n', real(S5));

% ---- c-iv) losses and efficiency ----
Pout = real(S3) + real(S5);                    % delivered to the loads [W]
Pin  = real(S1);                               % into the network [W]
eta  = Pout/Pin;
fprintf('Ploss = %.2f W, efficiency = %.2f %%\n', Pin - Pout, 100*eta);
% ---- PowerTools check ----
Mb1 = abcdXfmr(a)*abcdLine(R, L, C, G, len2, f);   % branch 1 up to load 3
Mb2 = abcdLine(R, L, C, G, len4, f);               % branch 2 up to load 5
Zin1T = zin(Mb1*abcdShunt(Z3), Inf);
[V3T, I3T] = abcdRecv(Mb1, V1, I1);
fprintf('check |Zin1|: %.5f | %.5f ohm\n', abs(Zin1), abs(Zin1T));
fprintf('check |Zload|: %.5f | %.5f ohm\n', abs(Zload), abs(par(Zin1T, zin(Mb2*abcdShunt(Z5), Inf))));
fprintf('check |V3|: %.4f | %.4f V\n', abs(V3), abs(V3T));

%% [T3 2-port] 3B Four-component cascade: transformer, line, series impedance, shunt load: A, C, det, Zin, V1, VL, efficiency [Review: T3 Practice problem]
% Question: Zg -> 1:20 transformer -> 40 km line -> series Z -> shunt load.
clear;
% Try: Zg -> 1:20 transformer -> 40 km line -> series Z -> shunt load
% ---- Givens ----
f    = 60;              % frequency [Hz]
E    = 1000;            % generator EMF [V rms]
Rg   = 0.8;             % generator resistance [ohm]
Lg   = 10e-3;           % generator inductance [H]
a    = 1/20;            % transformer N1/N2
R    = 0.534e-3;        % [ohm/m]
L    = 0.905e-6;        % [H/m]
C    = 13.56e-12;       % [F/m]
G    = 0;               % [S/m]
len  = 40e3;            % line length [m]
Zser = 2 + 10j;         % series impedance after the line [ohm]
Zld  = 3000 + 500j;     % shunt load at the end [ohm]

% ---- Solution (L8 sl.10-12, 19-23) ----
w   = 2*pi*f;
Zg  = Rg + 1j*w*Lg;                            % [ohm]
z   = R + 1j*w*L;
y   = G + 1j*w*C;
Z0  = sqrt(z/y);
gam = sqrt(z*y);
pol = @(x) [abs(x), angle(x)*180/pi];          % magnitude and angle [deg] for printing
M1 = [a 0; 0 1/a];                                                         % transformer
M2 = [cosh(gam*len), Z0*sinh(gam*len); sinh(gam*len)/Z0, cosh(gam*len)];   % line
M3 = [1 Zser; 0 1];                                                        % series Z
M4 = [1 0; 1/Zld 1];                                                       % shunt load
fprintf('Zg = %.4f %+.4fj\n', real(Zg), imag(Zg));
fprintf('line A = %.5f @ %.4f deg, B = %.4f @ %.3f deg\n', pol(M2(1,1)), pol(M2(1,2)));
M = M1*M2*M3*M4;                               % cascade, bus 1 to load
fprintf('A = %.5f @ %.4f deg\n', pol(M(1,1)));
fprintf('B = %.4f @ %.3f deg\n', pol(M(1,2)));
fprintf('C = %.6e @ %.3f deg\n', pol(M(2,1)));
fprintf('D = %.5f @ %.4f deg\n', pol(M(2,2)));
fprintf('det = %.4f %+.4fj\n', real(det(M)), imag(det(M)));
Zin = M(1,1)/M(2,1);                           % open output port
fprintf('Zin = %.4f @ %.4f deg\n', pol(Zin));
I1 = E/(Zg + Zin);
V1 = Zin*I1;
fprintf('I1 = %.4f @ %.4f deg\n', pol(I1));
fprintf('V1 = %.4f @ %.4f deg\n', pol(V1));
x  = M\[V1; I1];                               % [VL; IL]; IL is 0 for a shunt end
VL = x(1);
fprintf('VL = %.4f @ %.4f deg, IL = %.3e\n', pol(VL), abs(x(2)));
Pload = abs(VL)^2*real(1/Zld);                 % Re{VL conj(VL/Zld)} [W]
P1    = real(V1*conj(I1));                     % [W]
eta   = Pload/P1;
fprintf('P1 = %.4f W, Pload = %.4f W\n', P1, Pload);
fprintf('efficiency = %.4f %%\n', 100*eta);
fprintf('line+series loss = %.4f W\n', P1 - Pload);
% ---- PowerTools check ----
MT = abcdXfmr(a)*abcdLine(R, L, C, G, len, f)*abcdSeries(Zser)*abcdShunt(Zld);
[VLT, ILT] = abcdRecv(MT, V1, I1);
fprintf('check |A|: %.6f | %.6f\n', abs(M(1,1)), abs(MT(1,1)));
fprintf('check |Zin|: %.5f | %.5f ohm\n', abs(Zin), abs(zin(MT, Inf)));
fprintf('check |VL|: %.3f | %.3f V\n', abs(VL), abs(VLT));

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

%% [T4 Synchronous generator] 4A Grid-connected generator at leading pf (HW4 Q1a): Xs, I, E, delta, field current, P and Q [Review: T4 Worked example 1]
% Question: 30 MW (3-phase) at 0.8 leading on a 25 kV phase bus; LS = 40 mH, R = 0.4 ohm, LfM = 1.4 H.
clear;
% HW4 Q1a: grid-connected generator, 30 MW (3-phase), 25 kV phase, pf 0.8 leading
% ---- Givens ----
f   = 60;           % frequency [Hz]
LS  = 40e-3;        % synchronous inductance [H]
R   = 0.4;          % stator resistance [ohm]
LfM = 1.4;          % rotor-stator mutual inductance [H]
V   = 25e3;         % phase voltage [V rms], reference angle 0
P3  = 30e6;         % three-phase real power [W]
pf  = 0.8;          % power factor, LEADING

% ---- Solution ----
w    = 2*pi*f;                                 % [rad/s]
Xs   = w*LS;                                   % synchronous reactance [ohm]
P    = P3/3;                                   % per-phase power [W]
Imag = P/(V*pf);                               % |I| from P = V I pf [A]
phi  = acos(pf);                               % leading: I leads V -> +phi
I    = Imag*exp(1j*phi);                       % [A]
E    = V + (R + 1j*Xs)*I;                      % generator KVL (L7 sl.47)
delta = angle(E);                              % load angle [rad]
k    = w*LfM/sqrt(2);                          % |E| = k*If [V/A] (L7 sl.38)
If   = abs(E)/k;                               % field current [A]
S    = V*conj(I);                              % per-phase complex power [VA]
fprintf('Xs = %.4f ohm\n', Xs);
fprintf('|I| = %.2f A, I = %.2f %+.2fj A\n', Imag, real(I), imag(I));
fprintf('E = %.2f %+.2fj V, |E| = %.2f V\n', real(E), imag(E), abs(E));
fprintf('delta = %.2f deg\n', delta*180/pi);
fprintf('k = %.3f V/A, If = %.2f A\n', k, If);
fprintf('P = %.3f MW, Q = %.3f Mvar per phase (%.2f Mvar 3-phase)\n', real(S)/1e6, imag(S)/1e6, 3*imag(S)/1e6);
if abs(E) < V, disp('underexcited'); else, disp('overexcited'); end
% Crosscheck with the R-neglected power equation (L7 sl.74)
P3noR = 3*abs(E)*V*sin(delta)/Xs;              % [W]
fprintf('3|E||V|sin(d)/Xs = %.2f MW (R neglected, so slightly off)\n', P3noR/1e6);
% ---- PowerTools check ----
pfType = 'lead';
s = sgSolve(V, sPF(P, pf, pfType), R, Xs, LfM, f);
fprintf('check |E|: %.4f | %.4f V\n', abs(E), s.Emag);
fprintf('check delta: %.4f | %.4f deg\n', delta*180/pi, s.delta_deg);
fprintf('check If: %.5f | %.5f A\n', If, s.If);

%% [T4 Synchronous generator] 4B Isolated generator (HW3 P5): speed, current, E, field current, then slip test and salient-pole limit [Review: T4 Worked example 2]
% Question: 6-pole 60 Hz generator at 120 V into |ZL| = 10 ohm, pf 0.75 lag; slip test 5 A / 10 A;
% E0 = 1.5 V for the salient-pole stability limit.
clear;
% HW3 P5: 60 Hz, 6-pole generator, isolated, 120 V, pf 0.75 lagging
% ---- Givens ----
f     = 60;         % frequency [Hz]
p     = 6;          % number of poles
LS    = 60e-3;      % saturated synchronous inductance [H]
LSu   = 65e-3;      % unsaturated inductance (for x_d) [H]
R     = 0.5;        % stator resistance [ohm]
LfM   = 1.6;        % mutual inductance [H]
V     = 120;        % terminal phase voltage [V rms]
ZL    = 10;         % load impedance magnitude [ohm]
pf    = 0.75;       % load power factor, lagging
Imax  = 10;         % slip test: largest stator current [A]
Imin  = 5;          % slip test: smallest stator current [A]
EoverV = 1.5;       % salient part: |E0| = EoverV*|V|

% ---- Solution ----
w  = 2*pi*f;
ns = 120*f/p;                                  % synchronous speed [rpm] (L7 sl.17)
fprintf('ns = %g rpm\n', ns);
Xs = w*LS;                                     % [ohm]
I  = V/(ZL*exp(1j*acos(pf)));                  % lagging load current [A]
E  = V + (R + 1j*Xs)*I;                        % KVL (L7 sl.47)
k  = w*LfM/sqrt(2);                            % |E| = k If (L7 sl.38)
If = abs(E)/k;                                 % [A]
fprintf('Xs = %.3f ohm\n', Xs);
fprintf('I = %.3f at %.2f deg = %.3f %+.3fj A\n', abs(I), angle(I)*180/pi, real(I), imag(I));
fprintf('E = %.2f %+.2fj V, |E| = %.2f V, delta = %.2f deg\n', real(E), imag(E), abs(E), angle(E)*180/pi);
fprintf('k = %.3f, If = %.4f A\n', k, If);
% Slip test and salient-pole stability limit (L7 sl.61, 82-83)
xd = w*LSu;                                    % [ohm]
xq = xd*Imin/Imax;                             % slip test [ohm]
E0 = EoverV*V;                                 % [V]
r  = (E0/(2*V))*(xq/(xd - xq));
dmax = acos((-r + sqrt(r^2 + 2))/2);           % angle of maximum power [rad]
P3salient = @(d) 3*(V*E0/xd)*sin(d) + (3*V^2/2)*(1/xq - 1/xd)*sin(2*d);
Pround    = 3*V*E0/xd;                         % round-rotor maximum [W]
fprintf('xd = %.3f, xq = %.3f, r = %.4f, dmax = %.2f deg, Pmax = %.1f W, round rotor %.1f W\n', ...
        xd, xq, r, dmax*180/pi, P3salient(dmax), Pround);
% ---- PowerTools check ----
[nsT, wmT] = syncSpeed(f, p);
s   = sgSolve(V, V*conj(I), R, Xs, LfM, f);
xqT = slipTest(Imax, Imin, xd);
sl  = salientLimit(E0, V, xd, xqT);
fprintf('check ns: %.3f | %.3f rpm\n', ns, nsT);
fprintf('check |E|: %.4f | %.4f V\n', abs(E), s.Emag);
fprintf('check xq: %.5f | %.5f ohm\n', xq, xqT);
fprintf('check delta_max: %.4f | %.4f deg\n', dmax*180/pi, sl.dmax_deg);
fprintf('check Pmax 3-phase: %.4f | %.4f W\n', P3salient(dmax), sl.Pmax3);

%% [T4 Synchronous generator] 4C Raising the field current at fixed power: I, Xs, E, delta, If, Q, then new delta and current [Review: T4 Practice problem 1]
% Question: 36 MW (3-phase) at 0.9 lag on an 8 kV phase bus; then If is raised 20 % at the same P.
clear;
% Try 1: grid-connected generator, 36 MW, pf 0.9 lagging
% ---- Givens ----
f       = 60;       % frequency [Hz]
LS      = 25e-3;    % synchronous inductance [H]
R       = 0.2;      % stator resistance [ohm]
LfM     = 0.9;      % mutual inductance [H]
V       = 8e3;      % phase voltage [V rms]
P3      = 36e6;     % three-phase power [W]
pf      = 0.9;      % power factor, lagging
IfScale = 1.2;      % field current raised by 20 % at the same P
Srat3   = 60e6;     % three-phase rating [VA]

% ---- Solution ----
w    = 2*pi*f;
Xs   = w*LS;                                   % [ohm]
P    = P3/3;                                   % [W]
Imag = P/(V*pf);                               % [A]
I    = Imag*exp(-1j*acos(pf));                 % lagging [A]
E    = V + (R + 1j*Xs)*I;                      % KVL [V]
k    = w*LfM/sqrt(2);                          % [V/A]
If   = abs(E)/k;                               % [A]
S    = V*conj(I);                              % [VA]
fprintf('Xs = %.4f, |I| = %.2f A, I = %.2f %+.2fj\n', Xs, Imag, real(I), imag(I));
fprintf('E = %.2f %+.2fj, |E| = %.2f V, delta = %.2f deg\n', real(E), imag(E), abs(E), angle(E)*180/pi);
fprintf('k = %.3f, If = %.2f A\n', k, If);
fprintf('Q = %.3f Mvar/phase, %.3f Mvar 3ph\n', imag(S)/1e6, 3*imag(S)/1e6);
% Raise If at fixed P: solve P = (V/|Z|)(E cos(thz - d) - V cos thz) for the new d (L7 sl.73-74)
Z    = R + 1j*Xs;
Zmag = abs(Z);
thz  = angle(Z);
E2   = IfScale*abs(E);                         % new |E| [V]
cosArg = (P*Zmag/V + V*cos(thz))/E2;
d2   = thz - acos(cosArg);                     % new load angle [rad]
I2   = (E2*exp(1j*d2) - V)/Z;                  % new current [A]
S2   = V*conj(I2);                             % [VA]
fprintf('If x%.1f: delta = %.2f deg, |I| = %.1f A, Q = %.3f Mvar/phase, pf angle = %.2f deg\n', ...
        IfScale, d2*180/pi, abs(I2), imag(S2)/1e6, -angle(I2)*180/pi);
ImaxArm = Srat3/(3*V);                         % armature current limit [A]
fprintf('Imax = %.1f A\n', ImaxArm);
% ---- PowerTools check ----
pfType = 'lag';
s   = sgSolve(V, sPF(P, pf, pfType), R, Xs, LfM, f);
d2T = sgDelta(P, E2, V, Xs, R);
q   = sgPower(E2, V, d2T, Xs, R);
fprintf('check If: %.4f | %.4f A\n', If, s.If);
fprintf('check new delta: %.4f | %.4f deg\n', d2*180/pi, d2T);
fprintf('check new |I|: %.3f | %.3f A\n', abs(I2), abs(q.I));

%% [T4 Synchronous generator] 4D Salient-pole stability limit: speed, xd, xq, r, delta_max, Pmax, round-rotor comparison, pull-out torque [Review: T4 Practice problem 2]
% Question: 8-pole 50 Hz machine, LSu = 30 mH, slip test 7.5 A / 12 A, E0 = 1.4 V.
clear;
% Try 2: 8-pole salient-pole generator
% ---- Givens ----
f      = 50;        % frequency [Hz]
p      = 8;         % number of poles
LSu    = 30e-3;     % unsaturated synchronous inductance [H]
V      = 6e3;       % phase voltage [V rms]
Imax   = 12;        % slip test: largest stator current [A]
Imin   = 7.5;       % slip test: smallest stator current [A]
EoverV = 1.4;       % |E0| = EoverV*|V|
dCheck = 30;        % angle at which to evaluate P [deg]

% ---- Solution ----
w  = 2*pi*f;
ns = 120*f/p;                                  % synchronous speed [rpm] (L7 sl.17)
Ws = 2*pi*ns/60;                               % mechanical speed [rad/s]
xd = w*LSu;                                    % [ohm]
xq = xd*Imin/Imax;                             % slip test (L7 sl.61) [ohm]
E0 = EoverV*V;                                 % [V]
r  = (E0/(2*V))*(xq/(xd - xq));                % (L7 sl.82-83)
cosDmax = (-r + sqrt(r^2 + 2))/2;
dmax = acos(cosDmax);                          % [rad]
P3salient = @(d) 3*(V*E0/xd)*sin(d) + (3*V^2/2)*(1/xq - 1/xd)*sin(2*d);
Pmax3  = P3salient(dmax);                      % [W]
Pround = 3*V*E0/xd;                            % round rotor with the same xd [W]
Tmax   = Pmax3/Ws;                             % pull-out torque [N m]
fprintf('ns = %g rpm, Ws = %.3f rad/s\n', ns, Ws);
fprintf('xd = %.4f, xq = %.4f\n', xd, xq);
fprintf('E0 = %g V, r = %.4f, cos(dmax) = %.4f, dmax = %.2f deg\n', E0, r, cosDmax, dmax*180/pi);
fprintf('Pmax = %.3f MW, round rotor Pmax = %.3f MW\n', Pmax3/1e6, Pround/1e6);
fprintf('Tmax = Pmax/Ws = %.1f kN m\n', Tmax/1e3);
fprintf('P at delta = %g deg: %.3f MW\n', dCheck, P3salient(dCheck*pi/180)/1e6);
% ---- PowerTools check ----
[nsT, wmT] = syncSpeed(f, p);
xqT = slipTest(Imax, Imin, xd);
sl  = salientLimit(E0, V, xd, xqT);
fprintf('check xq: %.5f | %.5f ohm\n', xq, xqT);
fprintf('check delta_max: %.4f | %.4f deg\n', dmax*180/pi, sl.dmax_deg);
fprintf('check Pmax3: %.5f | %.5f MW\n', Pmax3/1e6, sl.Pmax3/1e6);
fprintf('check Tmax: %.4f | %.4f kN m\n', Tmax/1e3, sl.Pmax3/wmT/1e3);

%% [T5 Fault analysis] 5A Sequence transform of an unbalanced set, then the SLG fault of HW4 Q6 [Review: T5 Worked example 1]
% Question: part 1, find V0, V+, V- of an unbalanced set and rebuild it. Part 2, generator 200 V
% (Xs = 10, X'' = 1, R = 0.8 ohm), line 10 ohm, Y load 20 ohm with floating neutral; phase a
% faults to ground through 2 + j3 ohm. Find the fault current and the fault-point voltages.
clear;
% ---- Part 1: the transform matrices (course convention, L10 sl.13-16) ----
% ---- Givens ----
Vabc = [100; 85*exp(-1j*2.2); 105*exp(-1j*4.0)];   % sequence example from the L10 slides (angles in radians)

alpha = exp(-1j*2*pi/3);                       % alpha = 1 at -120 deg (L10 sl.12)
A     = [1 1 1; 1 alpha alpha^2; 1 alpha^2 alpha];   % [Xa;Xb;Xc] = A*[X0;X+;X-]
Ainv  = inv(A);                                % sequence = Ainv*phase
pol   = @(z) sprintf('%9.4f at %8.3f deg', abs(z), angle(z)*180/pi);   % for printing
fprintf('norm(Ainv - conj(A)/3) = %.1e\n', norm(Ainv - conj(A)/3));
Vseq  = Ainv*Vabc;                             % [V0; V+; V-] of phase a
fprintf('V0 = %s V\nV+ = %s V\nV- = %s V\n', pol(Vseq(1)), pol(Vseq(2)), pol(Vseq(3)));
Vback = A*Vseq;                                % back to phase quantities
fprintf('max|Vback - Vabc| = %.1e\n', max(abs(Vback - Vabc)));

% ---- Part 2: HW4 Q6 single line-to-ground fault ----
% ---- Givens ----
EA     = 200;       % generator internal voltage [V rms], 0 deg
R      = 0.8;       % generator resistance [ohm]
Xs     = 10;        % synchronous reactance (pre-fault) [ohm]
Xpp    = 1;         % subtransient reactance (fault) [ohm]
Ztrans = 10;        % line impedance [ohm]
Z      = 20;        % balanced Y load per phase, neutral floating [ohm]
Zf     = 2 + 3j;    % fault impedance, phase a to ground [ohm]

Ipf = EA/((R + 1j*Xs) + Ztrans + Z);           % pre-fault current [A]
Vpf = Z*Ipf;                                   % pre-fault Va at the fault point = Thevenin voltage
Ztp = Ztrans + R + 1j*Xpp;                     % Z'trans: line + subtransient generator (L10 sl.28-30)
Epp = Vpf + Ztp*Ipf;                           % E''A: voltage behind X'' that carries the pre-fault current
fprintf('Ipf = %s A\n', pol(Ipf));
fprintf('Vpf = %s V\n', pol(Vpf));
fprintf('E''''A = %s V\n', pol(Epp));
Zpos = Ztp*Z/(Ztp + Z);                       % positive sequence: Z'trans || load
Zneg = Zpos;                                   % negative sequence: same network
Z0   = Ztp;                                    % zero sequence: load neutral floating
I0   = Vpf/(Zpos + Zneg + Z0 + 3*Zf);          % SLG: networks in series (L10 sl.33)
Iseq = [I0; I0; I0];                           % I0 = I+ = I-
Vseq = [-Z0*I0; Vpf - Zpos*I0; -Zneg*I0];      % V0, V+, V- at the fault point
Iph  = A*Iseq;
Iph(abs(Iph) < 1e-9) = 0;                      % clean numerical zeros
Vph  = A*Vseq;
fprintf('If,a = %s A\n', pol(Iph(1)));
fprintf('If,b = %s A\n', pol(Iph(2)));
fprintf('If,c = %s A\n', pol(Iph(3)));
fprintf('Vf,a = %s V\n', pol(Vph(1)));
fprintf('Vf,b = %s V\n', pol(Vph(2)));
fprintf('Vf,c = %s V\n', pol(Vph(3)));
fprintf('KVL check |Vf,a - Zf*If,a| = %.1e V\n', abs(Vph(1) - Zf*Iph(1)));
% ---- PowerTools check ----
VseqT = toSeq(Vabc);                             % part 1 (Vabc is still the part 1 set)
faultType = 'SLG';
r = fault(faultType, Vpf, Z0, Zpos, Zneg, Zf);
fprintf('check |V+| part 1: %.5f | %.5f V\n', abs(Ainv(2,:)*Vabc), abs(VseqT(2)));
fprintf('check |If,a|: %.5f | %.5f A\n', abs(Iph(1)), r.If);
fprintf('check |Vf,b|: %.5f | %.5f V\n', abs(Vph(2)), abs(r.Vabc(2)));

%% [T5 Fault analysis] 5B LL, DLG and three-phase faults on the HW4 Q6 network through Zf [Review: T5 Worked example 2]
% Question: same network as Worked example 1. Find the LL (b-c), DLG (b-c-ground) and three-phase
% fault currents and voltages, all through Zf.
clear;
% Same network as HW4 Q6, same fault impedance: LL (b-c), DLG (b-c-ground), three-phase
% ---- Givens ----
EA     = 200;       % generator internal voltage [V rms]
R      = 0.8;       % generator resistance [ohm]
Xs     = 10;        % synchronous reactance [ohm]
Xpp    = 1;         % subtransient reactance [ohm]
Ztrans = 10;        % line impedance [ohm]
Z      = 20;        % load per phase, neutral floating [ohm]
Zf     = 2 + 3j;    % fault impedance [ohm]

alpha = exp(-1j*2*pi/3);
A     = [1 1 1; 1 alpha alpha^2; 1 alpha^2 alpha];
pol   = @(z) sprintf('%9.4f at %8.3f deg', abs(z), angle(z)*180/pi);
ph    = 'abc';
Vpf   = Z*EA/((R + 1j*Xs) + Ztrans + Z);       % pre-fault Va (HW4 6a)
Ztp   = Ztrans + R + 1j*Xpp;                   % Z'trans
Zpos  = Ztp*Z/(Ztp + Z);
Zneg  = Zpos;
Z0    = Ztp;

% ----- Line-to-line: positive and negative networks in series with Zf (L10 sl.36-39) -----
I1 = Vpf/(Zpos + Zneg + Zf);
I2 = -I1;
I0 = 0;
V1 = Vpf - Zpos*I1;
V2 = -Zneg*I2;
V0 = 0;
Ill = A*[I0; I1; I2];
Ill(abs(Ill) < 1e-9) = 0;                     % clean numerical zeros
Vll = A*[V0; V1; V2];
disp('--- LL fault ---');
fprintf('I+ = %s A\n', pol(I1));
for k = 1:3, fprintf('If,%s = %s A\n', ph(k), pol(Ill(k))); end
for k = 1:3, fprintf('Vf,%s = %s V\n', ph(k), pol(Vll(k))); end

% ----- Double line-to-ground: Z- || (Z0 + 3Zf) in series with Z+ (L10 sl.40-44) -----
Zground = Z0 + 3*Zf;
Zpar    = Zneg*Zground/(Zneg + Zground);
I1 = Vpf/(Zpos + Zpar);
V1 = Vpf - Zpos*I1;                            % V+ = V-
I2 = -V1/Zneg;                                 % current divider: I+ + I- + I0 = 0
I0 = -V1/Zground;
V0 = V1 + 3*I0*Zf;
Idlg = A*[I0; I1; I2];
Idlg(abs(Idlg) < 1e-9) = 0;                   % clean numerical zeros
Vdlg = A*[V0; V1; V1];
disp('--- DLG fault ---');
fprintf('I+ = %s A\nI- = %s A\nI0 = %s A\n', pol(I1), pol(I2), pol(I0));
for k = 1:3, fprintf('If,%s = %s A\n', ph(k), pol(Idlg(k))); end
for k = 1:3, fprintf('Vf,%s = %s V\n', ph(k), pol(Vdlg(k))); end
fprintf('ground current 3*I0 = %s A\n', pol(3*I0));

% ----- Balanced three-phase fault through Zf: positive network only (L10 sl.26) -----
I3ph = Vpf/(Zpos + Zf);
fprintf('--- 3-phase fault ---\nIf = %s A\n', pol(I3ph));
% ---- PowerTools check ----
rLL  = fault('LL', Vpf, Z0, Zpos, Zneg, Zf);
rDLG = fault('DLG', Vpf, Z0, Zpos, Zneg, Zf);
r3   = fault('3PH', Vpf, Z0, Zpos, Zneg, Zf);
fprintf('check LL |If,b|: %.5f | %.5f A\n', abs(Ill(2)), rLL.If);
fprintf('check DLG |If,c|: %.5f | %.5f A\n', abs(Idlg(3)), abs(rDLG.Iabc(3)));
fprintf('check DLG ground current: %.5f | %.5f A\n', abs(3*I0), rDLG.If);
fprintf('check 3-phase |If|: %.5f | %.5f A\n', abs(I3ph), r3.If);

%% [T5 Fault analysis] 5C Double line-to-ground fault with a grounded load neutral: E'', Z+, Z0, I+, I-, I0, phase currents, voltages [Review: T5 Practice problem 1]
% Question: generator 150 V (Xs = 8, X'' = 1.2, R = 0.5), line 5 ohm, Y load 15 ohm grounded
% through ZN = 4 ohm; phases b and c fault to ground through Zf = 1 ohm.
clear;
% Now-you-try 1: DLG fault (b, c to ground through Zf) with grounded load neutral
% ---- Givens ----
EA     = 150;       % generator internal voltage [V rms]
R      = 0.5;       % generator resistance [ohm]
Xs     = 8;         % synchronous reactance [ohm]
Xpp    = 1.2;       % subtransient reactance [ohm]
Ztrans = 5;         % line impedance [ohm]
Z      = 15;        % load per phase [ohm]
ZN     = 4;         % load neutral-to-ground impedance [ohm]
Zf     = 1;         % fault impedance [ohm]

% ---- Solution (L10 sl.17-18, 20-22, 28-30, 40-44) ----
pol   = @(z) sprintf('%9.4f at %8.3f deg', abs(z), angle(z)*180/pi);
alpha = exp(-1j*2*pi/3);
A     = [1 1 1; 1 alpha alpha^2; 1 alpha^2 alpha];
Ztot  = (R + 1j*Xs) + Ztrans + Z;              % pre-fault loop impedance [ohm]
Ipf   = EA/Ztot;                               % [A]
Vpf   = Z*Ipf;                                 % [V]
fprintf('Ztot = %s\n', pol(Ztot));
fprintf('Ipf  = %s\nVpf  = %s\n', pol(Ipf), pol(Vpf));
Ztp = Ztrans + R + 1j*Xpp;                     % [ohm]
Epp = Vpf + Ztp*Ipf;                           % subtransient emf [V]
fprintf('Ztp  = %s\nE"   = %s\n', pol(Ztp), pol(Epp));
Zpos = Ztp*Z/(Ztp + Z);
Zneg = Zpos;
Z0   = Ztp*(Z + 3*ZN)/(Ztp + Z + 3*ZN);
fprintf('Z+=Z-= %s\nZ0   = %s\n', pol(Zpos), pol(Z0));
Zground = Z0 + 3*Zf;
Zpar    = Zneg*Zground/(Zneg + Zground);
fprintf('Z0+3Zf = %s\nZ- || (Z0+3Zf) = %s\n', pol(Zground), pol(Zpar));
I1 = Vpf/(Zpos + Zpar);
V1 = Vpf - Zpos*I1;
I2 = -V1/Zneg;
I0 = -V1/Zground;
fprintf('V+ = %s\nI+ = %s\nI- = %s\nI0 = %s\n', pol(V1), pol(I1), pol(I2), pol(I0));
If = A*[I0; I1; I2];
If(abs(If) < 1e-9) = 0;                       % clean numerical zeros
fprintf('Ifa=%s\nIfb=%s\nIfc=%s\n', pol(If(1)), pol(If(2)), pol(If(3)));
fprintf('Ig = Ib+Ic = 3I0 = %s ; %s\n', pol(If(2) + If(3)), pol(3*I0));
V0 = V1 + 3*I0*Zf;
Vf = A*[V0; V1; V1];
fprintf('V0 = %s\nVfa=%s\nVfb=%s\nVfc=%s\n', pol(V0), pol(Vf(1)), pol(Vf(2)), pol(Vf(3)));
% ---- PowerTools check ----
r = fault('DLG', Vpf, Z0, Zpos, Zneg, Zf);
fprintf('check |I+|: %.5f | %.5f A\n', abs(I1), abs(r.I012(2)));
fprintf('check |If,b|: %.5f | %.5f A\n', abs(If(2)), abs(r.Iabc(2)));
fprintf('check |Vf,a|: %.5f | %.5f V\n', abs(Vf(1)), abs(r.Vabc(1)));

%% [T5 Fault analysis] 5D Three-phase versus line-to-line, bolted and through Zf, and the sqrt(3)/2 ratio [Review: T5 Practice problem 2]
% Question: same 150 V network. Compare the three-phase and LL fault currents.
clear;
% Try 2: three-phase and line-to-line faults at the same bus
% ---- Givens ----
EA     = 150;       % generator internal voltage [V rms]
R      = 0.5;       % generator resistance [ohm]
Xs     = 8;         % synchronous reactance [ohm]
Xpp    = 1.2;       % subtransient reactance [ohm]
Ztrans = 5;         % line impedance [ohm]
Z      = 15;        % load per phase [ohm]
Zf     = 1;         % fault impedance for the non-bolted cases [ohm]

% ---- Solution (L10 sl.26, 36-39) ----
pol   = @(z) sprintf('%9.4f at %8.3f deg', abs(z), angle(z)*180/pi);
alpha = exp(-1j*2*pi/3);
A     = [1 1 1; 1 alpha alpha^2; 1 alpha^2 alpha];
Vpf   = Z*EA/((R + 1j*Xs) + Ztrans + Z);       % pre-fault voltage at the bus [V]
Ztp   = Ztrans + R + 1j*Xpp;
Zpos  = Ztp*Z/(Ztp + Z);                       % Z+ = Z-
Zneg  = Zpos;
I3f = Vpf/(Zpos + Zf);
fprintf('\n3-phase through Zf: I = %s\n', pol(I3f));
I3b = Vpf/Zpos;
fprintf('3-phase bolted: I = %s\n', pol(I3b));
I1b = Vpf/(Zpos + Zneg);                       % bolted LL
Illb = A*[0; I1b; -I1b];
fprintf('LL bolted: I+ = %s ; Ib = %s ; Ic = %s\n', pol(I1b), pol(Illb(2)), pol(Illb(3)));
fprintf('ratio |Ib,LL|/|I3| = %.5f ; sqrt(3)/2 = %.5f\n', abs(Illb(2))/abs(I3b), sqrt(3)/2);
I1f = Vpf/(Zpos + Zneg + Zf);                  % LL through Zf
Illf = A*[0; I1f; -I1f];
fprintf('LL Zf=%g: Ib = %s\n', Zf, pol(Illf(2)));
% ---- PowerTools check ----
Zbolted = 0;
Z0any   = Ztp;                                   % zero sequence plays no part in 3PH or LL
r3f = fault('3PH', Vpf, Z0any, Zpos, Zneg, Zf);
r3b = fault('3PH', Vpf, Z0any, Zpos, Zneg, Zbolted);
rLb = fault('LL', Vpf, Z0any, Zpos, Zneg, Zbolted);
rLf = fault('LL', Vpf, Z0any, Zpos, Zneg, Zf);
fprintf('check 3-phase through Zf: %.5f | %.5f A\n', abs(I3f), r3f.If);
fprintf('check 3-phase bolted: %.5f | %.5f A\n', abs(I3b), r3b.If);
fprintf('check LL bolted |Ib|: %.5f | %.5f A\n', abs(Illb(2)), rLb.If);
fprintf('check LL through Zf |Ib|: %.5f | %.5f A\n', abs(Illf(2)), rLf.If);

%% [T6 AC power & phasors] 6A Balanced and unbalanced Y-Y with line impedance (HW2 P1, peak phasors): V_O', currents, load voltages, powers [Review: T6 Worked example 1]
% Question: 170 V peak source, line 2 + j3 ohm; (a) balanced load 25 + j15, (b) unbalanced load.
clear;
% HW2 Problem 1: Y-Y circuit with line impedance, node O' voltage method
% Phasors are PEAK values in this problem, so complex power uses a factor 1/2.
% ---- Givens ----
Vph     = 170;                          % peak phase voltage [V]
Ztr     = 2 + 3j;                       % line impedance, same in every phase [ohm]
ZLbal   = [25+15j; 25+15j; 25+15j];     % (a) balanced load per phase [ohm]
ZLunbal = [25+15j; 10+25j; 50+5j];      % (b) unbalanced load per phase [ohm]

% ---- Setup ----
V    = Vph*exp(-1j*2*pi/3*[0; 1; 2]);  % V_A, V_B, V_C at 0, -120, -240 deg
show = @(name, z) fprintf('%-8s = %8.3f /_ %8.2f deg\n', name, abs(z), angle(z)*180/pi);

% ---------- (a) balanced load ----------
Zt  = Ztr + ZLbal;                     % line + load in series, per phase
Y   = 1 ./ Zt;                         % admittances [S]
VOp = sum(V .* Y)/sum(Y);              % node O' voltage (L3 sl.24, Y_N = 0)
Ia  = (V - VOp) .* Y;                  % phase currents [A peak]
fprintf('--- (a) balanced ---\n');
fprintf('|V_O''| = %.2e V (balanced: O'' sits at O)\n', abs(VOp));
show('I_A', Ia(1)); show('I_B', Ia(2)); show('I_C', Ia(3));
fprintf('load angle = %.2f deg (positive -> inductive)\n', angle(ZLbal(1))*180/pi);
VLa = Ia .* ZLbal;                     % voltage across each load impedance
show('V_aO''', VLa(1)); show('V_bO''', VLa(2)); show('V_cO''', VLa(3));

% ---------- (b) unbalanced load ----------
Zt  = Ztr + ZLunbal;
Y   = 1 ./ Zt;
VOp = sum(V .* Y)/sum(Y);
I   = (V - VOp) .* Y;
fprintf('--- (b) unbalanced ---\n');
show('V_O''', VOp);
show('I_A', I(1)); show('I_B', I(2)); show('I_C', I(3));
fprintf('|I_A+I_B+I_C| = %.2e A (KCL, no neutral)\n', abs(sum(I)));
VLb = I .* ZLunbal;
show('V_a-O''', VLb(1)); show('V_b-O''', VLb(2)); show('V_c-O''', VLb(3));

% ---------- (b-iii, iv) power with peak phasors -> factor 1/2 (L2 sl.30) ----------
Pload = 0.5*abs(I).^2 .* real(ZLunbal);   % per-phase load power [W]
Ploss = 0.5*abs(I).^2 * real(Ztr);        % per-phase line loss [W]
Psrc  = real(0.5*V .* conj(I));           % per-phase source power [W]
eta   = sum(Pload)/sum(Psrc);
fprintf('P_load per phase = %s W, total = %.2f W\n', mat2str(Pload', 5), sum(Pload));
fprintf('P_line total     = %.2f W\n', sum(Ploss));
fprintf('P_source total   = %.2f W\n', sum(Psrc));
fprintf('efficiency       = %.2f %%\n', 100*eta);
% ---- PowerTools check (threePhaseYY treats phasors as RMS: halve its powers for peak phasors) ----
y = threePhaseYY(V, Ztr, ZLunbal);
fprintf('check |V_O''|: %.5f | %.5f V\n', abs(VOp), abs(y.VN));
fprintf('check |I_A|: %.5f | %.5f A\n', abs(I(1)), abs(y.I(1)));
fprintf('check P_load: %.4f | %.4f W\n', sum(Pload), 0.5*y.Ptot_load);
fprintf('check efficiency: %.5f | %.5f %%\n', 100*eta, 100*y.eta);

%% [T6 AC power & phasors] 6B Nodal analysis with a Y load, then Y -> Delta conversion and Delta currents (HW2 P2) [Review: T6 Worked example 2]
% Question: unequal line impedances feed a Y load; solve the node voltages, convert the load to
% Delta and confirm the same line currents.
clear;
% HW2 Problem 2: nodal analysis (Y load), then Y -> Delta conversion (peak phasors)
% ---- Givens ----
Vph = 170;                             % peak phase voltage [V]
Ztr = [2+2j; 4+1j; 3+3j];              % line impedances [ohm]
ZY  = [35+5j; 25+6j; 40+9j];           % Y-connected load Z_A, Z_B, Z_C [ohm]

% ---- Setup ----
V  = Vph*exp(-1j*2*pi/3*[0; 1; 2]);    % V_A, V_B, V_C
Yt = 1 ./ Ztr;                         % line admittances [S]
Yl = 1 ./ ZY;                          % load admittances [S]
show = @(name, z) fprintf('%-8s = %8.3f /_ %8.2f deg\n', name, abs(z), angle(z)*180/pi);

% ---- (a) Y load: unknowns x = [Va; Vb; Vc; VO'] w.r.t. O, KCL at a, b, c, O' (L3 sl.49-51) ----
G = [Yt(1)+Yl(1), 0, 0, -Yl(1);
     0, Yt(2)+Yl(2), 0, -Yl(2);
     0, 0, Yt(3)+Yl(3), -Yl(3);
    -Yl(1), -Yl(2), -Yl(3), sum(Yl)];
Is = [V .* Yt; 0];                     % Norton source currents
x  = G \ Is;                           % node voltages
fprintf('--- (a) Y load, nodal analysis ---\n');
show('V_a', x(1)); show('V_b', x(2)); show('V_c', x(3)); show('V_O''', x(4));
VL = x(1:3) - x(4);                    % load voltages (node minus O')
show('V_a-O''', VL(1)); show('V_b-O''', VL(2)); show('V_c-O''', VL(3));
I = VL ./ ZY;                          % phase currents
show('I_A', I(1)); show('I_B', I(2)); show('I_C', I(3));

% ---- (b) Y -> Delta (L3 sl.20) ----
fprintf('--- (b) equivalent Delta load ---\n');
Nsum = ZY(1)*ZY(2) + ZY(2)*ZY(3) + ZY(3)*ZY(1);   % common numerator
Zab = Nsum/ZY(3);
Zbc = Nsum/ZY(1);
Zca = Nsum/ZY(2);
fprintf('Zab = %.3f %+.3fj, Zbc = %.3f %+.3fj, Zca = %.3f %+.3fj ohm\n', ...
        real(Zab), imag(Zab), real(Zbc), imag(Zbc), real(Zca), imag(Zca));
Yab = 1/Zab;
Ybc = 1/Zbc;
Yca = 1/Zca;
GD = [Yt(1)+Yab+Yca, -Yab, -Yca;       % no O' node any more
      -Yab, Yt(2)+Yab+Ybc, -Ybc;
      -Yca, -Ybc, Yt(3)+Ybc+Yca];
xd = GD \ (V .* Yt);
show('V_a', xd(1)); show('V_b', xd(2)); show('V_c', xd(3));
fprintf('max |V_node(Y) - V_node(Delta)| = %.1e V\n', max(abs(xd - x(1:3))));

% ---- (c) Delta branch currents and phase currents ----
fprintf('--- (c) Delta currents ---\n');
Iab = (xd(1) - xd(2))/Zab;
Ibc = (xd(2) - xd(3))/Zbc;
Ica = (xd(3) - xd(1))/Zca;
show('I_ab', Iab); show('I_bc', Ibc); show('I_ca', Ica);
Iph = [Iab - Ica; Ibc - Iab; Ica - Ibc];   % KCL at corners a, b, c
show('I_A', Iph(1)); show('I_B', Iph(2)); show('I_C', Iph(3));
fprintf('max |I_phase(Delta) - I_phase(Y)| = %.1e A\n', max(abs(Iph - I)));
% ---- PowerTools check ----
srcNeutral = 0;                                  % source neutral O is the reference (ground)
loadNode   = 4;                                  % load star point O'
br = [1 srcNeutral Ztr(1); 2 srcNeutral Ztr(2); 3 srcNeutral Ztr(3); ...
      1 loadNode ZY(1); 2 loadNode ZY(2); 3 loadNode ZY(3)];
xT = nodal(br, [V./Ztr; 0]);                     % Norton sources V/Ztr injected at a, b, c
[ZabT, ZbcT, ZcaT] = y2d(ZY(1), ZY(2), ZY(3));
fprintf('check |V_O''|: %.5f | %.5f V\n', abs(x(4)), abs(xT(4)));
fprintf('check |Zab|: %.5f | %.5f ohm\n', abs(Zab), abs(ZabT));
fprintf('check |Zca|: %.5f | %.5f ohm\n', abs(Zca), abs(ZcaT));

%% [T6 AC power & phasors] 6C Power factor correction (single phase): S1, Q1, Q2, Qc, capacitance, current before and after [Review: T6 Practice problem 1]
% Question: 50 kW at 0.75 lag on 480 V, corrected to 0.95 lag with a parallel capacitor.
clear;
% Power factor correction with a parallel capacitor (single phase, RMS values)
% ---- Givens ----
V   = 480;          % load voltage [V rms]
f   = 60;           % frequency [Hz]
P   = 50e3;         % load real power [W]
pf1 = 0.75;         % original power factor, lagging (inductive)
pf2 = 0.95;         % target power factor, still lagging

% ---- Solution (L2 sl.65, 69, 71) ----
w    = 2*pi*f;                     % [rad/s]
phi1 = acos(pf1);                  % original PF angle [rad]
S1   = P/pf1;                      % apparent power before [VA]
Q1   = P*tan(phi1);                % reactive power before [var]
phi2 = acos(pf2);                  % target PF angle [rad]
Q2   = P*tan(phi2);                % reactive power wanted after [var]
Qc   = Q1 - Q2;                    % capacitor must supply [var]
C    = Qc/(w*V^2);                 % Qc = w C V^2 -> C [F]
I1   = S1/V;                       % line current before [A rms]
S2   = P/pf2;                      % apparent power after [VA]
I2   = S2/V;                       % line current after [A rms]
fprintf('phi1 = %.2f deg, S1 = %.2f kVA, Q1 = %.2f kvar\n', phi1*180/pi, S1/1e3, Q1/1e3);
fprintf('Q2 = %.2f kvar (at pf %.2f)\n', Q2/1e3, pf2);
fprintf('Qc = %.2f kvar\n', Qc/1e3);
fprintf('C  = %.1f uF\n', C*1e6);
fprintf('I before = %.2f A, I after = %.2f A, reduction = %.1f %%\n', I1, I2, 100*(1 - I2/I1));
% Check: complex power after adding the capacitor
Sc   = -1j*Qc;                     % capacitor delivers vars (negative Q absorbed)
Snew = P + 1j*Q1 + Sc;
fprintf('check: new pf = %.4f lagging\n', P/abs(Snew));
% ---- PowerTools check ----
r = pfCorrect(P, pf1, pf2, V, f);
fprintf('check Qc: %.4f | %.4f kvar\n', Qc/1e3, r.Qc/1e3);
fprintf('check C: %.4f | %.4f uF\n', C*1e6, r.C*1e6);
fprintf('check I after: %.4f | %.4f A\n', I2, r.Inew);

%% [T6 AC power & phasors] 6D Unbalanced Y-Y, no neutral, two-wattmeter check (peak phasors) [Review: T6 Practice problem 2]
% Question: 170 V peak, line 1 + j1 ohm, loads 20 + j10, 15, 10 - j5 ohm. Find V_O', the currents,
% the load power, the two wattmeter readings and the efficiency.
clear;
% Unbalanced Y-Y, no neutral, with line impedance; two-wattmeter check (peak phasors)
% ---- Givens ----
Vph = 170;                             % peak phase voltage [V]
Ztr = 1 + 1j;                          % line impedance, each phase [ohm]
ZL  = [20+10j; 15; 10-5j];             % Z_A (inductive), Z_B (resistive), Z_C (capacitive) [ohm]

% ---- Solution (L3 sl.24, 28, 41, 46) ----
V   = Vph*exp(-1j*2*pi/3*[0; 1; 2]);  % V_A, V_B, V_C (peak)
Y   = 1 ./ (Ztr + ZL);                 % line + load per phase [S]
VOp = sum(V .* Y)/sum(Y);              % node O' voltage (Y_N = 0)
I   = (V - VOp) .* Y;                  % phase currents [A peak]
show = @(name, z) fprintf('%-8s = %8.3f /_ %8.2f deg\n', name, abs(z), angle(z)*180/pi);
show('V_O''', VOp);
show('I_A', I(1)); show('I_B', I(2)); show('I_C', I(3));
Pload = sum(0.5*abs(I).^2 .* real(ZL));
fprintf('P_load = %.2f W\n', Pload);
W1 = real(0.5*(V(1) - V(3))*conj(I(1)));   % meter 1: V_AC and I_A
W2 = real(0.5*(V(2) - V(3))*conj(I(2)));   % meter 2: V_BC and I_B
fprintf('W1 = %.2f W, W2 = %.2f W, W1 + W2 = %.2f W\n', W1, W2, W1 + W2);
Psrc  = sum(real(0.5*V .* conj(I)));
Pline = sum(0.5*abs(I).^2)*real(Ztr);
eta   = Pload/Psrc;
fprintf('P_source = %.2f W, P_line = %.2f W, P_load + P_line = %.2f W\n', Psrc, Pline, Pload + Pline);
fprintf('efficiency = %.2f %%\n', 100*eta);
% ---- PowerTools check (peak phasors: halve the RMS-based tool powers) ----
y  = threePhaseYY(V, Ztr, ZL);
tw = twoWattmeter(V, I);
fprintf('check |V_O''|: %.5f | %.5f V\n', abs(VOp), abs(y.VN));
fprintf('check P_load: %.4f | %.4f W\n', Pload, 0.5*y.Ptot_load);
fprintf('check W1: %.4f | %.4f W\n', W1, 0.5*tw.W1);
fprintf('check W2: %.4f | %.4f W\n', W2, 0.5*tw.W2);

%% [T6 AC power & phasors] 6E  Complex power, power factor and current from V and I (or from P and pf)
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

%% [T6 AC power & phasors] 6F  Two-wattmeter readings and the Y <-> Delta equivalent load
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

%% [T7 Transmission efficiency] 7A Load power, source power, line loss and efficiency of an unbalanced Y-Y line (HW2 P1b, peak phasors) [Review: T7 Worked example 1]
% Question: same circuit as Topic 6 Worked example 1 (b). Compute the power from the load side and
% from the source side, the line loss and the efficiency.
clear;
% HW2 Problem 1b (iii, iv): load power, source power, efficiency (unbalanced Y-Y, peak phasors)
% ---- Givens ----
Vph = 170;                             % peak phase voltage [V]
Ztr = 2 + 3j;                          % line impedance [ohm]
ZL  = [25+15j; 10+25j; 50+5j];         % load per phase [ohm]

% ---- Solution ----
V   = Vph*exp(-1j*2*pi/3*[0; 1; 2]);  % V_A, V_B, V_C (peak)
Y   = 1 ./ (Ztr + ZL);
VOp = sum(V .* Y)/sum(Y);              % node O' voltage (L3 sl.24)
I   = (V - VOp) .* Y;                  % phase currents [A peak]
Pl  = 0.5*abs(I).^2 .* real(ZL);       % load view: P = (1/2)|I|^2 Re{Z} [W]
Ps  = real(0.5*V .* conj(I));          % source view: P = Re{(1/2) V I*} [W]
Pt  = 0.5*abs(I).^2*real(Ztr);         % line loss [W]
eta = sum(Pl)/sum(Ps);
fprintf('P_load   (A,B,C) = %7.2f %7.2f %7.2f W,  total %.2f W\n', Pl, sum(Pl));
fprintf('P_source (A,B,C) = %7.2f %7.2f %7.2f W,  total %.2f W\n', Ps, sum(Ps));
fprintf('P_line   (A,B,C) = %7.2f %7.2f %7.2f W,  total %.2f W\n', Pt, sum(Pt));
fprintf('P_source - P_load - P_line = %.2e W\n', sum(Ps) - sum(Pl) - sum(Pt));
fprintf('efficiency = %.2f %%\n', 100*eta);
% ---- PowerTools check (peak phasors: halve the RMS-based tool powers) ----
y = threePhaseYY(V, Ztr, ZL);
fprintf('check P_load: %.4f | %.4f W\n', sum(Pl), 0.5*y.Ptot_load);
fprintf('check P_line: %.4f | %.4f W\n', sum(Pt), 0.5*y.Ploss);
fprintf('check efficiency: %.5f | %.5f %%\n', 100*eta, 100*y.eta);

%% [T7 Transmission efficiency] 7B Loss and efficiency of a 2-port network (HW4 Q3c-iv), with and without the generator resistance [Review: T7 Worked example 2]
% Question: the HW4 Q3 network. Find the power into bus 1, the load powers, the loss and efficiency.
clear;
% HW4 Q3c-iv: transmission loss and efficiency of the 2-port network (RMS phasors)
% ---- Givens ----
f    = 60;              % frequency [Hz]
E0   = 225;             % generator EMF [V rms]
Rg   = 0.3;             % generator resistance [ohm]
Lg   = 50e-3;           % generator inductance [H]
a    = 0.1;             % ideal transformer N1/N2
R    = 0.534e-3;        % line resistance [ohm/m]
L    = 0.905e-6;        % line inductance [H/m]
C    = 13.56e-12;       % line capacitance [F/m]
len1 = 100e3;           % branch 1 line length [m]
len2 = 5e3;             % branch 2 line length [m]
Z3   = 4000 + 1000j;    % load 3, end of branch 1 [ohm]
Z5   = 10 + 3j;         % load 5, end of branch 2 [ohm]

% ---- Solution ----
w   = 2*pi*f;
Zg  = Rg + 1j*w*Lg;                            % [ohm]
z   = R + 1j*w*L;                              % series impedance per metre
y   = 1j*w*C;                                  % shunt admittance per metre
Z0  = sqrt(z/y);
gam = sqrt(z*y);
line  = @(d) [cosh(gam*d), Z0*sinh(gam*d); sinh(gam*d)/Z0, cosh(gam*d)];   % line ABCD (L8 sl.10)
shunt = @(Z) [1 0; 1/Z 1];                     % shunt element
M1 = [a 0; 0 1/a];                             % ideal transformer
B1 = M1*line(len1)*shunt(Z3);                  % branch 1
B2 = line(len2)*shunt(Z5);                     % branch 2
Zin1  = B1(1,1)/B1(2,1);                       % input impedance = A/C (open far end)
Zin2  = B2(1,1)/B2(2,1);
Zload = Zin1*Zin2/(Zin1 + Zin2);               % both branches in parallel at bus 1
Igen  = E0/(Zg + Zload);                       % generator current [A]
V1    = Zload*Igen;                            % bus 1 voltage [V]
Pin   = real(V1*conj(Igen));                   % power into the network at bus 1 [W]
% Step back to the load buses: [V_end; I_end] = M \ [V_start; I_start]
x3 = (M1*line(len1)) \ [V1; V1/Zin1];          % [V3; I3]
V3 = x3(1);
P3 = real(V3*conj(V3/Z3));
x4 = line(len2) \ [V1; V1/Zin2];               % [V4; I5]
V4 = x4(1);
P5 = real(V4*conj(V4/Z5));
Pout  = P3 + P5;
Ploss = Pin - Pout;
Pgen  = real(E0*conj(Igen));                   % includes the generator resistance loss
fprintf('P_bus1 = %.2f W, P3 = %.2f W, P5 = %.2f W\n', Pin, P3, P5);
fprintf('P_out = %.2f W, P_loss = %.2f W\n', Pout, Ploss);
fprintf('efficiency (bus 1 -> loads) = %.2f %%\n', 100*Pout/Pin);
fprintf('including generator resistance: P_gen = %.2f W, efficiency = %.2f %%\n', Pgen, 100*Pout/Pgen);
% ---- PowerTools check ----
Mb1 = abcdXfmr(a)*abcdLine(R, L, C, 0, len1, f);
Mb2 = abcdLine(R, L, C, 0, len2, f);
Zin1T = zin(Mb1*abcdShunt(Z3), Inf);
[V3T, I3T] = abcdRecv(Mb1, V1, V1/Zin1T);
P3T = abs(V3T)^2*real(1/Z3);
fprintf('check |Zin1|: %.5f | %.5f ohm\n', abs(Zin1), abs(Zin1T));
fprintf('check P3: %.4f | %.4f W\n', P3, P3T);

%% [T7 Transmission efficiency] 7C Same power at two line voltages (138 kV vs 345 kV), loss ratio, power-factor correction [Review: T7 Practice problem]
% Question: 100 MW at 0.9 pf over 12 ohm per phase.
clear;
% Three-phase transmission: same delivered power at two line voltages (RMS values)
% ---- Givens ----
P   = 100e6;        % delivered three-phase power [W]
pf  = 0.90;         % load power factor, lagging
R   = 12;           % line resistance per phase [ohm] (0.08 ohm/km x 150 km)
VL1 = 138e3;        % line-to-line voltage, case 1 [V]
VL2 = 345e3;        % line-to-line voltage, case 2 [V]
pf3 = 0.98;         % twist: corrected power factor at VL1

% ---- Solution ----
I1   = P/(sqrt(3)*VL1*pf);                     % line current, case 1 [A rms]
Pl1  = 3*I1^2*R;                               % total loss, 3 conductors [W] (L1 sl.44-45)
eta1 = P/(P + Pl1);
I2   = P/(sqrt(3)*VL2*pf);
Pl2  = 3*I2^2*R;
eta2 = P/(P + Pl2);
fprintf('%.0f kV: I = %.1f A, loss = %.3f MW (%.3f MW per phase), eta = %.2f %%\n', VL1/1e3, I1, Pl1/1e6, Pl1/3e6, 100*eta1);
fprintf('%.0f kV: I = %.1f A, loss = %.3f MW, eta = %.2f %%\n', VL2/1e3, I2, Pl2/1e6, 100*eta2);
fprintf('loss ratio = %.3f, (VL2/VL1)^2 = %.3f\n', Pl1/Pl2, (VL2/VL1)^2);
% Twist: raise the power factor at VL1 with capacitors at the load end
I3   = P/(sqrt(3)*VL1*pf3);
Pl3  = 3*I3^2*R;
eta3 = P/(P + Pl3);
fprintf('%.0f kV, pf %.2f: I = %.1f A, loss = %.3f MW, eta = %.2f %%, loss saved = %.1f %%\n', ...
        VL1/1e3, pf3, I3, Pl3/1e6, 100*eta3, 100*(1 - Pl3/Pl1));
% ---- PowerTools check ----
conn = '3ph';
q1 = lineLoss(P, VL1, R, pf, conn);
q2 = lineLoss(P, VL2, R, pf, conn);
q3 = lineLoss(P, VL1, R, pf3, conn);
fprintf('check loss at VL1: %.5f | %.5f MW\n', Pl1/1e6, q1.Ploss/1e6);
fprintf('check loss at VL2: %.5f | %.5f MW\n', Pl2/1e6, q2.Ploss/1e6);
fprintf('check loss at pf3: %.5f | %.5f MW\n', Pl3/1e6, q3.Ploss/1e6);
fprintf('check efficiency at VL1: %.5f | %.5f %%\n', 100*eta1, 100*q1.eta);

%% [T7 Transmission efficiency] 7D  DC / single-phase line: loss and efficiency at different load voltages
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

%% [T7 Transmission efficiency] 7E  Minimum efficiency -> maximum line resistance -> maximum copper cable length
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

%% [T8 Thermodynamic efficiency] 8A 500 MW steam plant, Rankine cycle A (BTU units): cycle and plant efficiency, fuel, heat rate, steam flow, Carnot [Review: T8 Worked example 1]
% Question: Table 2.1 cycle A, boiler 0.88, generator 0.985, 500 MW out.
clear;
% Steam plant chain: Rankine cycle A (L1 sl.28) x boiler x generator
% ---- Givens ----
h1         = 1457.5;    % turbine inlet enthalpy [BTU/lbm] (Table 2.1, cycle A)
h2         = 852.52;    % turbine exhaust enthalpy [BTU/lbm]
w_pump     = 7.46;      % pump work h4 - h3 [BTU/lbm]
q_in       = 1380.31;   % heat added h1 - h4 [BTU/lbm]
eta_boiler = 0.88;      % fuel heat -> steam heat
eta_gen    = 0.985;     % shaft work -> electricity
P_elec     = 500e6;     % net electrical output [W]
TsteamF    = 1000;      % steam temperature [F]
TcondC     = 39;        % condenser temperature [C]

% ---- Unit conversions (L1 sl.11: 1 quad = 1e15 BTU = 293.07 TWh) ----
Wh_per_BTU  = 293.07e12/1e15;                  % 0.29307 Wh per BTU
J_per_BTU   = Wh_per_BTU*3600;                 % 1055.05 J per BTU
BTU_per_kWh = 1000/Wh_per_BTU;                 % 3412 BTU per kWh
fprintf('1 BTU = %.5f Wh = %.2f J;  1 kWh = %.1f BTU\n', Wh_per_BTU, J_per_BTU, BTU_per_kWh);

% ---- Rankine cycle (L1 sl.26-28) ----
w_turb    = h1 - h2;                           % turbine work [BTU/lbm]
w_net     = w_turb - w_pump;                   % net work [BTU/lbm]
eta_cycle = w_net/q_in;
fprintf('w_turb = %.2f, w_net = %.2f BTU/lbm, eta_Rankine = %.2f %%\n', w_turb, w_net, 100*eta_cycle);

% ---- Plant stages ----
eta_plant = eta_boiler*eta_cycle*eta_gen;
P_fuel    = P_elec/eta_plant;                  % fuel heat input rate [W]
heat_rate = BTU_per_kWh/eta_plant;             % BTU of fuel per kWh of electricity
fprintf('overall efficiency = %.2f %%\n', 100*eta_plant);
fprintf('fuel heat input = %.1f MW = %.3e BTU/hr\n', P_fuel/1e6, P_fuel*3600/J_per_BTU);
fprintf('fuel energy per day = %.3e kWh = %.3e BTU\n', P_fuel*24/1000, P_fuel*24*3600/J_per_BTU);
fprintf('heat rate = %.0f BTU of fuel per kWh of electricity\n', heat_rate);
P_shaft = P_elec/eta_gen;                      % turbine-generator shaft power [W]
mdot    = P_shaft/(w_net*J_per_BTU);           % steam flow [lbm/s]
fprintf('shaft power = %.1f MW, steam flow = %.1f lbm/s\n', P_shaft/1e6, mdot);
Q_steam = mdot*q_in*J_per_BTU;                 % heat delivered to steam [W]
fprintf('heat into steam = %.1f MW; Q_steam/eta_boiler = %.1f MW (matches fuel)\n', Q_steam/1e6, Q_steam/eta_boiler/1e6);

% ---- Carnot bound between steam and condenser (L1 sl.19) ----
TH = (TsteamF - 32)*5/9 + 273.15;              % [K]
TC = TcondC + 273.15;                          % [K]
eta_carnot = (TH - TC)/TH;
fprintf('TH = %.2f K, TC = %.2f K, Carnot = %.2f %%, Rankine/Carnot = %.2f\n', TH, TC, 100*eta_carnot, eta_cycle/eta_carnot);
fprintf('waste heat to condenser etc = %.1f MW\n', (P_fuel - P_elec)/1e6);
% ---- PowerTools check ----
h4 = h1 - q_in;                                  % pump outlet (q_in = h1 - h4)
h3 = h4 - w_pump;                                % condenser outlet (w_pump = h4 - h3)
rk = rankine(h1, h2, h3, h4);
fprintf('check Rankine eta: %.6f | %.6f\n', eta_cycle, rk.eta);
fprintf('check Carnot: %.6f | %.6f\n', eta_carnot, carnot(TH, TC));

%% [T8 Thermodynamic efficiency] 8B Power of a 4-stroke Otto engine, plus Carnot checks in kelvin and Celsius [Review: T8 Worked example 2]
% Question: r = 9, QH = 2500 J per cycle, 3000 rpm. Find efficiency, power, hp and torque.
clear;
% 4-stroke Otto engine: efficiency, power, torque, horsepower (L1 sl.16, 19, 30)
% ---- Givens ----
r      = 9;         % compression ratio
gam    = 1.4;       % heat capacity ratio of air
QH     = 2500;      % heat absorbed per thermodynamic cycle [J]
n      = 3000;      % engine speed [rpm]
kappa  = 2;         % revolutions per thermodynamic cycle (4-stroke)
TH_K   = 2300;      % Carnot check: hot reservoir [K] (L1 sl.19)
TC_K   = 293;       % Carnot check: cold reservoir [K]
TH_C   = 540;       % second check: hot side [C]
TC_C   = 30;        % second check: cold side [C]
W_per_hp = 745.7;   % watts per horsepower

% ---- Solution ----
eta   = 1 - 1/r^(gam - 1);                     % Otto efficiency (L1 sl.16)
W     = eta*QH;                                % work per cycle [J]
dt    = kappa*60/n;                            % time per thermodynamic cycle [s]
P     = W/dt;                                  % mechanical power [W]
hp    = P/W_per_hp;                            % horsepower
Omega = n*pi/30;                               % shaft speed [rad/s]
tau   = P/Omega;                               % torque [N m]
fprintf('eta = %.4f, W = %.1f J, dt = %.3f s\n', eta, W, dt);
fprintf('P = %.2f kW = %.1f hp, torque = %.1f N m\n', P/1e3, hp, tau);
fprintf('fuel heat rate = %.2f kW; heat rejected = %.2f kW\n', QH/dt/1e3, (QH - W)/dt/1e3);
etaCarnotK = (TH_K - TC_K)/TH_K;               % kelvin inputs
fprintf('Carnot(%g K, %g K) = %.2f %%  (slide 19 prints 68.5 %%)\n', TH_K, TC_K, 100*etaCarnotK);
TH2 = TH_C + 273.15;                           % convert C -> K first
TC2 = TC_C + 273.15;
fprintf('Carnot(%g C, %g C) = %.2f %%\n', TH_C, TC_C, 100*(1 - TC2/TH2));
fprintf('Carnot with C used as K by mistake = %.2f %%\n', 100*(1 - TC_C/TH_C));
% ---- PowerTools check ----
unitC = 'C';
fprintf('check Otto eta: %.6f | %.6f\n', eta, otto(r, gam));
fprintf('check Carnot K: %.6f | %.6f\n', etaCarnotK, carnot(TH_K, TC_K));
fprintf('check Carnot C: %.6f | %.6f\n', 1 - TC2/TH2, carnot(TH_C, TC_C, unitC));

%% [T8 Thermodynamic efficiency] 8C Rankine cycle C plant (300 MW): cycle and plant efficiency, fuel and waste heat, heat rate, steam flow, Carnot [Review: T8 Practice problem]
% Question: 1000 psia cycle C, boiler 0.90, generator 0.98, 300 MW out.
clear;
% Steam plant with Rankine cycle C (1000 psia, 668.11 F saturated; L1 sl.28)
% ---- Givens ----
h1      = 1303.1;    % turbine inlet enthalpy [BTU/lbm]
h2      = 834.44;    % turbine exhaust enthalpy [BTU/lbm]
w_pump  = 2.98;      % pump work [BTU/lbm]
q_in    = 1230.39;   % heat added [BTU/lbm]
eta_b   = 0.90;      % boiler efficiency
eta_g   = 0.98;      % generator efficiency
P_elec  = 300e6;     % electrical output [W]
TsteamF = 668.11;    % steam temperature [F]
TcondC  = 39;        % condenser temperature [C]

% ---- Solution ----
Wh_per_BTU = 293.07e12/1e15;                   % L1 sl.11 conversion
J_per_BTU  = Wh_per_BTU*3600;
w_net      = (h1 - h2) - w_pump;               % [BTU/lbm]
eta_cycle  = w_net/q_in;
eta_plant  = eta_b*eta_cycle*eta_g;
P_fuel     = P_elec/eta_plant;                 % [W]
heat_rate  = 1000/Wh_per_BTU/eta_plant;        % BTU per kWh of electricity
mdot       = (P_elec/eta_g)/(w_net*J_per_BTU); % steam flow [lbm/s]
TH = (TsteamF - 32)*5/9 + 273.15;              % [K]
TC = TcondC + 273.15;                          % [K]
eta_carnot = 1 - TC/TH;
fprintf('w_net = %.2f BTU/lbm, eta_cycle = %.2f %%\n', w_net, 100*eta_cycle);
fprintf('eta_plant = %.2f %%\n', 100*eta_plant);
fprintf('fuel heat = %.1f MW, waste heat = %.1f MW\n', P_fuel/1e6, (P_fuel - P_elec)/1e6);
fprintf('heat rate = %.0f BTU/kWh\n', heat_rate);
fprintf('steam flow = %.1f lbm/s\n', mdot);
fprintf('TH = %.2f K, TC = %.2f K, Carnot = %.2f %%\n', TH, TC, 100*eta_carnot);
fprintf('fuel per hour = %.3e BTU\n', P_fuel*3600/J_per_BTU);
% ---- PowerTools check ----
h4 = h1 - q_in;
h3 = h4 - w_pump;
rk = rankine(h1, h2, h3, h4);
fprintf('check Rankine eta: %.6f | %.6f\n', eta_cycle, rk.eta);
fprintf('check Carnot: %.6f | %.6f\n', eta_carnot, carnot(TH, TC));

%% [T8 Thermodynamic efficiency] 8D  Rankine steam plant: cycle and plant efficiency, fuel heat, heat rate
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

%% [T8 Thermodynamic efficiency] 8E  Brayton (gas turbine) efficiency from the pressure ratio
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

%% [T9 Single-line diagrams] 9A Draw the SLD of HW4 Q4a as data: buses, what sits on each, bus types, scheduled powers, Y-bus pattern [Review: T9 Worked example 1]
% Question: G1 (Y grounded) and load Z1 on bus 1; T1 to bus 2; 40 km line to the zig-zag T3
% (bus 3); T3 secondary is bus 4 with the 40 kW + j20 kvar load; G2 on bus 5; Y-Y T2 to bus 6;
% 20 km line from bus 6 to bus 4. List the buses, their types and which Y-bus entries are nonzero.
clear;
% ---- Givens: the diagram as data ----
%            name       kind        bus A  bus B (0 = connects to one bus only)
elements = {'G1',      'generator',  1,     0;
            'Z1',      'load',       1,     0;
            'T1',      'xfmr',       1,     2;
            'Line1',   'line',       2,     3;
            'T3',      'xfmr',       3,     4;
            'Load4',   'load',       4,     0;
            'G2',      'generator',  5,     0;
            'T2',      'xfmr',       5,     6;
            'Line2',   'line',       6,     4};
Pload4 = 40e3;      % load on bus 4 [W]
Qload4 = 20e3;      % load on bus 4 [var]
loadBus = 4;        % bus that carries Pload4 + jQload4
% ---- Solution ----
busA  = cell2mat(elements(:,3));
busB  = cell2mat(elements(:,4));
nBus  = max([busA; busB]);                       % every transformer side / line end is a bus (L9 sl.6)
kinds = elements(:,2);
genBuses = busA(strcmp(kinds, 'generator'));
slack    = genBuses(1);                          % one slack bus, on a generator (L9 sl.8, 31)
pvBuses  = genBuses(2:end);                      % other generator buses: voltage controlled
types    = 3*ones(1, nBus);                      % 3 = PQ (load) by default
types(slack)   = 1;
types(pvBuses) = 2;
Psch = zeros(1, nBus);
Qsch = zeros(1, nBus);
Psch(loadBus) = -Pload4;                         % power leaving the bus is negative (L9 sl.29-31)
Qsch(loadBus) = -Qload4;
isBranch = busB > 0;                             % series elements join two buses (L9 sl.32-35)
pairs = sort([busA(isBranch) busB(isBranch)], 2);
nOffDiag = size(unique(pairs, 'rows'), 1);       % nonzero Y(i,k) pairs above the diagonal
typeName = {'slack', 'PV', 'PQ'};
for k = 1:nBus
  onBus = elements(busA == k | busB == k, 1)';
  fprintf('bus %d (%s): %s\n', k, typeName{types(k)}, strjoin(onBus, ', '));
end
fprintf('scheduled at bus %d: P = %.0f W, Q = %.0f var; nonzero off-diagonal Y pairs = %d\n', loadBus, Psch(loadBus), Qsch(loadBus), nOffDiag);
% ---- PowerTools check: build Y from the branch list (values unknown, so a placeholder impedance) ----
Zplaceholder = 1j;
br = [pairs, Zplaceholder*ones(size(pairs, 1), 1)];
Y  = ybus(br, nBus);
fprintf('check number of buses: %d | %d\n', nBus, size(Y, 1));
fprintf('check nonzero off-diagonal pairs: %d | %d\n', nOffDiag, nnz(triu(Y, 1)));

%% [T9 Single-line diagrams] 9B From the drawn branches to the Y-bus (HW4 Q4b system): exact long-line pi for each line [Review: T9 Worked example 2]
% Question: lines of 100, 50 and 10 km (R, L, C per metre) and a load at bus 4. Build the Y-bus.
clear;
% Y-bus of HW4 Q4b system (Fig. 5) from its branch list, exact long-line pi
% ---- Givens ----
f      = 60;                    % frequency [Hz]
R      = 0.3e-3;                % line resistance [ohm/m]
L      = 1e-6;                  % line inductance [H/m]
C      = 20e-12;                % line capacitance [F/m]
G      = 0;                     % line conductance [S/m]
from   = [1 2 2];               % branch list: from bus
to     = [2 3 4];               % branch list: to bus
len    = [100e3 50e3 10e3];     % branch lengths [m]
Z4load = 800 + 400j;            % load at bus 4, a shunt to neutral [ohm]
N      = 4;                     % number of buses

% ---- Solution (L9 sl.32-35) ----
w   = 2*pi*f;
gam = sqrt((G + 1j*w*C)*(R + 1j*w*L));        % propagation constant [1/m]
Z0  = sqrt((R + 1j*w*L)/(G + 1j*w*C));        % characteristic impedance [ohm]
Y   = zeros(N, N);
for m = 1:numel(from)
  A   = cosh(gam*len(m));
  B   = Z0*sinh(gam*len(m));      % series impedance of the exact pi
  ysh = (A - 1)/B;                % shunt admittance at EACH end
  y   = 1/B;                      % series admittance
  i = from(m);
  k = to(m);
  Y(i,i) = Y(i,i) + y + ysh;
  Y(k,k) = Y(k,k) + y + ysh;
  Y(i,k) = Y(i,k) - y;
  Y(k,i) = Y(k,i) - y;
end
Y(4,4) = Y(4,4) + 1/Z4load;       % shunt load: diagonal only
fprintf('Y-bus entries (S), rows = buses 1..4:\n');
for r = 1:N
  for c = 1:N
    fprintf('Y(%d,%d) = %9.6f %+9.6fj\n', r, c, real(Y(r,c)), imag(Y(r,c)));
  end
end
fprintf('|Y22| = %.6f S at %.3f deg\n', abs(Y(2,2)), angle(Y(2,2))*180/pi);
% ---- PowerTools check: [from to Zseries Ycharging_total] with Zseries = B, Ych = 2(A-1)/B ----
brT = zeros(numel(from) + 1, 4);
for m = 1:numel(from)
  M = abcdLine(R, L, C, G, len(m), f);
  brT(m,:) = [from(m), to(m), M(1,2), 2*(M(1,1) - 1)/M(1,2)];
end
brT(end,:) = [4, 0, Z4load, 0];
YT = ybus(brT, N);
fprintf('check |Y22|: %.7f | %.7f S\n', abs(Y(2,2)), abs(YT(2,2)));
fprintf('check |Y44|: %.7f | %.7f S\n', abs(Y(4,4)), abs(YT(4,4)));

%% [T9 Single-line diagrams] 9C Read a four-bus system, then build its Y-bus (line charging and a capacitor bank) [Review: T9 Practice problem]
% Question: four buses, four branches (one with charging) and a capacitor bank on bus 4.
clear;
% Y-bus of a 4-bus per-unit system from its branch list
% ---- Givens ----
%        from to  z (pu)        total line charging b (pu)
br = [1 2 0.02+0.06j 0;
      1 3 0.08+0.24j 0;
      2 3 0.06+0.18j 0.06j;
      3 4 0.04+0.12j 0];
capBus = 4;                       % bus with a capacitor bank
Ycap   = 0.2j;                    % capacitor bank admittance [pu]
N      = 4;                       % number of buses

% ---- Solution (L9 sl.32-35) ----
Y = zeros(N);
for m = 1:size(br, 1)
  i   = br(m,1);
  k   = br(m,2);
  y   = 1/br(m,3);                % series admittance of the branch
  ysh = br(m,4)/2;                % half of the charging at EACH end
  Y(i,i) = Y(i,i) + y + ysh;
  Y(k,k) = Y(k,k) + y + ysh;
  Y(i,k) = Y(i,k) - y;
  Y(k,i) = Y(k,i) - y;
end
Y(capBus,capBus) = Y(capBus,capBus) + Ycap;   % shunt element: diagonal only
for r = 1:N
  for c = r:N
    fprintf('Y(%d,%d) = %8.4f %+8.4fj\n', r, c, real(Y(r,c)), imag(Y(r,c)));
  end
end
fprintf('|Y33| = %.4f pu at %.3f deg\n', abs(Y(3,3)), angle(Y(3,3))*180/pi);
fprintf('nonzero off-diagonal pairs: %d\n', nnz(triu(Y, 1)));
% ---- PowerTools check ----
YT = ybus([br; capBus 0 1/Ycap 0], N);           % a shunt is a branch to bus 0 (ground)
fprintf('check Y33 real: %.6f | %.6f\n', real(Y(3,3)), real(YT(3,3)));
fprintf('check Y33 imag: %.6f | %.6f\n', imag(Y(3,3)), imag(YT(3,3)));
fprintf('check Y44 imag: %.6f | %.6f\n', imag(Y(4,4)), imag(YT(4,4)));

%% [T9 Single-line diagrams] 9D  Bus types, scheduled net power, power-flow solution (Gauss-Seidel by hand, Newton-Raphson check)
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

%% [T9b Power flow] 9E Newton-Raphson power flow (HW4 Q4b): Jacobian entries, bus voltages, slack power, overall and branch efficiency [Review: T9 Worked example 3]
% Question: the HW4 Fig. 5 system with a 25 kV slack, an 800 kW + j50 kvar scheduled load on bus 3 and
% Z4 = 800 + j400 ohm on bus 4. Solve the voltages, slack power and efficiencies (set V1 = 15e3 to compare).
clear;
% Newton-Raphson power flow of the HW4 Q4b system (Fig. 5), per phase
% ---- Givens ----
f      = 60;                    % frequency [Hz]
R      = 0.3e-3;                % line resistance [ohm/m]
L      = 1e-6;                  % line inductance [H/m]
C      = 20e-12;                % line capacitance [F/m]
G      = 0;                     % line conductance [S/m]
from   = [1 2 2];               % branch list: from bus
to     = [2 3 4];               % branch list: to bus
len    = [100e3 50e3 10e3];     % branch lengths [m]
Z4load = 800 + 400j;            % impedance load on bus 4 [ohm]
S3load = 800e3 + 50e3j;         % scheduled load on bus 3 [W + j var]
V1     = 25e3;                  % slack voltage, angle 0 [V rms per phase]
tol    = 1e-6;                  % mismatch tolerance [W or var]
N      = 4;                     % number of buses

% ---- Y-bus with the exact long-line pi (L9 sl.32, L8 sl.10) ----
w   = 2*pi*f;
gam = sqrt((G + 1j*w*C)*(R + 1j*w*L));
Z0  = sqrt((R + 1j*w*L)/(G + 1j*w*C));
Y   = zeros(N, N);
ysh = zeros(1, numel(from));                   % shunt admittance at each end of each line
for m = 1:numel(from)
  A   = cosh(gam*len(m));
  B   = Z0*sinh(gam*len(m));
  ysh(m) = (A - 1)/B;
  y   = 1/B;
  i = from(m);
  k = to(m);
  Y(i,i) = Y(i,i) + y + ysh(m);
  Y(k,k) = Y(k,k) + y + ysh(m);
  Y(i,k) = Y(i,k) - y;
  Y(k,i) = Y(k,i) - y;
end
Y(4,4) = Y(4,4) + 1/Z4load;                    % impedance load is a shunt (L9 sl.43)

% ---- Scheduled power: loads are negative (L9 sl.29-31) ----
Ssch = [0; 0; -S3load; 0];                     % bus 4 load is already inside Y
pq   = 2:N;                                    % unknown buses (all PQ here)
n    = numel(pq);

% ---- Newton-Raphson, x = [angles; magnitudes] of buses 2..4 (L9 sl.45-47) ----
V = V1*ones(N, 1);                             % flat start
for it = 1:20
  S  = V.*conj(Y*V);                           % bus powers from the voltages (L9 sl.35)
  dS = Ssch(pq) - S(pq);
  dy = [real(dS); imag(dS)];                   % mismatch [P2 P3 P4 Q2 Q3 Q4]
  Ibus = Y*V;
  Vn   = V./abs(V);
  dS_dth = 1j*diag(V)*conj(diag(Ibus) - Y*diag(V));               % dS/d(angle)
  dS_dVm = diag(V)*conj(Y*diag(Vn)) + diag(conj(Ibus))*diag(Vn);  % dS/d|V|
  J  = [real(dS_dth(pq,pq)) real(dS_dVm(pq,pq));                  % rows P2..P4, Q2..Q4
        imag(dS_dth(pq,pq)) imag(dS_dVm(pq,pq))];                 % cols angle2..4, |V|2..4
  fprintf('iteration %d: max mismatch = %.3g\n', it - 1, max(abs(dy)));
  if max(abs(dy)) < tol, break; end
  dx = J\dy;
  th = angle(V(pq)) + dx(1:n);
  Vm = abs(V(pq)) + dx(n+1:end);
  V(pq) = Vm.*exp(1j*th);
end
for k = 1:N
  fprintf('V%d = %.1f V at %.3f deg\n', k, abs(V(k)), angle(V(k))*180/pi);
end
fprintf('J(2,2) = dP3/dphi3 = %.4g W/rad,  J(4,5) = dQ2/d|V3| = %.4g var/V\n', J(2,2), J(4,5));

% ---- Slack power and load power after convergence (L9 sl.44) ----
S1  = V(1)*conj(Y(1,:)*V);
SZ4 = abs(V(4))^2/conj(Z4load);
fprintf('S1 = %.2f kW %+.2f kvar\n', real(S1)/1e3, imag(S1)/1e3);
fprintf('S_Z4 = %.2f kW %+.2f kvar\n', real(SZ4)/1e3, imag(SZ4)/1e3);

% ---- Efficiency: overall, then each branch out of bus 2 ----
etaAll = (real(S3load) + real(SZ4))/real(S1);
fprintf('overall efficiency = %.2f %%\n', etaAll*100);
for m = 2:3
  i = from(m);
  k = to(m);
  Isent  = (V(i) - V(k))*(-Y(i,k)) + ysh(m)*V(i);          % series + near-end shunt current
  Psent  = real(V(i)*conj(Isent));
  if k == 3
    Precv = real(S3load);
  else
    Precv = real(SZ4);
  end
  fprintf('branch %d-%d: P sent = %.2f kW, P received = %.2f kW, efficiency = %.2f %%\n', i, k, Psent/1e3, Precv/1e3, 100*Precv/Psent);
end
% ---- PowerTools check ----
pf = powerFlowNR(Y, [1 3 3 3], V1*ones(1, N), real(Ssch).', imag(Ssch).');
fprintf('check |V3|: %.4f | %.4f V\n', abs(V(3)), abs(pf.V(3)));
fprintf('check angle V3: %.5f | %.5f deg\n', angle(V(3))*180/pi, angle(pf.V(3))*180/pi);
fprintf('check slack P: %.3f | %.3f kW\n', real(S1)/1e3, real(pf.S(1))/1e3);

%% [T9b Power flow] 9F Economic dispatch of four plants with losses (HW4 Q5): lambda, plant powers, penalty factors, efficiency, cost [Review: T9 Worked example 4]
% Question: linear fuel costs C_k = c_k P_k, losses sum(b_k P_k^2), 100 MW load. Find the economic
% dispatch, its efficiency and cost, and compare with a given dispatch.
clear;
% Economic dispatch of four plants with losses (HW4 Q5), linear costs C_k = c_k P_k
% ---- Givens ----
c    = [0.25 0.10 0.30 0.50];          % fuel cost slopes [$/kWh]
b    = [12 30 5 2]*1e-6;               % loss coefficients, Ploss = sum(b.*P.^2) [1/kW]
PL   = 100e3;                          % load [kW]
Pgiv = [18.83 10 25 65]*1e3;           % the dispatch given in part c [kW]

% ---- Equal incremental cost with penalty factors (L9 sl.51-53) ----
% c_k/(1 - 2 b_k P_k) = lambda  ->  P_k = (1 - c_k u)/(2 b_k), u = 1/lambda
% balance sum(P_k - b_k P_k^2) = PL  ->  sum(1/(4b)) - u^2 sum(c.^2./(4b)) = PL
u      = sqrt((sum(1./(4*b)) - PL)/sum(c.^2./(4*b)));
lambda = 1/u;
P      = (1 - c*u)./(2*b);
Lpen   = 1./(1 - 2*b.*P);              % penalty factors
Ploss  = sum(b.*P.^2);
fprintf('lambda = %.5f $/kWh\n', lambda);
for k = 1:numel(c)
  fprintf('plant %d: P = %.1f kW, L = %.4f, c*L = %.5f\n', k, P(k), Lpen(k), c(k)*Lpen(k));
end
fprintf('generation = %.1f kW, loss = %.1f kW, efficiency = %.2f %%, cost = %.1f $/h\n', ...
        sum(P), Ploss, 100*PL/sum(P), sum(c.*P));

% ---- The given dispatch ----
PlossG = sum(b.*Pgiv.^2);
fprintf('given: loss = %.1f kW, delivered = %.1f kW, efficiency = %.2f %%, cost = %.1f $/h\n', ...
        PlossG, sum(Pgiv) - PlossG, 100*(sum(Pgiv) - PlossG)/sum(Pgiv), sum(c.*Pgiv));
fprintf('given effective costs c*L = %s\n', mat2str(c./(1 - 2*b.*Pgiv), 3));
% ---- PowerTools check ----
ed = econDispatch(PL, c, zeros(size(c)), b);
fprintf('check lambda: %.6f | %.6f $/kWh\n', lambda, ed.lambda);
fprintf('check P3: %.2f | %.2f kW\n', P(3), ed.P(3));

%% [T10 Slot filling] 10A Winding layout for 24 slots, 4 poles, 3 phases, 2 layers: numbers, slot table, winding factors [Review: T10 Worked example 1]
% Question: fill a 24-slot, 4-pole, 3-phase, 2-layer stator and find kp, kd, kw.
clear;
% Two-layer winding layout and winding factors (method of L6 sl.41-45)
% ---- Givens ----
S      = 24;        % number of slots
P      = 4;         % number of poles
m      = 3;         % number of phases
layers = 2;         % winding layers

% ---- Solution ----
spg   = layers*S/m/P;               % slots per group
k     = spg/2;                      % coils per pole
gam   = 360/S;                      % slot pitch [mech deg]
alpha = 360/P;                      % pole pitch [mech deg]
rho   = alpha - k*gam;              % coil pitch [mech deg]
pp    = round(alpha/gam);           % pole pitch [slots]
cp    = round(rho/gam);             % coil pitch [slots]
dph   = round(360/((P/2)*m)/gam);   % phase start spacing [slots]
fprintf('slots/group = %d, k = %d coils/pole, gamma = %g deg\n', spg, k, gam);
fprintf('pole pitch = %d slots, coil pitch = %d slots, phase start spacing = %d slots\n', pp, cp, dph);
top  = repmat({'   '}, 1, S);
bot  = top;
ph   = 'ABC';
wrap = @(s) mod(s - 1, S) + 1;
for n = 1:m
  for pole = 1:P
    sgn = '+-';
    sg  = sgn(mod(pole - 1, 2) + 1);           % sign of the bottom side
    nsg = '-+';
    ng  = nsg(mod(pole - 1, 2) + 1);           % opposite sign on the top side
    for c = 1:k
      sb = wrap(1 + (n - 1)*dph + (pole - 1)*pp + (c - 1));
      st = wrap(sb + cp);
      bot{sb} = sprintf('%c%d%c', ph(n), pole, sg);
      top{st} = sprintf('%c%d%c', ph(n), pole, ng);
    end
  end
end
rowLen = 12;                        % slots per printed row
for s0 = 1:rowLen:S
  idx = s0:min(s0 + rowLen - 1, S);
  fprintf('slot   '); fprintf('%5d', idx);   fprintf('\n');
  fprintf('top    '); fprintf('%5s', top{idx}); fprintf('\n');
  fprintf('bottom '); fprintf('%5s', bot{idx}); fprintf('\n');
end
% Winding factors (electrical angles = space angles x P/2) (L6 sl.21-25)
rho_e = (P/2)*rho;                  % coil pitch [elec deg]
gam_e = (P/2)*gam;                  % slot pitch [elec deg]
kp = sin(rho_e*pi/180/2);
kd = sin(k*gam_e*pi/180/2)/(k*sin(gam_e*pi/180/2));
kw = kp*kd;
fprintf('rho_e = %g deg, gamma_e = %g deg\n', rho_e, gam_e);
fprintf('kp = %.4f, kd = %.4f, kw = %.4f\n', kp, kd, kw);
% ---- PowerTools check ----
t  = slotTable(S, P, m, layers);
wf = windingFactor(S, P, m, cp);
fprintf('check slots per group: %g | %g\n', spg, t.spg);
fprintf('check coil pitch: %g | %g slots\n', cp, t.coilPitch);
fprintf('check kp: %.6f | %.6f\n', kp, wf.kp);
fprintf('check kd: %.6f | %.6f\n', kd, wf.kd);

%% [T10 Slot filling] 10B 48 slots, 4 poles, 3 phases, 2 layers: same method with new givens [Review: T10 Practice problem]
% Question: repeat Worked example 1 for 48 slots: group size, coils per pole, pitches, phase
% spacing, slot table and winding factors.
clear;
% ---- Givens (change only these) ----
S      = 48;        % number of slots
P      = 4;         % number of poles
m      = 3;         % number of phases
layers = 2;         % winding layers
% ---- Solution ----
spg   = layers*S/m/P;               % slots per group
k     = spg/2;                      % coils per pole
gam   = 360/S;                      % slot pitch [mech deg]
alpha = 360/P;                      % pole pitch [mech deg]
rho   = alpha - k*gam;              % coil pitch [mech deg]
pp    = round(alpha/gam);           % pole pitch [slots]
cp    = round(rho/gam);             % coil pitch [slots]
dph   = round(360/((P/2)*m)/gam);   % phase start spacing [slots]
fprintf('slots/group = %d, k = %d coils/pole, gamma = %g deg\n', spg, k, gam);
fprintf('pole pitch = %d slots, coil pitch = %d slots, phase start spacing = %d slots\n', pp, cp, dph);
top  = repmat({'   '}, 1, S);
bot  = top;
ph   = 'ABC';
wrap = @(s) mod(s - 1, S) + 1;
for n = 1:m
  for pole = 1:P
    sgn = '+-';
    sg  = sgn(mod(pole - 1, 2) + 1);           % sign of the bottom side
    nsg = '-+';
    ng  = nsg(mod(pole - 1, 2) + 1);           % opposite sign on the top side
    for c = 1:k
      sb = wrap(1 + (n - 1)*dph + (pole - 1)*pp + (c - 1));
      st = wrap(sb + cp);
      bot{sb} = sprintf('%c%d%c', ph(n), pole, sg);
      top{st} = sprintf('%c%d%c', ph(n), pole, ng);
    end
  end
end
rowLen = 12;                        % slots per printed row
for s0 = 1:rowLen:S
  idx = s0:min(s0 + rowLen - 1, S);
  fprintf('slot   '); fprintf('%5d', idx);   fprintf('\n');
  fprintf('top    '); fprintf('%5s', top{idx}); fprintf('\n');
  fprintf('bottom '); fprintf('%5s', bot{idx}); fprintf('\n');
end
% Winding factors (electrical angles = space angles x P/2) (L6 sl.21-25)
rho_e = (P/2)*rho;                  % coil pitch [elec deg]
gam_e = (P/2)*gam;                  % slot pitch [elec deg]
kp = sin(rho_e*pi/180/2);
kd = sin(k*gam_e*pi/180/2)/(k*sin(gam_e*pi/180/2));
kw = kp*kd;
fprintf('rho_e = %g deg, gamma_e = %g deg\n', rho_e, gam_e);
fprintf('kp = %.4f, kd = %.4f, kw = %.4f\n', kp, kd, kw);
% ---- PowerTools check ----
t  = slotTable(S, P, m, layers);
wf = windingFactor(S, P, m, cp);
fprintf('check coil pitch: %g | %g slots\n', cp, t.coilPitch);
fprintf('check phase spacing: %g | %g slots\n', dph, t.phaseSpacing);
fprintf('check kw: %.6f | %.6f\n', kw, wf.kw);

%% [T10 Slot filling] 10C  Winding factors: pitch factor kp, distribution factor kd, kw (fundamental)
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

%% [T10 Slot filling] 10D  Harmonic winding factors: which coil pitch suppresses the 5th harmonic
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

%% [T11 Field superposition] 11A Air-gap MMF of a 2-phase machine (HW3 P4f): amplitude and peak position over time [Review: T11 Worked example 1]
% Question: two windings 90 deg apart in space, fed 90 deg apart in time. Show the sum is a wave of
% constant amplitude Fm that moves around the gap.
clear;
% HW3 4f: two-phase machine (90 deg in space, 90 deg in time), sum of the two MMFs
% ---- Givens (assumed example values) ----
k     = 0.9;                   % winding factor
N     = 100;                   % turns per phase
I0    = 10;                    % current amplitude [A]
p     = 4;                     % number of poles
f     = 60;                    % frequency [Hz]
tList = [0 2e-3 4e-3 6e-3];    % instants to check [s]
nGrid = 3601;                  % points around the air gap

% ---- Solution (L6 sl.47-49) ----
w  = 2*pi*f;
Fm = (4/pi)*(k*N/2)*I0;                  % single-phase amplitude [A-turns]
th = linspace(0, 2*pi, nGrid);           % mechanical space angle [rad]
spatialPeriod = 4*pi/p;                  % one pole pair [rad]
fprintf('Fm = 4/pi*(kN/2)*I0 = %.2f A-turns\n', Fm);
fprintf('2-phase predicted amplitude 2kNI0/pi = %.2f A-turns\n', 2*k*N*I0/pi);
for t = tList
  FA = Fm*cos(w*t)*cos(p/2*th);
  FB = Fm*cos(w*t - pi/2)*cos(p/2*th - pi/2);
  F  = FA + FB;
  [Fpk, i] = max(F(th < spatialPeriod));   % search one spatial period
  thPeak   = th(i);                        % [rad]
  thTheory = mod(2*w*t/p, spatialPeriod);  % predicted first peak [rad]
  fprintf('t = %4.1f ms: peak F = %7.2f at theta = %6.2f deg (theory %6.2f deg)\n', ...
          t*1e3, Fpk, thPeak*180/pi, thTheory*180/pi);
end
% ---- PowerTools check (last instant of the loop) ----
onePair = th(th < spatialPeriod);                % search one pole pair, as the page does
mm = mmfField(Fm, 2, p, w*t*180/pi, onePair*180/pi);
fprintf('check peak: %.4f | %.4f A-turns\n', Fpk, mm.Fpeak);
fprintf('check peak position: %.3f | %.3f deg\n', thPeak*180/pi, mm.thetaPeak_deg);

%% [T11 Field superposition] 11B Three phases add up to (3/2) Fm cos(wt - p theta/2): direct sum, peak travel, phase swap [Review: T11 Worked example 2]
% Question: add the three phase MMFs directly, track the peak, and show that swapping B and C
% reverses the direction.
clear;
% 3-phase rotating MMF by direct summation, then peak location vs time
% ---- Givens (assumed example values) ----
k     = 0.9;                          % winding factor
N     = 100;                          % turns per phase
I0    = 10;                           % current amplitude [A]
p     = 4;                            % number of poles
f     = 60;                           % frequency [Hz]
tList = [0 1e-3 2e-3 3e-3 4e-3];      % instants to check [s]
nGrid = 7201;                         % points around the air gap

% ---- Solution (L6 sl.36-39, 47-51) ----
w  = 2*pi*f;
Fm = (4/pi)*(k*N/2)*I0;               % single-phase amplitude [A-turns]
th = linspace(0, 2*pi, nGrid);        % mechanical space angle [rad]
spatialPeriod = 4*pi/p;               % [rad]
F3theory = 3/2*Fm;                    % 3-phase amplitude
nsyn  = 120*f/p;                      % [rpm]
Omega = 4*pi*f/p;                     % [rad/s]
fprintf('Fm = %.2f, (3/2)Fm = 3kNI0/pi = %.2f A-turns\n', Fm, F3theory);
fprintf('sync speed = %.1f rpm, Omega = %.4f rad/s\n', nsyn, Omega);
fprintf('\n  t[ms]  peak F   theta_peak(ABC)  theory   theta_peak(ACB swap)\n');
for t = tList
  FA = Fm*cos(w*t)*cos(p/2*th);
  FB = Fm*cos(w*t - 2*pi/3)*cos(p/2*th - 2*pi/3);
  FC = Fm*cos(w*t - 4*pi/3)*cos(p/2*th - 4*pi/3);
  F  = FA + FB + FC;
  [Fpk, i] = max(F(th < spatialPeriod));     % one spatial period
  % Swapped B and C currents (reverses the rotation)
  FBs = Fm*cos(w*t - 4*pi/3)*cos(p/2*th - 2*pi/3);
  FCs = Fm*cos(w*t - 2*pi/3)*cos(p/2*th - 4*pi/3);
  Fs  = FA + FBs + FCs;
  [Fsp, j] = max(Fs(th < spatialPeriod));
  thTheory = mod(2*w*t/p, spatialPeriod);
  fprintf('  %4.1f  %7.2f  %10.2f deg   %6.2f   %10.2f deg\n', t*1e3, Fpk, th(i)*180/pi, thTheory*180/pi, th(j)*180/pi);
end
% ---- PowerTools check (last instant of the loop) ----
onePair = th(th < spatialPeriod);                % search one pole pair, as the page does
mm = mmfField(Fm, 3, p, w*t*180/pi, onePair*180/pi);
[nsT, wmT] = syncSpeed(f, p);
fprintf('check 3-phase peak: %.4f | %.4f A-turns\n', Fpk, mm.Fpeak);
fprintf('check peak position: %.3f | %.3f deg\n', th(i)*180/pi, mm.thetaPeak_deg);
fprintf('check synchronous speed: %.3f | %.3f rpm\n', nsyn, nsT);

%% [T11 Field superposition] 11C A 6-pole, 50 Hz machine: Fm, 3-phase amplitude, speed, MMF at a point and instant, peak position [Review: T11 Practice problem]
% Question: k = 0.92, N = 60, I0 = 20 A, 6 poles, 50 Hz; evaluate at 20 deg and 3 ms.
clear;
% 6-pole, 50 Hz machine: MMF amplitude, speed and the wave at one instant
% ---- Givens ----
k        = 0.92;    % winding factor
N        = 60;      % turns per phase
I0       = 20;      % current amplitude [A]
p        = 6;       % number of poles
f        = 50;      % frequency [Hz]
tCheck   = 3e-3;    % instant to evaluate [s]
thCheckD = 20;      % mechanical angle to evaluate [deg]
hSpace   = 5;       % space harmonic to report

% ---- Solution (L6 sl.47-52) ----
w    = 2*pi*f;
Fm   = (4/pi)*(k*N/2)*I0;                % single-phase amplitude [A-turns]
F3   = 3/2*Fm;                           % 3-phase amplitude
F2   = Fm;                               % 2-phase amplitude
nsyn = 120*f/p;                          % [rpm]
Om   = 4*pi*f/p;                         % [rad/s]
th   = thCheckD*pi/180;                  % [rad]
Fnet = F3*cos(w*tCheck - p/2*th);        % rotating-wave formula
% Brute-force check: add the three phase MMFs directly
FA = Fm*cos(w*tCheck)*cos(p/2*th);
FB = Fm*cos(w*tCheck - 2*pi/3)*cos(p/2*th - 2*pi/3);
FC = Fm*cos(w*tCheck - 4*pi/3)*cos(p/2*th - 4*pi/3);
thPeak = 2*w*tCheck/p;                   % peak location [rad, mechanical]
fprintf('Fm = %.2f, F3 = %.2f, F2 = %.2f A-turns\n', Fm, F3, F2);
fprintf('nsyn = %.1f rpm, Omega = %.3f rad/s\n', nsyn, Om);
fprintf('F(%g deg, %g ms) formula = %.2f, direct sum = %.2f A-turns\n', thCheckD, tCheck*1e3, Fnet, FA + FB + FC);
fprintf('peak at theta = %.2f deg (mech) at t = %g ms\n', thPeak*180/pi, tCheck*1e3);
fprintf('%dth space harmonic: %.1f rpm (negative = backwards)\n', hSpace, -nsyn/hSpace);
% ---- PowerTools check ----
mm = mmfField(Fm, 3, p, w*tCheck*180/pi, thCheckD);
[nsT, wmT] = syncSpeed(f, p);
fprintf('check F at the point: %.4f | %.4f A-turns\n', Fnet, mm.F);
fprintf('check synchronous speed: %.3f | %.3f rpm\n', nsyn, nsT);
fprintf('check Omega: %.4f | %.4f rad/s\n', Om, wmT);

%% [T11 Field superposition] 11D  Direction of rotation: swap phases B and C, and a two-phase machine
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

%% [T12 3-phase & phase-shifting transformers] 12A Delta-Y turns ratio and secondary line voltage phasor (HW2 P7) [Review: T12 Worked example 1]
% Question: (a) turns ratio for 13.2 kV Delta to 240 V Y. (b) with a = 26 and Vab = 7200 V at 60 deg,
% find V_a'c' and V_c'a'.
clear;
% Delta-Y transformer: turns ratio and secondary line voltage (HW2 P7)
% ---- Givens ----
VLL1a    = 13200;    % part a: primary line voltage [V rms] (across one delta winding)
VLL2a    = 240;      % part a: secondary line voltage [V rms]
aB       = 26;       % part b: turns ratio N1/N2 of each transformer
VabMag   = 7200;     % part b: primary line voltage magnitude [V rms]
VabAngD  = 60;       % part b: primary line voltage angle [deg]

% ---- Part a: turns ratio (L5 sl.23, 37) ----
Vph2a = VLL2a/sqrt(3);                 % a wye winding sees the phase voltage
aA    = VLL1a/Vph2a;                   % a = N1/N2 = V1 winding / V2 winding
fprintf('7a: a = %.3f\n', aA);

% ---- Part b: secondary line voltage phasor ----
Vab = VabMag*exp(1j*VabAngD*pi/180);   % primary line voltage, positive (abc) sequence
Vca = Vab*exp(1j*2*pi/3);              % V_ca leads V_ab by 120 deg
Vac = -Vca;
% L5 sl.37, Delta-Y column:  Vac/Va'c' = (a/sqrt(3)) e^{-j pi/6}
Vacp  = Vac*sqrt(3)/aB*exp(1j*pi/6);   % V_a'c'
Vcpap = -Vacp;                         % V_c'a'
fprintf('|V_a''c''| = %.2f V, angle = %.2f deg\n', abs(Vacp), angle(Vacp)*180/pi);
fprintf('V_c''a'' = %.2f V at %.2f deg\n', abs(Vcpap), angle(Vcpap)*180/pi);
% Cross-check: phase voltages across the wye windings
Van = Vab/aB;                          % delta winding A sees V_ab -> secondary V_a'n
Vcn = Vca/aB;                          % winding C sees V_ca -> V_c'n
fprintf('V_a''n = %.2f V at %.2f deg\n', abs(Van), angle(Van)*180/pi);
Vcpap2 = Vcn - Van;                    % V_c'a' = V_c'n - V_a'n
fprintf('check V_c''a'' = %.2f V at %.2f deg\n', abs(Vcpap2), angle(Vcpap2)*180/pi);
fprintf('sqrt(3)*|Vab|/a = %.2f V\n', sqrt(3)*VabMag/aB);
% ---- PowerTools check ----
conn = 'DY';
tA = xfmr3ph(conn, VLL1a, aA);
tB = xfmr3ph(conn, VabMag, aB);
fprintf('check part a VLL2: %.4f | %.4f V\n', VLL2a, tA.VLL2);
fprintf('check part b |V_a''c''|: %.4f | %.4f V\n', abs(Vacp), tB.VLL2);

%% [T12 3-phase & phase-shifting transformers] 12B Delta-Delta bank efficiency, then open-Delta (V-V), capacity and efficiency sweep (HW3 P1) [Review: T12 Worked example 2]
% Question: three transformers (Req, Leq, Re, a = 2) in Delta-Delta feed a 20 + j8 ohm Y load;
% then one is removed (V-V).
clear;
% Delta-Delta bank efficiency and V-V operation (HW3 P1)
% ---- Givens ----
f      = 60;            % frequency [Hz]
Req    = 1.0;           % R1 + R2' [ohm]
Leq    = 1.0e-3;        % L1l + L2l' [H]
Re     = 800;           % core-loss resistance [ohm]
a      = 2;             % turns ratio N1/N2
Z      = 20 + 8j;       % balanced Y load per phase [ohm]
VLL    = 480;           % line voltage for the bank powers [V rms]
Rsweep = [0.5 1 2 5 10 25];   % resistive loads for the efficiency sweep [ohm]

% ---- Part a: delta-delta (L5 sl.31-37) ----
w    = 2*pi*f;
Xeq  = w*Leq;                  % [ohm]
Zw   = 3*Z;                    % each delta winding sees 3Z
ZLp  = a^2*Zw;                 % referred to the primary
Ztot = Req + 1j*Xeq + ZLp;     % series branch + referred load
Pl_per_I2  = real(ZLp);        % load power per |I|^2
Pcu_per_I2 = Req;              % copper loss per |I|^2
Pc_per_I2  = abs(Ztot)^2/Re;   % core loss per |I|^2 (V1 = I |Ztot|)
eta_DD = Pl_per_I2/(Pl_per_I2 + Pcu_per_I2 + Pc_per_I2);
fprintf('Zw = %g + j%g, ZLp = %g + j%g ohm\n', real(Zw), imag(Zw), real(ZLp), imag(ZLp));
fprintf('Ztot = %.2f + j%.2f ohm, |Ztot|^2 = %.1f\n', real(Ztot), imag(Ztot), abs(Ztot)^2);
fprintf('per I^2: load %.1f, copper %.1f, core %.2f\n', Pl_per_I2, Pcu_per_I2, Pc_per_I2);
fprintf('eta (delta-delta) = %.4f\n', eta_DD);

% ---- Bank powers at VLL (delta: each winding sees the line voltage) ----
V1    = VLL;
I     = V1/abs(Ztot);          % winding current [A]
Pout  = 3*I^2*Pl_per_I2;
Pcu   = 3*I^2*Req;
Pcore = 3*V1^2/Re;
fprintf('At %g V: Pout = %.2f kW, Pcu = %.1f W, Pcore = %.0f W\n', VLL, Pout/1e3, Pcu, Pcore);

% ---- Part c: V-V, same load (L5 sl.28-30) ----
ZvEq = sqrt(3)*Z*exp(1j*pi/6); % V-V equivalent load per winding
ZLpv = a^2*ZvEq;
Ztv  = Req + 1j*Xeq + ZLpv;
eta_VV = real(ZLpv)/(real(ZLpv) + Req + abs(Ztv)^2/Re);
fprintf('ZvEq = %.2f + j%.2f ohm\n', real(ZvEq), imag(ZvEq));
fprintf('eta (V-V) = %.4f\n', eta_VV);

% ---- Rating comparison ----
Srated = 1;                    % per-transformer rating [pu]
S_DD = 3*Srated;
S_VV = sqrt(3)*Srated;
fprintf('V-V / D-D capacity = %.4f ; V-V / (2 units) = %.4f\n', S_VV/S_DD, S_VV/(2*Srated));

% ---- Efficiency vs R: delta-delta and V-V (resistive Y load) ----
for k = 1:numel(Rsweep)
  zd = a^2*3*Rsweep(k);
  zv = a^2*sqrt(3)*Rsweep(k)*exp(1j*pi/6);
  ed = real(zd)/(real(zd) + Req + abs(Req + 1j*Xeq + zd)^2/Re);
  ev = real(zv)/(real(zv) + Req + abs(Req + 1j*Xeq + zv)^2/Re);
  fprintf('R = %-5g  eta_DD = %.2f %%   eta_VV = %.2f %%\n', Rsweep(k), 100*ed, 100*ev);
end
% ---- PowerTools check ----
p  = struct('a', a, 'Req', Req, 'Xeq', Xeq, 'Rc', Re);
bD = bankNodal(VLL, Z, p, 'DD');
vv = vvRating(Srated);
fprintf('check eta Delta-Delta: %.6f | %.6f\n', eta_DD, bD.eta);
fprintf('check V-V / D-D capacity: %.6f | %.6f\n', S_VV/S_DD, vv.ratio);

%% [T12 3-phase & phase-shifting transformers] 12C Matching two networks: phase shifter + Delta-Delta (45 deg), and zig-zag (30 deg) (HW3 P3) [Review: T12 Worked example 3]
% Question: (a) match 120 V to 110 V lagging 45 deg with a phase shifter and a Delta-Delta bank.
% (b) produce 240 V lagging 30 deg from 120 V with a zig-zag transformer.
clear;
% Phase matching: phase shifter + delta-delta, and zig-zag (HW3 P3)
% ---- Givens ----
V1     = 120;       % network 1 phase a [V rms], angle 0
V2aMag = 110;       % 3a: network 2 phase a magnitude [V rms]
V2aAng = -45;       % 3a: network 2 phase a angle [deg]
V2bMag = 240;       % 3b: target magnitude [V rms]
V2bAng = -30;       % 3b: target angle [deg]

% ---- 3a: phase shifter (L5 sl.47-48), then delta-delta ----
V2a  = V2aMag*exp(1j*V2aAng*pi/180);
dphi = abs(angle(V2a));                                   % lag to create [rad]
tau  = (sqrt(3) + tan(dphi))/(3*tan(dphi) + sqrt(3));     % eq. 3
k    = sqrt(3)/(cos(dphi)*(3*tan(dphi) + sqrt(3)));       % eq. 4: |V'|/|V|
Vsh  = V1*k;                                              % magnitude out of the shifter [V]
aDD  = Vsh/abs(V2a);                                      % delta-delta ratio restores the magnitude
fprintf('3a: dphi = %.1f deg, tau = %.4f, |V''|/|V| = %.4f, |V''| = %.2f V, a = %.4f\n', ...
        dphi*180/pi, tau, k, Vsh, aDD);
Va   = V1;                                                % check: tap point on the delta ring
Vb   = V1*exp(-1j*2*pi/3);
Vtap = Va + (1 - tau)*(Vb - Va);
Vout = Vtap/aDD;
fprintf('check: %.2f V at %.2f deg\n', abs(Vout), angle(Vout)*180/pi);

% ---- 3b: zig-zag (L5 sl.49-53) ----
V2b  = V2bMag*exp(1j*V2bAng*pi/180);
dphi = abs(angle(V2b));
beta = 2*tan(dphi)/(sqrt(3) - tan(dphi));      % tertiary fraction
gain = sqrt(beta^2 + beta + 1);                % |V'a|/|Vs,a|
aZZ  = gain*V1/abs(V2b);                       % primary-to-secondary turns ratio
fprintf('3b: beta = %.4f, gain = %.4f, a = %.4f\n', beta, gain, aZZ);
Vsa = V1/aZZ;                                  % secondary phase a
Vsc = Vsa*exp(1j*2*pi/3);                      % secondary phase c (leads a by 120 deg)
Vo  = Vsa - beta*Vsc;                          % V'a = Vs,a - beta Vs,c
fprintf('check: %.2f V at %.2f deg\n', abs(Vo), angle(Vo)*180/pi);
% ---- PowerTools check ----
ps = phaseShifter(abs(V2aAng));
zz = zigzag(abs(V2bAng));
fprintf('check tau: %.6f | %.6f\n', tau, ps.tau);
fprintf('check shifter ratio: %.6f | %.6f\n', k, ps.k);
fprintf('check beta: %.6f | %.6f\n', beta, zz.beta);
fprintf('check zig-zag gain: %.6f | %.6f\n', gain, zz.ratio);

%% [T12 3-phase & phase-shifting transformers] 12D Y-Delta bank efficiency: secondary voltage, winding current, output power, efficiency [Review: T12 Practice problem 1]
% Question: 4160 V Y primary, a = 10, Req = 3, Xeq = 8, Re = 20 kohm, Y load 0.4 + j0.2 ohm.
clear;
% Y-Delta bank feeding a balanced Y load: efficiency (practice problem)
% ---- Givens ----
VLL1 = 4160;        % primary line voltage [V rms] (Y)
a    = 10;          % N1/N2 of each transformer
Req  = 3.0;         % R1 + R2', referred to primary [ohm]
Xeq  = 8.0;         % X1l + X2l', referred to primary [ohm]
Re   = 20e3;        % core-loss resistance [ohm]
Z    = 0.4 + 0.2j;  % Y-connected load per phase [ohm]
shiftDeg = -30;     % Y-Delta: secondary lags primary (L5 sl.22)

% ---- Solution ----
VLL2 = VLL1/(a*sqrt(3));       % Y-Delta line ratio a sqrt(3) (L5 sl.37)
Zw   = 3*Z;                    % delta secondary winding sees 3Z
ZLp  = a^2*Zw;                 % referred to primary
V1   = VLL1/sqrt(3);           % Y primary: winding sees the phase voltage
Zt   = Req + 1j*Xeq + ZLp;
I    = V1/abs(Zt);             % series-branch current in one winding [A rms]
Pl   = 3*I^2*real(ZLp);        % 3-phase output power [W]
Pcu  = 3*I^2*Req;              % copper loss [W]
Pc   = 3*V1^2/Re;              % core loss [W]
eta  = Pl/(Pl + Pcu + Pc);
fprintf('VLL2 = %.2f V at %d deg\n', VLL2, shiftDeg);
fprintf('ZLp = %.1f + j%.1f ohm, V1 = %.2f V\n', real(ZLp), imag(ZLp), V1);
fprintf('|Zt| = %.2f ohm, I = %.4f A\n', abs(Zt), I);
fprintf('Pout = %.1f kW, Pcu = %.2f kW, Pcore = %.2f kW\n', Pl/1e3, Pcu/1e3, Pc/1e3);
fprintf('eta = %.4f\n', eta);
Vph2 = VLL2/sqrt(3);           % secondary phase voltage of the Y load [V]
IL2  = Vph2/abs(Z);            % secondary line current [A]
fprintf('secondary line current = %.1f A\n', IL2);
% ---- PowerTools check: one transformer, approximate model, load 3Z on its Delta winding ----
conn = 'YD';
t3 = xfmr3ph(conn, VLL1, a);
x  = xfmrSolve(struct('a', a, 'Req', Req, 'Xeq', Xeq, 'Rc', Re), V1, 3*Z);
fprintf('check VLL2: %.4f | %.4f V\n', VLL2, t3.VLL2);
fprintf('check winding current: %.5f | %.5f A\n', I, abs(x.I2p));
fprintf('check efficiency: %.6f | %.6f\n', eta, x.eta);

%% [T12 3-phase & phase-shifting transformers] 12E Phase shifter or zig-zag for a 20 deg lag at 115 V [Review: T12 Practice problem 2]
% Question: match 120 V to 115 V lagging 20 deg, both ways.
clear;
% Phase matching with new numbers: phase shifter + delta-delta, then zig-zag
% ---- Givens ----
V1     = 120;       % network 1 phase a [V rms], angle 0
V2Mag  = 115;       % network 2 phase a magnitude [V rms]
V2Ang  = -20;       % network 2 phase a angle [deg] (lagging)

% ---- Phase shifter, then delta-delta (L5 sl.47-48) ----
V2   = V2Mag*exp(1j*V2Ang*pi/180);
dphi = abs(angle(V2));                                    % [rad]
tau  = (sqrt(3) + tan(dphi))/(3*tan(dphi) + sqrt(3));
k    = sqrt(3)/(cos(dphi)*(3*tan(dphi) + sqrt(3)));       % |V'|/|V|
Vsh  = V1*k;                                              % [V]
aDD  = Vsh/abs(V2);
fprintf('tau = %.4f, k = %.4f, |V''| = %.2f V, a = %.4f\n', tau, k, Vsh, aDD);

% ---- Zig-zag (L5 sl.49-53) ----
beta = 2*tan(dphi)/(sqrt(3) - tan(dphi));
gain = sqrt(beta^2 + beta + 1);
aZZ  = gain*V1/abs(V2);
fprintf('beta = %.4f, gain = %.4f, a = %.4f\n', beta, gain, aZZ);
Vsa = V1/aZZ;
Vsc = Vsa*exp(1j*2*pi/3);
Vo  = Vsa - beta*Vsc;
fprintf('check zig-zag: %.2f V at %.2f deg\n', abs(Vo), angle(Vo)*180/pi);
Vtap = V1 + (1 - tau)*(V1*exp(-1j*2*pi/3) - V1);
Vo2  = Vtap/aDD;
fprintf('check shifter: %.2f V at %.2f deg\n', abs(Vo2), angle(Vo2)*180/pi);
% ---- PowerTools check ----
ps = phaseShifter(abs(V2Ang));
zz = zigzag(abs(V2Ang));
fprintf('check tau: %.6f | %.6f\n', tau, ps.tau);
fprintf('check shifter ratio: %.6f | %.6f\n', k, ps.k);
fprintf('check beta: %.6f | %.6f\n', beta, zz.beta);

%% [T13 Magnetic circuits] 13A Non-contact charging port (HW2 P3): reluctances, open-circuit flux and current, loaded primary current [Review: T13 Worked example 1]
% Question: primary and secondary cores separated by two non-magnetic barriers. Find the
% reluctances, the open-circuit flux and current, then the primary current with a 1 kW load.
clear;
% Non-contact charging port: magnetic circuit with two non-magnetic barriers (HW2 P3)
% ---- Givens ----
f     = 60;                        % frequency [Hz]
mur   = 20000;                     % core relative permeability
A     = 0.01*0.01;                 % cross-section, 1 cm x 1 cm [m^2]
tag   = 1e-3;                      % total barrier thickness per mating face [m]
l1    = (6 + 4 + 4 + 0.5 + 0.5)*1e-2;   % primary centre-line path: 6 cm leg + 2 x 4 cm arms + ends [m]
l2leg = 5e-2;                      % secondary straight leg before the barriers [m]
N1    = 500;                       % primary turns
N2    = 2000;                      % secondary turns
V2oc  = 60;                        % 3b: open-circuit secondary voltage [V peak]
RL    = 10;                        % 3c: load resistance [ohm]
Pload = 1000;                      % 3c: load power [W]

% ---- 3a: reluctances R = l/(mu A) (L4 sl.16-18, 23-24) ----
w    = 2*pi*f;                     % [rad/s]
mu0  = 4*pi*1e-7;                  % [H/m]
muc  = mur*mu0;                    % core permeability [H/m]
l2   = l2leg - 2*tag;              % secondary iron path [m]
R1   = l1/(muc*A);                 % primary core
R2   = l2/(muc*A);                 % secondary core
Rg   = tag/(mu0*A);                % ONE barrier
Rtot = R1 + R2 + 2*Rg;             % series: core 1 + gap + core 2 + gap
fprintf('l1 = %.1f cm, l2 = %.1f cm\n', l1*100, l2*100);
fprintf('R1 = %.4e, R2 = %.4e, Rg = %.4e (each of 2) A-t/Wb\n', R1, R2, Rg);
fprintf('Rtot = %.4e A-t/Wb, gaps are %.2f %% of it\n', Rtot, 100*2*Rg/Rtot);

% ---- 3b: open-circuit secondary (peak values) ----
phi = V2oc/(w*N2);                 % |V| = w N |phi| (L4 sl.29-31)
I1  = Rtot*phi/N1;                 % no secondary current: N1 I1 = Rtot phi
V1  = w*N1*phi;
fprintf('phi = %.4e Wb pk, B = %.4f T pk\n', phi, phi/A);
fprintf('|I1| = %.4f A pk, |V1| = %.2f V pk\n', I1, V1);

% ---- 3c: resistive load delivering Pload (rms phasors) ----
V2    = sqrt(Pload*RL);            % rms, reference phasor [V]
I2    = V2/RL;                     % rms, in phase with V2 [A]
phiR  = V2/(1j*w*N2);              % rms flux phasor: V = j w N phi
I1c   = (Rtot*phiR + N2*I2)/N1;    % N1 I1 - N2 I2 = Rtot phi (L4 sl.17, eq. 6)
V1c   = V2*N1/N2;
phipk = sqrt(2)*abs(phiR);         % peak flux [Wb]
Bpk   = phipk/A;                   % [T]
Hgap  = Bpk/mu0;                   % peak H in the barrier [A/m]
fprintf('V2 = %.1f V rms, I2 = %.1f A rms\n', V2, I2);
fprintf('phi = %.4e Wb pk (B = %.4f T pk), V1 = %.2f V rms\n', phipk, Bpk, V1c);
fprintf('I1 = %.3f %+.3fj A rms, |I1| = %.3f A rms\n', real(I1c), imag(I1c), abs(I1c));
fprintf('H in barrier = %.4e A/m pk\n', Hgap);
% ---- PowerTools check ----
mc = magCircuit(N1, I1, Rtot);
fprintf('check R1: %.6e | %.6e A-t/Wb\n', R1, reluctance(l1, A, mur));
fprintf('check Rg: %.6e | %.6e A-t/Wb\n', Rg, reluctance(tag, A));
fprintf('check open-circuit flux: %.6e | %.6e Wb\n', phi, mc.phi);

%% [T13 Magnetic circuits] 13B Perpendicular recording write head (HW2 P4): funnel reluctance and the write-current window [Review: T13 Worked example 2]
% Question: find the funnel reluctance by integration, the total reluctance, and the current range
% that switches the media under the write pole but not under the return pole.
clear;
% Perpendicular recording head: write-current window (HW2 P4)
% ---- Givens ----
mur   = 5000;                      % ferrite relative permeability
d     = 0.5e-3;                    % depth into the page [m]
wl    = 0.5e-3;                    % write pole / yoke width [m]
g     = 10e-9;                     % air gap to the media [m]
w1    = 0.5e-3;                    % funnel narrow end [m]
w2    = 8e-3;                      % funnel wide end [m]
h     = 2.5e-3;                    % funnel height [m]
lcore = (10 + 5 + 2.5)*1e-3;       % yoke + write leg + straight part of return leg [m]
N     = 100;                       % turns
Hth   = 1e6;                       % media switching field [A/m]

% ---- 4a: funnel reluctance, integrate dR = dy/(mu d w(y)) (L4 sl.16-18) ----
mu0  = 4*pi*1e-7;
mu   = mur*mu0;
Rfun = h/(mu*d*(w2 - w1))*log(w2/w1);
Rnum = integral(@(y) 1./(mu*d*(w1 + (w2 - w1)*y/h)), 0, h);   % numerical check
fprintf('R_funnel = %.4e (numerical %.4e) A-t/Wb\n', Rfun, Rnum);

% ---- 4b: current window (L4 sl.17, 23-24) ----
Aw    = wl*d;                      % write pole face area [m^2]
Ar    = w2*d;                      % return pole face area [m^2]
Rcore = lcore/(mu*wl*d);
Rgw   = g/(mu0*Aw);                % gap under the write pole
Rgr   = g/(mu0*Ar);                % gap under the return pole
Rtot  = Rcore + Rfun + Rgw + Rgr;  % all in series
fprintf('Rcore = %.4e, Rgw = %.4e, Rgr = %.4e\n', Rcore, Rgw, Rgr);
fprintf('Rtot = %.4e A-t/Wb\n', Rtot);
phimin = Hth*mu0*Aw;               % must reach Hth under the write pole (H = phi/(mu0 A))
phimax = Hth*mu0*Ar;               % must stay below Hth under the return pole
Imin   = Rtot*phimin/N;
Imax   = Rtot*phimax/N;
fprintf('phi_min = %.4e Wb, phi_max = %.4e Wb\n', phimin, phimax);
fprintf('%.2f mA <= I < %.1f mA\n', Imin*1e3, Imax*1e3);
% ---- PowerTools check ----
mc = magCircuit(N, Imin, [Rcore Rfun Rgw Rgr]);
fprintf('check gap reluctance: %.6e | %.6e A-t/Wb\n', Rgw, reluctance(g, Aw));
fprintf('check flux at Imin: %.6e | %.6e Wb\n', phimin, mc.phi);

%% [T13 Magnetic circuits] 13C Gapped C-core: core and gap reluctance, flux, B, H, gap MMF share, inductance [Review: T13 Practice problem 1]
% Question: 200 turns, 2 A, mu_r = 4000, 30 cm core, 2 x 2 cm, 1 mm gap.
clear;
% Gapped C-core with one winding (practice problem)
% ---- Givens ----
N   = 200;          % turns
I   = 2.0;          % current [A]
mur = 4000;         % core relative permeability
lc  = 0.30;         % core path length [m]
A   = 0.02*0.02;    % cross-section [m^2]
lg  = 1e-3;         % air gap [m] (fringing neglected)

% ---- Solution (L4 sl.16-18, 23-24, 31) ----
mu0  = 4*pi*1e-7;
Rc   = lc/(mur*mu0*A);             % core reluctance [A-t/Wb]
Rg   = lg/(mu0*A);                 % gap reluctance
Rt   = Rc + Rg;                    % series
phi  = N*I/Rt;                     % flux [Wb]
B    = phi/A;                      % flux density, same in core and gap [T]
Hg   = B/mu0;                      % field in the gap [A/m]
Hc   = B/(mur*mu0);                % field in the core [A/m]
frac = Rg/Rt;                      % share of the MMF across the gap
L    = N^2/Rt;                     % inductance [H]
fprintf('Rc = %.4e, Rg = %.4e, Rt = %.4e A-t/Wb\n', Rc, Rg, Rt);
fprintf('phi = %.4e Wb, B = %.4f T\n', phi, B);
fprintf('Hg = %.4e A/m, Hc = %.1f A/m\n', Hg, Hc);
fprintf('gap MMF share = %.2f %%\n', 100*frac);
fprintf('L = %.4f H = %.2f mH\n', L, L*1e3);
L0 = N^2/Rc;                       % twist: gap closed completely
fprintf('L with no gap = %.3f H (%.1f times larger)\n', L0, L0/L);
% ---- PowerTools check ----
mc = magCircuit(N, I, [reluctance(lc, A, mur) reluctance(lg, A)], [A A]);
fprintf('check flux: %.6e | %.6e Wb\n', phi, mc.phi);
fprintf('check B: %.6f | %.6f T\n', B, mc.B(1));
fprintf('check L: %.6f | %.6f H\n', L, mc.L);

%% [T13 Magnetic circuits] 13D Three-leg core with parallel paths: reluctances, centre flux, flux split, inductance [Review: T13 Practice problem 2]
% Question: winding on the centre leg; left leg solid, right leg with a 0.5 mm gap.
clear;
% Three-leg core: winding on the centre leg, two outer legs in parallel
% ---- Givens ----
N    = 150;         % turns on the centre leg
I    = 0.5;         % current [A]
mur  = 3000;        % relative permeability everywhere
A    = 3e-4;        % cross-section of every leg [m^2]
lcen = 0.10;        % centre leg [m]
lL   = 0.25;        % left outer leg path [m] (no gap)
lR   = 0.25;        % right outer leg path [m] ...
gR   = 0.5e-3;      % ... with an air gap [m]

% ---- Solution (L4 sl.24: series add, parallel like resistors) ----
mu0  = 4*pi*1e-7;
Rcen = lcen/(mur*mu0*A);
RL   = lL/(mur*mu0*A);
RR   = lR/(mur*mu0*A) + gR/(mu0*A);
Rpar = 1/(1/RL + 1/RR);            % parallel combination: permeances add
Rtot = Rcen + Rpar;
phi  = N*I/Rtot;                   % flux in the centre leg [Wb]
phiL = phi*(1/RL)/(1/RL + 1/RR);   % flux divider (permeance ratio)
phiR = phi - phiL;
L    = N^2/Rtot;                   % [H]
fprintf('Rcen = %.4e, RL = %.4e, RR = %.4e A-t/Wb\n', Rcen, RL, RR);
fprintf('Rpar = %.4e, Rtot = %.4e\n', Rpar, Rtot);
fprintf('phi = %.4e Wb, phiL = %.4e Wb, phiR = %.4e Wb\n', phi, phiL, phiR);
fprintf('B centre = %.4f T, share of flux in gapped leg = %.2f %%\n', phi/A, 100*phiR/phi);
fprintf('L = %.4f H\n', L);
% ---- PowerTools check ----
RparT = par(reluctance(lL, A, mur), reluctance(lR, A, mur) + reluctance(gR, A));
mc    = magCircuit(N, I, [reluctance(lcen, A, mur) RparT]);
fprintf('check Rtot: %.6e | %.6e A-t/Wb\n', Rtot, mc.Rtot);
fprintf('check flux: %.6e | %.6e Wb\n', phi, mc.phi);
fprintf('check L: %.6f | %.6f H\n', L, mc.L);

%% [T13 Magnetic circuits] 13E  Inverse problem: current needed for a target flux density in the gap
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
