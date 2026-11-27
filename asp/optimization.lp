% Copyright (C) 2026 AHMADALIPARR
% SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
% optimization.lp — Weak constraints for optimal scheduling.
%
% Input (from temporal.lp and dependencies.lp):
%   end(T, E).    task T ends at time E
%   rank(T, R).   topological rank of T
%
% Output:
%   makespan(M).          the maximum end time over all tasks
%   tasks_at_maxrank(N).  number of tasks at the maximum rank
%
% Minimize the makespan first (priority 2); break ties by minimizing
% the number of tasks at the maximum rank (priority 1). Run with
% clingo --opt-mode=optN to prove optimality. Requires temporal.lp:
% without end/2 there is no makespan to minimize.

% Makespan: the maximum end time over all tasks. Defined without a
% #max aggregate: M is a makespan when M is an end time and no task
% ends later. (A #max aggregate here makes clingo emit an ignored
% #inf tuple in the #minimize below; this form keeps the output clean.)
makespan(M) :- end(_, M), not later(M).
later(M) :- end(_, M), end(_, E), E > M.

% Weak constraint: minimize the makespan (highest priority).
#minimize { M@2 : makespan(M) }.

% Maximum rank, and how many tasks sit at it.
maxrank(R) :- R = #max { R2 : rank(T, R2) }.
tasks_at_maxrank(N) :- maxrank(R), N = #count { T : rank(T, R) }.

% Weak constraint: minimize the tasks at the maximum rank (tie-break).
#minimize { N@1 : tasks_at_maxrank(N) }.

#show makespan/1.
#show tasks_at_maxrank/1.
