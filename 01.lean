import Std

def rankedIds (xs : List Nat) : List Nat :=
  xs.foldl (fun acc id => acc.insert id (acc.getD id 0 + 1))
           (∅ : Std.HashMap Nat Nat)
  |>.toList
  |>.mergeSort (·.2 ≥ ·.2)
  |>.map (·.1)

#eval do
  let ids   := (← IO.FS.lines "input.txt") |>.toList |>.map String.toNat!
  let sIds  := rankedIds ids
  let part1 := sIds |>.take 3 |>.prod
  let part2 := sIds |>.drop (sIds.length -3) |>.prod
  return (part1, part2)
