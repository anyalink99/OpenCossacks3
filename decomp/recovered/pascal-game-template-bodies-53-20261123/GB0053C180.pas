unit GB0053C180;
interface
type
TW0053C180_0 = class;
TV0053C180 = class;
TW0053C180_2 = class;
TW0053C180_3 = class;
TW0053C180_4 = class;
TW0053C180_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW0053C180_4;
  function dep_0053C20C: Integer;
end;
TV0053C180 = class(TObject)
  procedure dep_0053C244;
  function dep_0053C214: TW0053C180_2;
  procedure sub_0053C180(A: TW0053C180_0);
end;
TW0053C180_2 = class(TObject)
  F4: AnsiString;
  F8: AnsiString;
  FC: Integer;
end;
TW0053C180_3 = class(TObject)
  F4: AnsiString;
  F8: AnsiString;
  FC: Integer;
end;
TW0053C180_4 = class(TObject)
  function dep_0089DF30(P0: Integer): TW0053C180_3;
end;
implementation
function TW0053C180_0.dep_0053C20C: Integer;
begin Result := 0; end;
procedure TV0053C180.dep_0053C244;
begin end;
function TV0053C180.dep_0053C214: TW0053C180_2;
begin Result := nil; end;
function TW0053C180_4.dep_0089DF30(P0: Integer): TW0053C180_3;
begin Result := nil; end;
procedure TV0053C180.sub_0053C180(A: TW0053C180_0);
var L0: Integer; I1: Integer; L2: TW0053C180_2;
begin
  if A = nil then Exit;
  dep_0053C244;
  L0 := A.dep_0053C20C;
  for I1 := 0 to (L0 - 1) do begin
L2 := dep_0053C214;
L2.F4 := A.F8.dep_0089DF30(I1).F4;
L2.F8 := A.F8.dep_0089DF30(I1).F8;
L2.FC := A.F8.dep_0089DF30(I1).FC;
end;
end;
end.
