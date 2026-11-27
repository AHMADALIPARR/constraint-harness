% Copyright (C) 2026 AHMADALIPARR
% SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
% constitution.lp — Constitutional admissibility.
%
% Input facts (from the MXML <constitution>, <tasks>, and <commands>):
%   task(T).       a task declared in the contract
%   axiom(A).      a constitutional axiom asserted by the contract
%   action(T, A).  a requested action on a task; A is admit or dispatch
%
% Output:
%   admissible(T).     task T satisfies every mandatory axiom
%   violation(T).      task T is missing at least one mandatory axiom
%   authorized(T, A).  requested action A on task T is constitutionally allowed
%
% The solver determines admissibility. The runtime enforces it: it must
% never admit or dispatch a task that is not admissible. A contract that
% omits a mandatory axiom authorizes nothing, but the program stays
% satisfiable (admissibility is a derived property, not a contradiction);
% the runtime refuses the unauthorized actions.

% Mandatory axioms. The constitution of this harness requires all of them.
required(authorization).
required(schema).
required(provenance).

% An axiom is satisfied when the contract asserts it.
satisfied(A) :- required(A), axiom(A).

% A task violates the constitution when any required axiom is unsatisfied.
violation(T) :- task(T), required(A), not satisfied(A).

% A task is admissible only when it has no constitutional violation.
% Note: the conditional form admissible(T) :- task(T), axiom(A) : axiom(A)
% is a tautology in clingo (it reduces to admissible(T) :- task(T), so it
% would admit tasks even with axioms missing). Admissibility is therefore
% enforced through violation/1, which correctly requires every mandatory
% axiom to hold.
admissible(T) :- task(T), not violation(T).

% Integrity: no admissible task may carry a violation.
:- admissible(T), violation(T).

% A requested action is authorized only on an admissible task.
authorized(T, A) :- action(T, A), admissible(T).

#show admissible/1.
#show violation/1.
#show authorized/2.
