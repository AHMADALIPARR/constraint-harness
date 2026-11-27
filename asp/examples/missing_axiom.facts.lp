% Copyright (C) 2026 AHMADALIPARR
% SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
% missing_axiom.facts.lp — parallel-example facts with axiom(provenance)
% omitted. No task is admissible; every task carries a violation.
% The program stays SATISFIABLE (admissibility is a derived property,
% not a contradiction); the runtime must refuse the unauthorized actions.

action(t1,admit).
action(t1,dispatch).
action(t2,admit).
action(t2,dispatch).
action(t3,admit).
action(t3,dispatch).
axiom(authorization).
axiom(schema).
command(py).
deadline(t1,30).
deadline(t2,30).
deadline(t3,30).
depends(t3,t1).
depends(t3,t2).
duration(t1,1).
duration(t2,1).
duration(t3,1).
limit(max_tool_calls,64).
limit(max_workers,4).
needs(t1,1,1).
needs(t2,1,1).
needs(t3,1,1).
task(t1).
task(t2).
task(t3).
