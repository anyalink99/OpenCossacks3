unit GB0053D13C;
interface
type
TV0053D13C = class;
TW0053D13C_1 = class;
TW0053D13C_2 = class;
TW0053D13C_3 = class;
TV0053D13C = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  Pad1: array[0..63] of Byte;
  F4C: TW0053D13C_1;
  procedure sub_0053D13C(A: TW0053D13C_3; var B: AnsiString);
end;
TW0053D13C_1 = class(TObject)
  function dep_0053C20C: Integer;
  function dep_0053C1F8(P0: Integer): TW0053D13C_2;
end;
TW0053D13C_2 = class(TObject)
  F4: AnsiString;
  F8: Integer;
end;
TW0053D13C_3 = class(TObject)
  function dep_0040BE30(P0: Integer): Boolean;
end;
implementation
function TW0053D13C_1.dep_0053C20C: Integer;
begin Result := 0; end;
function TW0053D13C_1.dep_0053C1F8(P0: Integer): TW0053D13C_2;
begin Result := nil; end;
function TW0053D13C_3.dep_0040BE30(P0: Integer): Boolean;
begin Result := False; end;
procedure TV0053D13C.sub_0053D13C(A: TW0053D13C_3; var B: AnsiString);
var L0: Integer; I1: Integer;
begin
  B := F8;
  L0 := F4C.dep_0053C20C;
  for I1 := 0 to (L0 - 1) do begin
if A.dep_0040BE30(F4C.dep_0053C1F8(I1).F8) then begin
B := F4C.dep_0053C1F8(I1).F4;
Break;
end;
end;
end;
end.
