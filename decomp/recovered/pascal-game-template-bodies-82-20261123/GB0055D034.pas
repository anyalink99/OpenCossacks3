unit GB0055D034;
interface
type
TA = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: Pointer;
end;
TRec = record
  F0: TA;
  Pad: array[0..$64-5] of Byte;
  F64: Pointer;
end;
PRec = ^TRec;
TC = class(TObject)
  procedure dep_004F00CC(var R: TRec);
end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TC;
  procedure sub_0055D034(R: PRec);
end;
function dep_004D0890(A: TA): Pointer;
procedure dep_0088F7BC(P: Pointer);
implementation
procedure TC.dep_004F00CC(var R: TRec); begin end;
function dep_004D0890(A: TA): Pointer; begin Result := nil; end;
procedure dep_0088F7BC(P: Pointer); begin end;
procedure TX.sub_0055D034(R: PRec);
var X: Pointer;
begin
  R := R; R := R;
  if F14 <> nil then begin
    if (R.F0 <> nil) and (R.F0.F4C <> nil) then X := dep_004D0890(R.F0) else X := nil;
    if X <> nil then dep_0088F7BC(R.F64) else F14.dep_004F00CC(R^);
  end;
end;
end.
