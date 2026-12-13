function Vabc = abcSet(Va, seq)
%ABCSET  Balanced three-phase set [Va; Vb; Vc] from the phase-a phasor.
%
%   Usage:   Vabc = abcSet(Va)            % positive sequence (abc): Vb = Va@-120, Vc = Va@+120
%            Vabc = abcSet(Va, 'neg')     % negative sequence (acb)
%   Inputs:  Va  - phase-a phasor
%            seq - 'pos' (default) or 'neg'
%   Output:  Vabc - 3x1 column [Va; Vb; Vc]
%   Slides:  L3 sl.6-7 (alpha = exp(-j*2*pi/3), so Vb = alpha*Va)
%   Example: Vabc = abcSet(ph(120,0))
%   See also: phase2line, line2phase, seqA
  if nargin < 2, seq = 'pos'; end
  s = -1; if strcmpi(seq, 'neg'), s = 1; end
  Vabc = Va * exp(1j*s*2*pi/3*[0; 1; -1]);
end
