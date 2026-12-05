import Std

def cols: List Char := "roygbv".toList

def dist (x: Nat) (y: Nat) : Nat :=
  if x == y then 6 else (6 + y - x) % 6

def travel (pos : Nat) (pr : List Char) : Nat :=
  match pr  with
  | [] => 0
  | c :: cs =>
      let x := cols.idxOf c
      dist pos x + travel x cs

#eval do
  let pr  := (← IO.FS.readFile "input.txt").trimAscii.toString.toList
  let pr2 := pr.mergeSort (fun a b => dist 0 (cols.idxOf a) >= dist 0 (cols.idxOf b))
  return (travel 0 pr, travel 0 pr2)
