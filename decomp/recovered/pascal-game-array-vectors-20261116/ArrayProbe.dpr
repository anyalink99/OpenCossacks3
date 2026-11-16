library ArrayProbe;
uses ArrayVectors;
var Keep: array[0..6] of Pointer;
begin
  Keep[0]:=@ArrayVectors.ArrayAffineVectorGetValueByIndex;
  Keep[1]:=@ArrayVectors.ArrayAffineVectorPop;
  Keep[2]:=@ArrayVectors.ArrayFlip;
  Keep[3]:=@ArrayVectors.ArraySort;
  Keep[4]:=Pointer(TIntArrayView);
  Keep[5]:=Pointer(TVectorArrayView);
  Keep[6]:=Pointer(TScriptRootView);
end.
