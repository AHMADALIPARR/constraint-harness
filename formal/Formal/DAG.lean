-- Copyright (C) 2026 AHMADALIPARR
-- SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
-- Dependency DAG: reachability, acyclicity, and the topological
-- ordering. Mirrors the dependency graph declared by the IR DEPEND
-- instructions (mxml/ir.as) and validated by validator.as.
-- The two main theorems:
--   (a) an acyclic graph has a topological ordering, and
--   (b) every topological ordering respects
--       ∀ (u,v) ∈ E, τ(u) < τ(v).

import Formal.Schema

namespace ConstraintHarness

/-- Position of a vertex in a list (0 if absent). -/
def posOf (x : String) : List String → Nat
  | [] => 0
  | y :: ys => if x = y then 0 else posOf x ys + 1

theorem posOf_cons_eq (x : String) (l : List String) :
    posOf x (x :: l) = 0 := by
  simp [posOf]

theorem posOf_cons_ne {x y : String} (h : x ≠ y) (l : List String) :
    posOf x (y :: l) = posOf x l + 1 := by
  simp [posOf, h]

theorem posOf_append (x : String) (l1 l2 : List String) :
    posOf x (l1 ++ l2)
      = if x ∈ l1 then posOf x l1 else l1.length + posOf x l2 := by
  induction l1 with
  | nil => simp
  | cons y rest ih =>
    by_cases hxy : x = y
    · subst hxy
      simp [posOf]
    · have h1 : posOf x ((y :: rest) ++ l2) = posOf x (rest ++ l2) + 1 := by
        show posOf x (y :: (rest ++ l2)) = posOf x (rest ++ l2) + 1
        simp [posOf, hxy]
      have h2 : posOf x (y :: rest) = posOf x rest + 1 := by
        simp [posOf, hxy]
      have h3 : (x ∈ y :: rest) ↔ (x ∈ rest) := by
        simp [List.mem_cons, hxy]
      rw [h1, ih]
      by_cases hx : x ∈ rest
      · rw [ite_eq_left hx, ite_eq_left (h3.mpr hx), h2]
      · rw [ite_eq_right hx,
          ite_eq_right (by simp [List.mem_cons, hxy, hx])]
        simp only [List.length_cons]
        omega

theorem posOf_mem_lt {x : String} {l : List String} (h : x ∈ l) :
    posOf x l < l.length := by
  induction l with
  | nil => simp at h
  | cons y rest ih =>
    by_cases hxy : x = y
    · subst hxy
      simp [posOf]
    · have hxr : x ∈ rest := by
        rw [List.mem_cons] at h
        rcases h with h' | h'
        · exact absurd h' hxy
        · exact h'
      have hlt := ih hxr
      have hpos : posOf x (y :: rest) = posOf x rest + 1 := by
        simp [posOf, hxy]
      rw [hpos]
      simp only [List.length_cons]
      omega

theorem posOf_not_mem {x : String} {l : List String} (h : x ∉ l) :
    posOf x l = l.length := by
  induction l with
  | nil => rfl
  | cons y rest ih =>
    have hxy : x ≠ y := by
      intro hxy
      apply h
      rw [hxy]
      exact List.mem_cons_self
    have hxr : x ∉ rest := fun hm => h (List.mem_cons_of_mem y hm)
    have hpos : posOf x (y :: rest) = posOf x rest + 1 := by
      simp [posOf, hxy]
    rw [hpos, ih hxr]
    rfl

/-- Erase the first occurrence of a string (using `=`). -/
def eraseStr (a : String) : List String → List String
  | [] => []
  | b :: l => if b = a then l else b :: eraseStr a l

theorem mem_of_mem_eraseStr {a b : String} {l : List String} :
    b ∈ eraseStr a l → b ∈ l := by
  induction l with
  | nil => intro h; simp [eraseStr] at h
  | cons x rest ih =>
    by_cases hx : x = a
    · have he : eraseStr a (x :: rest) = rest := by simp [eraseStr, hx]
      rw [he]
      intro h
      exact List.mem_cons_of_mem x h
    · have he : eraseStr a (x :: rest) = x :: eraseStr a rest := by
        simp [eraseStr, hx]
      rw [he]
      intro h
      rw [List.mem_cons] at h ⊢
      rcases h with rfl | h
      · left; rfl
      · right; exact ih h

theorem not_mem_eraseStr_self {a : String} {l : List String}
    (hnd : l.Nodup) : a ∉ eraseStr a l := by
  induction l with
  | nil => simp [eraseStr]
  | cons x rest ih =>
    rw [List.nodup_cons] at hnd
    obtain ⟨hxnot, hndrest⟩ := hnd
    by_cases hx : x = a
    · have he : eraseStr a (x :: rest) = rest := by simp [eraseStr, hx]
      rw [he]
      intro hmem
      subst hx
      exact hxnot hmem
    · have he : eraseStr a (x :: rest) = x :: eraseStr a rest := by
        simp [eraseStr, hx]
      rw [he]
      intro hmem
      rw [List.mem_cons] at hmem
      rcases hmem with h' | h'
      · exact hx h'.symm
      · exact ih hndrest h'

theorem mem_eraseStr_of_ne {a b : String} {l : List String}
    (hnd : l.Nodup) (hne : b ≠ a) : b ∈ eraseStr a l ↔ b ∈ l := by
  induction l with
  | nil => simp [eraseStr]
  | cons x rest ih =>
    rw [List.nodup_cons] at hnd
    obtain ⟨hxnot, hndrest⟩ := hnd
    by_cases hx : x = a
    · have he : eraseStr a (x :: rest) = rest := by simp [eraseStr, hx]
      rw [he]
      constructor
      · intro h
        exact List.mem_cons_of_mem x h
      · intro h
        rw [List.mem_cons] at h
        rcases h with rfl | h
        · exact absurd hx hne
        · exact h
    · have he : eraseStr a (x :: rest) = x :: eraseStr a rest := by
        simp [eraseStr, hx]
      rw [he]
      simp only [List.mem_cons, ih hndrest]

theorem nodup_eraseStr {a : String} {l : List String} (hnd : l.Nodup) :
    (eraseStr a l).Nodup := by
  induction l with
  | nil => simp [eraseStr]
  | cons x rest ih =>
    rw [List.nodup_cons] at hnd
    obtain ⟨hxnot, hndrest⟩ := hnd
    by_cases hx : x = a
    · have he : eraseStr a (x :: rest) = rest := by simp [eraseStr, hx]
      rw [he]
      exact hndrest
    · have he : eraseStr a (x :: rest) = x :: eraseStr a rest := by
        simp [eraseStr, hx]
      rw [he, List.nodup_cons]
      constructor
      · intro hmem
        exact hxnot (mem_of_mem_eraseStr hmem)
      · exact ih hndrest

theorem length_eraseStr {a : String} {l : List String} (hnd : l.Nodup)
    (hmem : a ∈ l) : (eraseStr a l).length + 1 = l.length := by
  induction l with
  | nil => simp at hmem
  | cons x rest ih =>
    rw [List.nodup_cons] at hnd
    obtain ⟨hxnot, hndrest⟩ := hnd
    rw [List.mem_cons] at hmem
    rcases hmem with rfl | hmem
    · simp [eraseStr]
    · have hx : x ≠ a := by
        intro hxa
        subst hxa
        exact hxnot hmem
      have he : eraseStr a (x :: rest) = x :: eraseStr a rest := by
        simp [eraseStr, hx]
      rw [he]
      have hrec := ih hndrest hmem
      simp only [List.length_cons]
      omega

/-- Pigeonhole for lists: a duplicate-free list whose elements all lie
    in `vs` is no longer than `vs`. -/
theorem nodup_length_le {l vs : List String} (hnd : l.Nodup)
    (hsub : ∀ x ∈ l, x ∈ vs) : l.length ≤ vs.length := by
  induction vs generalizing l with
  | nil =>
    have hl : l = [] := by
      cases l with
      | nil => rfl
      | cons x rest =>
        exfalso
        exact absurd (hsub x (by simp)) (by simp)
    simp [hl]
  | cons v vs' ih =>
    by_cases hv : v ∈ l
    · have h1 : (eraseStr v l).Nodup := nodup_eraseStr hnd
      have h2 : ∀ x ∈ eraseStr v l, x ∈ vs' := by
        intro x hx
        have hxmem : x ∈ l := mem_of_mem_eraseStr hx
        have hxne : x ≠ v := by
          intro hxv
          subst hxv
          exact (not_mem_eraseStr_self hnd) hx
        have hxin : x ∈ v :: vs' := hsub x hxmem
        rw [List.mem_cons] at hxin
        rcases hxin with h' | h'
        · exact absurd h' hxne
        · exact h'
      have h3 := ih h1 h2
      have h4 : (eraseStr v l).length + 1 = l.length :=
        length_eraseStr hnd hv
      show l.length ≤ vs'.length + 1
      omega
    · have h2 : ∀ x ∈ l, x ∈ vs' := by
        intro x hx
        have hxin : x ∈ v :: vs' := hsub x hx
        rw [List.mem_cons] at hxin
        rcases hxin with h' | h'
        · subst h'
          exact absurd hx hv
        · exact h'
      have h3 := ih hnd h2
      show l.length ≤ vs'.length + 1
      omega

/-- A directed graph: vertices and edges `(u, v)`, meaning `u` is a
    prerequisite of `v`. -/
structure Graph where
  vertices : List String
  edges : List (String × String)
  deriving DecidableEq, Repr

/-- Reachability: the transitive closure of the edge relation. -/
inductive Reaches (es : List (String × String)) : String → String → Prop where
  | edge {u v : String} (h : (u, v) ∈ es) : Reaches es u v
  | trans {u v w : String} (h1 : Reaches es u v) (h2 : Reaches es v w) :
      Reaches es u w

/-- A chain: a list where each element after the first is a
    prerequisite of the one before it. -/
inductive IsChain (es : List (String × String)) : List String → Prop where
  | nil : IsChain es []
  | single (v : String) : IsChain es [v]
  | cons {u v : String} {c : List String} (h : (v, u) ∈ es)
      (hc : IsChain es (v :: c)) : IsChain es (u :: v :: c)

/-- Every element of a chain reaches the head of the chain. -/
theorem chain_mem_reaches_head {es : List (String × String)} {a : String}
    {c : List String} (hc : IsChain es (a :: c)) :
    ∀ b ∈ c, Reaches es b a := by
  revert hc
  induction c generalizing a with
  | nil =>
    intro hc b hb
    simp at hb
  | cons b₀ rest ih =>
    intro hc b hb
    cases hc with
    | cons h htail =>
      rw [List.mem_cons] at hb
      rcases hb with rfl | hb
      · exact Reaches.edge h
      · exact Reaches.trans (ih htail b hb) (Reaches.edge h)

/-- A chain with a repeated element contains a cycle. -/
theorem chain_repeat_cycle {es : List (String × String)} {c : List String}
    (hc : IsChain es c) (hnd : ¬ c.Nodup) : ∃ v ∈ c, Reaches es v v := by
  revert hc hnd
  induction c with
  | nil =>
    intro hc hnd
    simp at hnd
  | cons x rest ih =>
    intro hc hnd
    cases rest with
    | nil =>
      simp at hnd
    | cons y rest' =>
      cases hc with
      | cons huv htail =>
        by_cases hndtail : (y :: rest').Nodup
        · have hx : x ∈ y :: rest' := by
            by_cases hcon : x ∈ y :: rest'
            · exact hcon
            · exact absurd (List.nodup_cons.mpr ⟨hcon, hndtail⟩) hnd
          rw [List.mem_cons] at hx
          rcases hx with hxy | hx
          · subst hxy
            exact ⟨_, by simp, Reaches.edge huv⟩
          · have h1 : Reaches es x y := chain_mem_reaches_head htail x hx
            have h2 : Reaches es y x := Reaches.edge huv
            exact ⟨x, by simp, Reaches.trans h1 h2⟩
        · obtain ⟨w, hwmem, hw⟩ := ih htail hndtail
          exact ⟨w, List.mem_cons_of_mem x hwmem, hw⟩

/-- Follow predecessors: starting from `v`, repeatedly pick the first
    vertex in `vs` that has an edge to the current vertex, up to
    `fuel` steps. -/
def chainFrom (vs : List String) (es : List (String × String)) :
    Nat → String → List String
  | 0, v => [v]
  | n + 1, v =>
    match vs.filter (fun u => (u, v) ∈ es) with
    | [] => [v]
    | u :: _ => v :: chainFrom vs es n u

/-- A chain always starts with its starting vertex. -/
theorem chainFrom_head {vs : List String} {es : List (String × String)}
    {n : Nat} {v : String} : ∃ rest, chainFrom vs es n v = v :: rest := by
  cases n with
  | zero => exact ⟨[], rfl⟩
  | succ n =>
    by_cases hf : vs.filter (fun u => (u, v) ∈ es) = []
    · exact ⟨[], by simp [chainFrom, hf]⟩
    · obtain ⟨u, rest, hfilter⟩ :=
        List.exists_cons_of_ne_nil hf
      exact ⟨chainFrom vs es n u, by simp [chainFrom, hfilter]⟩

/-- Every element of a chain from `v ∈ vs` lies in `vs`. -/
theorem chainFrom_mem {vs : List String} {es : List (String × String)} :
    ∀ {n : Nat} {v : String}, v ∈ vs →
    ∀ x ∈ chainFrom vs es n v, x ∈ vs := by
  intro n
  induction n with
  | zero =>
    intro v hv x hx
    have hx2 : x = v := by
      have h1 : x ∈ [v] := hx
      simpa using h1
    subst hx2
    exact hv
  | succ n ih =>
    intro v hv x hx
    by_cases hf : vs.filter (fun u => (u, v) ∈ es) = []
    · have hc : chainFrom vs es (n + 1) v = [v] := by simp [chainFrom, hf]
      rw [hc] at hx
      simp at hx
      subst hx
      exact hv
    · obtain ⟨u, rest, hfilter⟩ :=
        List.exists_cons_of_ne_nil hf
      have hc : chainFrom vs es (n + 1) v = v :: chainFrom vs es n u := by
        simp [chainFrom, hfilter]
      rw [hc] at hx
      rw [List.mem_cons] at hx
      rcases hx with rfl | hx
      · exact hv
      · have hu : u ∈ vs := by
          have hu2 : u ∈ vs.filter (fun u => (u, v) ∈ es) := by
            rw [hfilter]
            exact List.mem_cons_self
          exact (List.mem_filter.mp hu2).1
        exact ih hu x hx

/-- A chain from `v` is a chain. -/
theorem chainFrom_isChain {vs : List String} {es : List (String × String)} :
    ∀ {n : Nat} {v : String}, IsChain es (chainFrom vs es n v) := by
  intro n
  induction n with
  | zero =>
    intro v
    exact IsChain.single v
  | succ n ih =>
    intro v
    by_cases hf : vs.filter (fun u => (u, v) ∈ es) = []
    · have hc : chainFrom vs es (n + 1) v = [v] := by simp [chainFrom, hf]
      rw [hc]
      exact IsChain.single v
    · obtain ⟨u, rest, hfilter⟩ :=
        List.exists_cons_of_ne_nil hf
      have hc : chainFrom vs es (n + 1) v = v :: chainFrom vs es n u := by
        simp [chainFrom, hfilter]
      rw [hc]
      obtain ⟨rest', hrest'⟩ :=
        chainFrom_head (vs := vs) (es := es) (n := n) (v := u)
      rw [hrest']
      have huv : (u, v) ∈ es := by
        have hu : u ∈ vs.filter (fun u => (u, v) ∈ es) := by
          rw [hfilter]
          exact List.mem_cons_self
        exact of_decide_eq_true (List.mem_filter.mp hu).2
      have hchain : IsChain es (u :: rest') := by
        rw [← hrest']
        exact ih
      exact IsChain.cons huv hchain

/-- If every vertex in `vs` has a predecessor in `vs`, a chain of
    `n` steps has length `n + 1` (it never stops early). -/
theorem chainFrom_length {vs : List String} {es : List (String × String)}
    (hsrc : ∀ v ∈ vs, ∃ u ∈ vs, (u, v) ∈ es) :
    ∀ {n : Nat} {v : String}, v ∈ vs →
    (chainFrom vs es n v).length = n + 1 := by
  intro n
  induction n with
  | zero =>
    intro v _
    rfl
  | succ n ih =>
    intro v hv
    obtain ⟨u, hu, huv⟩ := hsrc v hv
    have hfilter : vs.filter (fun u => (u, v) ∈ es) ≠ [] := by
      intro hnil
      have hu2 : u ∈ vs.filter (fun u => (u, v) ∈ es) :=
        List.mem_filter.mpr ⟨hu, by simp [huv]⟩
      rw [hnil] at hu2
      simp at hu2
    obtain ⟨w, rest, hfilter'⟩ :=
      List.exists_cons_of_ne_nil hfilter
    have hc : chainFrom vs es (n + 1) v = v :: chainFrom vs es n w := by
      simp [chainFrom, hfilter']
    rw [hc]
    have hlen := ih (v := w) (by
      have hw : w ∈ vs.filter (fun u => (u, v) ∈ es) := by
        rw [hfilter']
        exact List.mem_cons_self
      exact (List.mem_filter.mp hw).1)
    show (chainFrom vs es n w).length + 1 = n + 1 + 1
    omega

/-- In a nonempty acyclic graph there is a source: a vertex with no
    incoming edge from the graph. -/
theorem exists_source {vs : List String} {es : List (String × String)}
    (hNodup : vs.Nodup) (hAcyc : ∀ v ∈ vs, ¬ Reaches es v v)
    (hne : vs ≠ []) :
    ∃ s ∈ vs, ∀ u ∈ vs, (u, s) ∉ es := by
  by_cases hsrc : ∃ s ∈ vs, ∀ u ∈ vs, (u, s) ∉ es
  · exact hsrc
  · exfalso
    obtain ⟨v₀, vs', hvs⟩ := List.exists_cons_of_ne_nil hne
    subst hvs
    have hv₀ : v₀ ∈ v₀ :: vs' := by simp
    have hpred : ∀ v ∈ v₀ :: vs', ∃ u ∈ v₀ :: vs', (u, v) ∈ es := by
      intro v hv
      by_cases hcon : ∃ u ∈ v₀ :: vs', (u, v) ∈ es
      · exact hcon
      · exfalso
        have hcon' : ∀ u ∈ v₀ :: vs', (u, v) ∉ es := by
          intro u hu huv
          exact hcon ⟨u, hu, huv⟩
        exact hsrc ⟨v, hv, hcon'⟩
    have hlen : (chainFrom (v₀ :: vs') es (v₀ :: vs').length v₀).length
        = (v₀ :: vs').length + 1 :=
      chainFrom_length hpred hv₀
    have hmem : ∀ x ∈ chainFrom (v₀ :: vs') es (v₀ :: vs').length v₀,
        x ∈ v₀ :: vs' :=
      chainFrom_mem hv₀
    have hchain :
        IsChain es (chainFrom (v₀ :: vs') es (v₀ :: vs').length v₀) :=
      chainFrom_isChain
    have hnd :
        ¬ (chainFrom (v₀ :: vs') es (v₀ :: vs').length v₀).Nodup := by
      intro hnd
      have hle := nodup_length_le hnd hmem
      omega
    obtain ⟨w, hwmem, hw⟩ := chain_repeat_cycle hchain hnd
    have hwvs : w ∈ v₀ :: vs' := hmem w hwmem
    exact hAcyc w hwvs hw

/-- `u` appears strictly before `v` in `order`. -/
def Before (u v : String) (order : List String) : Prop :=
  ∃ l1 l2, order = l1 ++ u :: l2 ∧ v ∈ l2

/-- A topological ordering relative to a vertex list and edge list:
    duplicate-free, covering the vertices, contained in them, and
    every edge (with both endpoints in the list) goes forward. -/
def IsTopoOrderOf (vs : List String) (es : List (String × String))
    (order : List String) : Prop :=
  order.Nodup ∧ (∀ v ∈ vs, v ∈ order) ∧ (∀ v ∈ order, v ∈ vs) ∧
    (∀ u v, (u, v) ∈ es → u ∈ vs → v ∈ vs → Before u v order)

/-- A topological ordering of a graph: duplicate-free, covering the
    vertices, and every edge goes forward. -/
def IsTopoOrder (g : Graph) (order : List String) : Prop :=
  order.Nodup ∧ (∀ v ∈ g.vertices, v ∈ order) ∧
    (∀ u v, (u, v) ∈ g.edges → Before u v order)

/-- A vertex cannot appear in both sides of a duplicate-free split. -/
theorem not_mem_of_nodup_append {x : String} {l1 l2 : List String}
    (h : (l1 ++ x :: l2).Nodup) : x ∉ l1 ∧ x ∉ l2 := by
  induction l1 with
  | nil =>
    constructor
    · simp
    · simp only [List.nil_append] at h
      rw [List.nodup_cons] at h
      exact h.1
  | cons y rest ih =>
    have h' : (y :: (rest ++ x :: l2)).Nodup := h
    rw [List.nodup_cons] at h'
    obtain ⟨hynot, hnd⟩ := h'
    obtain ⟨ihrest, ihl2⟩ := ih hnd
    constructor
    · intro hmem
      rw [List.mem_cons] at hmem
      rcases hmem with h' | h'
      · subst h'
        exact hynot (List.mem_append_right _ List.mem_cons_self)
      · exact ihrest h'
    · exact ihl2

/-- In a duplicate-free split, no element of the right part lies in
    the left part. -/
theorem not_mem_left_of_nodup_append {x : String} {l1 l2 : List String}
    (h : (l1 ++ x :: l2).Nodup) : ∀ v ∈ l2, v ∉ l1 := by
  induction l1 with
  | nil =>
    intro v _ hmem
    simp at hmem
  | cons y rest ih =>
    intro v hv hmem
    have h' : (y :: (rest ++ x :: l2)).Nodup := h
    rw [List.nodup_cons] at h'
    obtain ⟨hynot, hnd⟩ := h'
    have hvrest : v ∉ rest := ih hnd v hv
    rw [List.mem_cons] at hmem
    rcases hmem with rfl | hmem
    · exact hynot (List.mem_append_right _ (List.mem_cons_of_mem x hv))
    · exact hvrest hmem

/-- (a) An acyclic graph has a topological ordering. Proved by
    induction on the number of vertices: remove a source, order the
    rest, and prepend the source. -/
theorem exists_topoOrder_aux :
    ∀ (n : Nat) (vs : List String) (es : List (String × String)),
    vs.length ≤ n → vs.Nodup → (∀ v ∈ vs, ¬ Reaches es v v) →
    ∃ order, IsTopoOrderOf vs es order := by
  intro n
  induction n with
  | zero =>
    intro vs es hlen _ _
    have hvs : vs = [] := by
      cases vs with
      | nil => rfl
      | cons x rest =>
        simp only [List.length_cons] at hlen
        omega
    subst hvs
    exact ⟨[], by simp [IsTopoOrderOf]⟩
  | succ n ih =>
    intro vs es hlen hnd hacyc
    by_cases hvs : vs = []
    · subst hvs
      exact ⟨[], by simp [IsTopoOrderOf]⟩
    · obtain ⟨s, hs, hsrc⟩ := exists_source hnd hacyc hvs
      have hnd' : (eraseStr s vs).Nodup := nodup_eraseStr hnd
      have hlen' : (eraseStr s vs).length ≤ n := by
        have h1 : (eraseStr s vs).length + 1 = vs.length :=
          length_eraseStr hnd hs
        omega
      have hacyc' : ∀ v ∈ eraseStr s vs, ¬ Reaches es v v := by
        intro v hv hreach
        exact hacyc v (mem_of_mem_eraseStr hv) hreach
      obtain ⟨order', htopo'⟩ := ih (eraseStr s vs) es hlen' hnd' hacyc'
      obtain ⟨hndO, hcovO, hsubO, hbeforeO⟩ := htopo'
      refine ⟨s :: order', ?_⟩
      refine ⟨?_, ?_, ?_, ?_⟩
      · rw [List.nodup_cons]
        constructor
        · intro hmem
          have hs' := hsubO s hmem
          exact (not_mem_eraseStr_self hnd) hs'
        · exact hndO
      · intro v hv
        by_cases hveq : v = s
        · subst hveq
          simp
        · have hv' : v ∈ eraseStr s vs :=
            (mem_eraseStr_of_ne hnd hveq).mpr hv
          exact List.mem_cons_of_mem s (hcovO v hv')
      · intro v hv
        by_cases hveq : v = s
        · subst hveq
          exact hs
        · have hvord : v ∈ order' := by
            rw [List.mem_cons] at hv
            rcases hv with rfl | hvord
            · exact absurd rfl hveq
            · exact hvord
          exact mem_of_mem_eraseStr (hsubO v hvord)
      · intro u v huv hu hv
        by_cases hueq : u = s
        · subst u
          refine ⟨[], order', by simp, ?_⟩
          apply hcovO
          have hvne : v ≠ s := by
            intro hveq
            rw [hveq] at huv
            exact hacyc s hs (Reaches.edge huv)
          exact (mem_eraseStr_of_ne hnd hvne).mpr hv
        · by_cases hveq : v = s
          · subst hveq
            exact absurd huv (hsrc u hu)
          · have hu' : u ∈ eraseStr s vs :=
              (mem_eraseStr_of_ne hnd hueq).mpr hu
            have hv' : v ∈ eraseStr s vs :=
              (mem_eraseStr_of_ne hnd hveq).mpr hv
            obtain ⟨l1, l2, hord, hvin⟩ := hbeforeO u v huv hu' hv'
            exact ⟨s :: l1, l2, by rw [List.cons_append, hord], hvin⟩

/-- (a) An acyclic graph whose edge endpoints are vertices has a
    topological ordering. -/
theorem exists_topoOrder (g : Graph) (hnd : g.vertices.Nodup)
    (hwf : ∀ e ∈ g.edges, e.1 ∈ g.vertices ∧ e.2 ∈ g.vertices)
    (hacyc : ∀ v ∈ g.vertices, ¬ Reaches g.edges v v) :
    ∃ order, IsTopoOrder g order := by
  obtain ⟨order, htopo⟩ := exists_topoOrder_aux g.vertices.length
    g.vertices g.edges (Nat.le_refl _) hnd hacyc
  obtain ⟨hndO, hcovO, _, hbeforeO⟩ := htopo
  refine ⟨order, hndO, hcovO, ?_⟩
  intro u v huv
  obtain ⟨hu, hv⟩ := hwf (u, v) huv
  exact hbeforeO u v huv hu hv

/-- (b) Every topological ordering respects the dependency invariant:
    ∀ (u,v) ∈ E, τ(u) < τ(v), where τ is the position in the order. -/
theorem topoOrder_respects_edges {g : Graph} {order : List String}
    (h : IsTopoOrder g order) :
    ∀ u v, (u, v) ∈ g.edges → posOf u order < posOf v order := by
  intro u v huv
  obtain ⟨hndO, _, hbeforeO⟩ := h
  obtain ⟨l1, l2, hord, hvin⟩ := hbeforeO u v huv
  have hnd : (l1 ++ u :: l2).Nodup := by rw [← hord]; exact hndO
  obtain ⟨hu1, hu2⟩ := not_mem_of_nodup_append hnd
  have hv1 : v ∉ l1 := not_mem_left_of_nodup_append hnd v hvin
  have hvne : v ≠ u := by
    intro hveq
    subst hveq
    exact hu2 hvin
  have hposu : posOf u order = l1.length := by
    rw [hord, posOf_append]
    simp only [hu1, ite_false]
    simp [posOf]
  have hposv : posOf v order = l1.length + posOf v l2 + 1 := by
    rw [hord, posOf_append]
    simp only [hv1, ite_false]
    rw [posOf_cons_ne hvne]
    omega
  omega

end ConstraintHarness

