% Copyright (C) 2026 AHMADALIPARR
% SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
% cyclic.facts.lp — Facts with a dependency cycle (t1 depends on t2,
% t2 depends on t1). Must be UNSATISFIABLE under dependencies.lp.

action(t1,admit).
action(t1,dispatch).
action(t2,admit).
action(t2,dispatch).
axiom(authorization).
axiom(provenance).
axiom(schema).
command(py).
deadline(t1,30).
deadline(t2,30).
depends(t1,t2).
depends(t2,t1).
duration(t1,1).
duration(t2,1).
limit(max_tool_calls,64).
limit(max_workers,4).
needs(t1,1,1).
needs(t2,1,1).
task(t1).
task(t2).
