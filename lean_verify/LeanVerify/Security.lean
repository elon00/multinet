import LeanVerify.Invariants
namespace LeanVerify
theorem multinet_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : multinetMint st amt val = none := by
  simp [multinetMint, hLock]

theorem multinet_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * multinetUnitCostWei) : multinetMint st amt val = none := by
  unfold multinetMint
  simp [Nat.not_le_of_lt hUnder]

theorem multinet_zero_owner_rejected (st : ContractState) :
    multinetAcceptOwner st 0 = none := by
  simp [multinetAcceptOwner]
end LeanVerify
