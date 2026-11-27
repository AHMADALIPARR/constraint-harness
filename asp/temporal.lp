% Copyright (C) 2026 AHMADALIPARR
% SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
% temporal.lp — Time-dependent admissibility.
%
% Input facts:
%   task(T).           a task
%   rank(T, R).        topological rank of T (from dependencies.lp)
%   depends(T, D).     task T depends on task D
%   duration(T, Dur).  task T takes Dur time units
%   deadline(T, D).    task T must end by time D
%
% Output:
%   start(T, S).  task T starts at time S
%   end(T, E).    task T ends at time E = S + Dur
%
% A task cannot start before its rank (rank-based earliest start) and
% cannot start before every dependency has ended. A task that cannot
% meet its deadline makes the program UNSATISFIABLE.

% Every task must declare a duration and a deadline; a missing fact is
% a malformed fact set, not an unconstrained task.
:- task(T), not duration(T, _).
:- task(T), not deadline(T, _).

% Horizon: no task can start after the latest deadline.
horizon(H) :- H = #max { D : deadline(T, D) }.

% Each task chooses exactly one start time in 0..H.
{ start(T, S) : S = 0..H } = 1 :- task(T), horizon(H).

% End time is start plus duration.
end(T, E) :- start(T, S), duration(T, Dur), E = S + Dur.

% A task cannot start before its rank.
:- start(T, S), rank(T, R), S < R.

% A task cannot start before every dependency has ended.
:- depends(T, D), start(T, S), end(D, E), S < E.

% A task must end by its deadline.
:- end(T, E), deadline(T, D), E > D.

#show start/2.
#show end/2.
