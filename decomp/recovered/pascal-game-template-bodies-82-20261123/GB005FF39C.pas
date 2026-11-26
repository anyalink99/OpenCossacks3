unit GB005FF39C;
interface
type
TM = class(TObject)
  Pad0: array[0..$10C-5] of Byte;
  F10C: Integer;
  F110: Integer;
  procedure dep_007A60B8(B: Boolean);
end;
TA = class(TObject)
  function dep_00710280: TM;
end;
TOb = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TA;
end;
function dep_00705944: TOb;
procedure sub_005FF39C(A: Integer; B: Integer); stdcall;
implementation
procedure TM.dep_007A60B8(B: Boolean); begin end;
function TA.dep_00710280: TM; begin Result := nil; end;
function dep_00705944: TOb; begin Result := nil; end;
procedure sub_005FF39C(A: Integer; B: Integer); stdcall;
begin
  dep_00705944.F4C.dep_00710280.F10C := A;
  dep_00705944.F4C.dep_00710280.F110 := B;
  dep_00705944.F4C.dep_00710280.dep_007A60B8(True);
end;
end.
