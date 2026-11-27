% Copyright (C) 2026 AHMADALIPARR
% SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
% overbudget.facts.lp — Three tasks at the same rank (all roots, rank 0)
% need 3 workers but max_workers is 2. Must be UNSATISFIABLE under
% resources.lp. The rank facts are given explicitly so resources.lp can
% be tested standalone; dependencies.lp computes the same ranks (all
% roots) from the empty dependency set.

action(t1,admit).
action(t1,dispatch).
action(t2,admit).
action(t2,dispatch).
action(t3,admit).
action(t3,dispatch).
axiom(authorization).
axiom(provenance).
axiom(schema).
command(py).
deadline(t1,30).
deadline(t2,30).
deadline(t3,30).
duration(t1,1).
duration(t2,1).
duration(t3,1).
limit(max_tool_calls,64).
limit(max_workers,2).
needs(t1,1,1).
needs(t2,1,1).
needs(t3,1,1).
rank(t1,0).
rank(t2,0).
rank(t3,0).
task(t1).
task(t2).
task(t3).
