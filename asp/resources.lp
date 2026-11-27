% Copyright (C) 2026 AHMADALIPARR
% SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
% resources.lp — Resource limits as cardinality/aggregate constraints.
%
% Input facts:
%   task(T).               a task
%   rank(T, R).            topological rank of T (from dependencies.lp)
%   needs(T, W, C).        task T needs W workers and C tool calls
%   limit(max_workers, W). worker budget
%   limit(max_tool_calls, C). tool-call budget
%
% Output:
%   workers_at(R, W).  total worker demand of the tasks at rank R
%   calls_total(C).    total tool-call demand of all tasks
%
% Tasks at the same rank run concurrently, so the worker demand at any
% rank must fit max_workers. Total tool calls must fit max_tool_calls.
% An over-budget schedule is UNSATISFIABLE.

% Every task must declare its resource needs; a missing needs/3 is a
% malformed fact set, not a zero-cost task.
:- task(T), not needs(T, _, _).

% Worker demand at a rank: sum of the per-task worker needs of the
% tasks at that rank.
workers_at(R, W) :- rank(T, R), W = #sum { W2, T2 : rank(T2, R), needs(T2, W2, _) }.

% Integrity: concurrent worker demand at any rank must fit the budget.
:- workers_at(R, W), limit(max_workers, M), W > M.

% Total tool-call demand across all tasks.
calls_total(C) :- C = #sum { C2, T : needs(T, _, C2) }.

% Integrity: total tool calls must fit the budget.
:- calls_total(C), limit(max_tool_calls, M), C > M.

#show workers_at/2.
#show calls_total/1.
