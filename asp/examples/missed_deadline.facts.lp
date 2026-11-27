% Copyright (C) 2026 AHMADALIPARR
% SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
% missed_deadline.facts.lp — A single task whose duration (5) exceeds its
% deadline (3). It cannot end by its deadline, so the program is
% UNSATISFIABLE under temporal.lp.

action(t1,admit).
action(t1,dispatch).
axiom(authorization).
axiom(provenance).
axiom(schema).
command(py).
deadline(t1,3).
duration(t1,5).
limit(max_tool_calls,64).
limit(max_workers,4).
needs(t1,1,1).
task(t1).
