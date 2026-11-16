library ArrayProbe;
uses ScriptArrays;
var Keep: array[0..9] of Pointer;
begin
  Keep[0]:=@ScriptArrays.ArrayAffineVectorDeleteByIndex;
  Keep[1]:=@ScriptArrays.ArrayAffineVectorDeleteByRange;
  Keep[2]:=@ScriptArrays.ArrayAffineVectorSwap;
  Keep[3]:=@ScriptArrays.ArrayDeleteItemByIndex;
  Keep[4]:=@ScriptArrays.ArrayGetValueByIndex;
  Keep[5]:=@ScriptArrays.ArraySetValueByIndex;
  Keep[6]:=@ScriptArrays.ArraySetCount;
  Keep[7]:=Pointer(TIntArrayView);
  Keep[8]:=Pointer(TVectorArrayView);
  Keep[9]:=Pointer(TScriptRootView);
end.
