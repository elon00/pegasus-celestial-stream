import LeanVerify.Invariants
namespace LeanVerify
theorem pegasus_celestial_stream_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pegasus_celestial_streamMint st amt val = none := by
  simp [pegasus_celestial_streamMint, hLock]

theorem pegasus_celestial_stream_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pegasus_celestial_streamUnitCostWei) : pegasus_celestial_streamMint st amt val = none := by
  unfold pegasus_celestial_streamMint
  simp [Nat.not_le_of_lt hUnder]

theorem pegasus_celestial_stream_zero_owner_rejected (st : ContractState) :
    pegasus_celestial_streamAcceptOwner st 0 = none := by
  simp [pegasus_celestial_streamAcceptOwner]
end LeanVerify
