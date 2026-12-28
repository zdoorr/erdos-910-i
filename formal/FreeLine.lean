import Erdos910iFull
import Mathlib.GroupTheory.FreeGroup.Basic
import Mathlib.Topology.Separation.GDelta

/- A statement in the ordinary language of subsets and homeomorphisms
   of the real line. No addresses, ultrafilters or palettes in its type. -/
open Set Topology
noncomputable section
namespace ZFC910.Digit

theorem allCells {x : X} {t : ℝ} (h : ∀ n, t ∈ cell (n+1) x) : plot x = t := by
  have pin (q : ℚ) (k : ∀ n, (q:ℝ) ∈ cell (n+1) x) : plot x = (q:ℝ) := by
    have eq : x = (ratPin q).val := by
      funext i
      have a := k i
      rw [← atRat] at a
      exact (cellTest.mp a) i (by omega)
    exact (congrArg plot eq).trans (atRat _)
  rcases lt_trichotomy (plot x) t with l|e|r
  · obtain ⟨q,u,v⟩ := exists_rat_btwn l
    exact False.elim (u.ne (pin q (fun n => ⟨(inSelf n x).1.trans u,v.trans (h n).2⟩)))
  · exact e
  · obtain ⟨q,u,v⟩ := exists_rat_btwn r
    exact False.elim (v.ne (pin q (fun n => ⟨(h n).1.trans u,v.trans (inSelf n x).2⟩)).symm)

theorem fullRange : range plot = ⋂ n : ℕ, ⋃ x : X, cell (n+1) x := by
  ext t
  rw [mem_iInter]
  constructor
  · rintro ⟨x,rfl⟩ n
    exact mem_iUnion.mpr ⟨x,inSelf _ _⟩
  intro h
  choose y hy using fun n => mem_iUnion.mp (h n)
  let x : X := fun i => y i i
  refine ⟨x,allCells ?_⟩
  intro n
  have e : Pre (n+1) x (y n) := by
    intro i hi
    have op : IsOpen (cell (i+1) (y i) ∩ cell (n+1) (y n)) := isOpen_Ioo.inter isOpen_Ioo
    obtain ⟨a,b,⟨l,r⟩,sub⟩ := mem_nhds_iff_exists_Ioo_subset.mp
      (op.mem_nhds (show t ∈ _ from ⟨hy i,hy n⟩))
    obtain ⟨q,p,u⟩ := exists_rat_btwn (l.trans r)
    have m := sub (show (q:ℝ) ∈ Ioo a b from ⟨p,u⟩)
    rw [←atRat] at m
    exact ((cellTest.mp m.1) i (by omega)).trans ((cellTest.mp m.2) i hi).symm
  rw [sameCell e]
  exact hy n

theorem wildRange : range wild = range plot ∩ (range (fun q : ℚ => (q:ℝ)))ᶜ := by
  ext t
  constructor
  · rintro ⟨x,rfl⟩
    refine ⟨⟨x.val,rfl⟩,?_⟩
    rintro ⟨q,hq⟩
    exact x.property (atMark.mpr ⟨q,hq.symm⟩)
  · rintro ⟨⟨x,rfl⟩,no⟩
    refine ⟨⟨x,?_⟩,rfl⟩
    intro h
    obtain ⟨q,e⟩ := atMark.mp h
    exact no ⟨q,e.symm⟩

theorem wildG : IsGδ (range wild) := by
  rw [wildRange,fullRange]
  exact (IsGδ.iInter_of_isOpen (fun _ => isOpen_iUnion fun _ => isOpen_Ioo)).inter
    (countable_range _).isGδ_compl

theorem denseRangeWild : Dense (range wild) := by
  intro t
  apply mem_closure_iff.mpr
  intro W op ht
  obtain ⟨a,b,⟨l,r⟩,sub⟩ := mem_nhds_iff_exists_Ioo_subset.mp (op.mem_nhds ht)
  obtain ⟨x,hx⟩ := denseWild a b (l.trans r)
  exact ⟨_,sub hx,mem_range_self _⟩

def TwoColors (c : ℚ → Bool) : Prop :=
  ∀ a b : ℝ, a < b → ∀ k, ∃ q : ℚ, (q:ℝ) ∈ Ioo a b ∧ c q = k

structure RealRequest where
  up : Bool
  src : ℚ → Bool
  dst : ℚ → Bool
  left : TwoColors src
  right : TwoColors dst

def number (x : Pin) : ℚ := Classical.choose (atMark.mp x.property)
theorem ratPinNumber (q : ℚ) : number (ratPin q) = q := by
  apply Rat.cast_injective (α := ℝ)
  exact (Classical.choose_spec (atMark.mp (ratPin q).property)).symm.trans (atRat q)

theorem cylinderDense {c} (h : TwoColors c) : DenseTwo (c ∘ number) := by
  intro x n b
  have hx := inSelf n x
  obtain ⟨q,hq,e⟩ := h _ _ (hx.1.trans hx.2) b
  rw [← atRat] at hq
  exact ⟨ratPin q,(cellTest.mp hq).down (Nat.le_succ _),by simp [ratPinNumber,e]⟩

def RealRequest.asProblem (r : RealRequest) : Problem :=
  ⟨r.up,_,_,cylinderDense r.left,cylinderDense r.right⟩

theorem asProblemInj : Function.Injective RealRequest.asProblem := by
  intro r s h
  have a : r.up = s.up := congrArg Problem.up h
  have b : r.src = s.src := by
    funext q
    simpa [RealRequest.asProblem,ratPinNumber] using congrFun (congrArg Problem.source h) (ratPin q)
  have d : r.dst = s.dst := by
    funext q
    simpa [RealRequest.asProblem,ratPinNumber] using congrFun (congrArg Problem.target h) (ratPin q)
  cases r; cases s
  simp only at a b d
  congr

theorem simultaneousRealLine :
    ∃ (W : Set ℝ) (g : RealRequest → ℝ ≃ₜ ℝ) (p : RealRequest → ℚ ≃ ℚ),
      Dense W ∧ IsGδ W ∧ (∀ q : ℚ, (q:ℝ) ∉ W) ∧
      (∀ r x y, x < y ↔ if r.up then g r x < g r y else g r y < g r x) ∧
      (∀ r (q : ℚ), g r q = (p r q:ℝ) ∧ r.src q = r.dst (p r q)) ∧
      (∀ r, g r '' W = W) ∧
      ∀ (V : Type) (_ : V) (act : RealRequest → V ≃ V), ∃ h : ℝ → V,
        ∀ r x, x ∈ W → h (g r x) = act r (h x) := by
  obtain ⟨g,p,dir,c,inv,work⟩ := realCommon
  refine ⟨range wild,g ∘ RealRequest.asProblem,p ∘ RealRequest.asProblem,
    denseRangeWild,wildG,?_,fun r => dir r.asProblem,?_,fun r => inv r.asProblem,?_⟩
  · rw [wildRange]
    exact fun q h => h.2 (mem_range_self _)
  · intro r q
    exact ⟨(c r.asProblem q).1,by
      simpa [RealRequest.asProblem,ratPinNumber] using (c r.asProblem q).2⟩
  · intro V seed act
    let action := Function.extend RealRequest.asProblem act (fun _ => Equiv.refl _)
    obtain ⟨h,k⟩ := work V seed action
    refine ⟨h,?_⟩
    intro r x hx
    have e := k r.asProblem x hx
    unfold action at e
    rw [asProblemInj.extend_apply] at e
    exact e

theorem rationalDense {c : X → Bool} (h : DenseMark c) :
    TwoColors (fun q => c (ratPin q)) := by
  intro a b ab k
  obtain ⟨q,aq,qb⟩ := exists_rat_btwn ab
  obtain ⟨r,qr,rb⟩ := exists_rat_btwn qb
  obtain ⟨i,p,e⟩ := qlt.mpr (Rat.cast_lt.mp qr)
  change Pre i (ratPin q).val (ratPin r).val at p
  change (ratPin q).val i < (ratPin r).val i at e
  obtain ⟨z,u,v⟩ := exists_between e
  obtain ⟨x,hx,pre,col⟩ := h (changeAt (ratPin q) i z) (i+1) k
  have y := pre i (by omega)
  rw [here] at y
  have atI := pre.down (Nat.le_succ i)
  have lx := less ((agree _ _ _).symm.trans atI) (u.trans_eq y)
  have rx := less ((atI.symm.trans (agree _ _ _)).trans p) (y.symm.trans_lt v)
  obtain ⟨s,hs⟩ := atMark.mp hx
  have same : x = (ratPin s).val := plotInj (hs.trans (atRat _).symm)
  rw [atRat,hs] at lx rx
  exact ⟨s,⟨aq.trans lx,rx.trans rb⟩,(congrArg c same.symm).trans col⟩

theorem inhabitedRequests : Nonempty RealRequest :=
  ⟨⟨true,_,_,rationalDense endDense,rationalDense endDense⟩⟩

/-- A stronger freeness conclusion in the usual group-theoretic sense.
    The common invariant set is independent of the word. -/
theorem freeRealLine :
    ∃ (W : Set ℝ) (ρ : FreeGroup RealRequest →* (ℝ ≃ₜ ℝ)) (p : RealRequest → ℚ ≃ ℚ),
      Dense W ∧ IsGδ W ∧ (∀ q : ℚ, (q:ℝ) ∉ W) ∧
      (∀ r x y, let g := ρ (FreeGroup.of r)
                x < y ↔ if r.up then g x < g y else g y < g x) ∧
      (∀ r (q : ℚ), ρ (FreeGroup.of r) q = (p r q:ℝ) ∧ r.src q = r.dst (p r q)) ∧
      ∀ w x, x ∈ W → ρ w x ∈ W ∧ (ρ w x = x → w = 1) := by
  obtain ⟨W,g,p,d,G,m,dir,c,inv,work⟩ := simultaneousRealLine
  let ρ : FreeGroup RealRequest →* (ℝ ≃ₜ ℝ) := FreeGroup.lift g
  have eq (r) : ρ (FreeGroup.of r) = g r := FreeGroup.lift_apply_of
  obtain ⟨h,k⟩ := work (FreeGroup RealRequest) 1 (fun r => Equiv.mulLeft (FreeGroup.of r))
  have all (w : FreeGroup RealRequest) :
      ∀ x ∈ W, ρ w x ∈ W ∧ h (ρ w x) = w * h x := by
    induction w using FreeGroup.induction_on with
    | one => intro x hx; simp [hx]
    | of r =>
      intro x hx
      rw [eq]
      exact ⟨(inv r) ▸ mem_image_of_mem (g r) hx,k r x hx⟩
    | inv_of r _ =>
      intro x hx
      rw [map_inv,eq,Homeomorph.inv_apply]
      obtain ⟨y,hy,rfl⟩ := (show x ∈ g r '' W from (inv r).symm ▸ hx)
      rw [Homeomorph.symm_apply_apply]
      have e : h (g r y) = FreeGroup.of r * h y := k r y hy
      exact ⟨hy,by rw [e,inv_mul_cancel_left]⟩
    | mul a b ha hb =>
      intro x hx
      rw [map_mul,Homeomorph.mul_apply]
      obtain ⟨u,v⟩ := hb x hx
      obtain ⟨s,t⟩ := ha _ u
      exact ⟨s,by rw [t,v,mul_assoc]⟩
  refine ⟨W,ρ,p,d,G,m,?_,?_,?_⟩
  · intro r x y
    dsimp only
    rw [eq]
    exact dir _ _ _
  · intro r q
    rw [eq]
    exact c _ _
  · intro w x hx
    obtain ⟨mem,e⟩ := all w x hx
    refine ⟨mem,fun fixed => ?_⟩
    rw [fixed] at e
    exact mul_right_cancel (e.symm.trans (one_mul _).symm)

#check @simultaneousRealLine
#check @freeRealLine
#print axioms inhabitedRequests
#print axioms simultaneousRealLine
#print axioms freeRealLine
end ZFC910.Digit
