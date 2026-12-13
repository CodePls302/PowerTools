function [V, Y] = nodal(br, Iinj, N)
%NODAL  Solve node voltages of a linear AC network: Y V = I.
%
%   Usage:   [V, Y] = nodal(br, Iinj)
%   Inputs:  br   - branch list, same format as ybus: [from to Z] rows, to = 0 -> to ground
%            Iinj - vector of currents INJECTED into each node (A). A voltage source E behind
%                   impedance Z at node k becomes a Norton source: add branch [k 0 Z] and Iinj(k) = E/Z.
%            N    - number of nodes (optional)
%   Outputs: V - node voltages w.r.t. ground;  Y - the admittance matrix used
%   Slides:  L3 sl.48-54
%   Example: % 120 V source with 1 ohm into node 1, 10 ohm node1-node2, 5j ohm node 2 to ground
%            br = [1 0 1; 1 2 10; 2 0 5j];  V = nodal(br, [120/1; 0])
%   See also: ybus, par
  if nargin < 3, N = max(max(real(br(:,1:2)))); end
  Y = ybus(br, N);
  V = Y \ Iinj(:);
end
