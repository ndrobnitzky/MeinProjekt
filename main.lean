# hier fehlt xyz
import Mathlib

theorem even_of_even_square (n : Nat) (h : Even (n ^ 2)) : Even n := by
  rcases Nat.even_or_odd n with hn | hn
  · exact hn
  · rcases hn with ⟨k, rfl⟩
    rcases h with ⟨m, hm⟩
    have hodd : Odd ((2 * k + 1) ^ 2) :=
      ⟨2 * k ^ 2 + 2 * k, by ring⟩
    rcases hodd with ⟨q, hq⟩
    omega
