unit GB0078D8D8;
interface
type
TT = class(TObject)
  procedure dep_007059F0(const A: array of Pointer);
end;
TL = class(TObject)
  Pad: array[4..$13] of Byte;
  F14: TT;
end;
TF14 = class(TObject)
  F4: Pointer;
end;
TX = class(TObject)
  F4: Integer;
  Pad: array[8..$13] of Byte;
  F14: TF14;
  Pad2: array[$18..$27] of Byte;
  F28: TL;
  procedure sub_0078D8D8;
end;
implementation
procedure TT.dep_007059F0(const A: array of Pointer); begin end;
procedure TX.sub_0078D8D8;
var A: array of Pointer;
begin
  if (F28 <> nil) and (F28.F14 <> nil) then begin
    SetLength(A, 2);
    A[0] := F14.F4;
    A[1] := @F4;
    F28.F14.dep_007059F0(A);
  end;
end;
end.
