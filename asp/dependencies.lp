% Copyright (C) 2026 AHMADALIPARR
% SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
% dependencies.lp — Dependency graph and topological ordering.
%
% Input facts:
%   task(T).        a task declared in the contract
%   depends(T, D).  task T depends on task D (D must complete first)
%
% Output:
%   rank(T, R).     topological rank of T; R = 0 for roots, otherwise
%                   1 + the maximum rank of T's dependencies. The rank
%                   is unique, so the order is deterministic.
%
% A dependency cycle makes the program UNSATISFIABLE. Unknown dependency
% targets are assumed already rejected by the MXML validator
% (E_UNKNOWN_DEP); this program ranks only declared tasks.

% Transitive closure of the dependency relation.
depends_trans(T, D) :- depends(T, D).
depends_trans(T, D) :- depends(T, X), depends_trans(X, D).

% Integrity: a cycle is a contradiction; cyclic input is UNSATISFIABLE.
:- depends_trans(T, T).

% Number of tasks (upper bound on any rank).
ntasks(N) :- N = #count { T : task(T) }.

% Each task is assigned exactly one rank in 0..N-1.
{ rank(T, R) : R = 0..N-1 } = 1 :- task(T), ntasks(N).

% Roots (no dependencies) have rank 0.
:- task(T), not depends(T, _), rank(T, R), R != 0.

% A task's rank exceeds the rank of every dependency.
:- depends(T, D), rank(T, R), rank(D, R2), R <= R2.

% Tightness: a non-root task has a dependency at exactly rank R-1,
% so rank(T) = 1 + max rank of its dependencies.
has_dep_at_rank(T, R) :- depends(T, D), rank(D, R).
:- task(T), depends(T, _), rank(T, R), R > 0, not has_dep_at_rank(T, R-1).

#show rank/2.
