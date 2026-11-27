// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// Deterministic logical clock. A monotonic tick counter. No wall clock,
// no Date, so replays are deterministic: the same IR always produces
// the same tick sequence.

let tickCount: i32 = 0;

// Advance the clock by one and return the new tick. First tick is 1.
export function tick(): i32 {
  tickCount++;
  return tickCount;
}

export function getTick(): i32 {
  return tickCount;
}

export function resetClock(): void {
  tickCount = 0;
}
