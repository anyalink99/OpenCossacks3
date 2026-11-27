unit GB007D09E4;
interface
type
TV3 = record X, Y, Z: Single; end;
TK = class(TObject)
  function dep_00872DBC: Double;
end;
TF44 = class(TObject)
  function dep_00890D28: TV3;
  function dep_00890C98: TV3;
  procedure dep_00890C7C(const V: TV3);
end;
TF8 = class(TObject)
  Pad: array[4..$43] of Byte;
  F44: TF44;
  function dep_007CC45C: TV3;
end;
TX = class(TObject)
  F4: Integer;
  F8: TF8;
  Pad: array[$C..$1F] of Byte;
  F20: TV3;
  F2C: Integer;
  F30: Single;
  procedure sub_007D09E4(var D: Double);
end;
function dep_00872CE4: TK;
function dep_005103E0(const A, B: TV3): Single;
function dep_004A27A4(const A, B: TV3; S: Single): TV3;
implementation
function TK.dep_00872DBC: Double; begin Result := 0; end;
function TF44.dep_00890D28: TV3; begin end;
function TF44.dep_00890C98: TV3; begin end;
procedure TF44.dep_00890C7C(const V: TV3); begin end;
function TF8.dep_007CC45C: TV3; begin end;
function dep_00872CE4: TK; begin Result := nil; end;
function dep_005103E0(const A, B: TV3): Single; begin Result := 0; end;
function dep_004A27A4(const A, B: TV3; S: Single): TV3; begin end;
procedure TX.sub_007D09E4(var D: Double);
var L, S: Single; V, W: TV3;
begin
  S := dep_00872CE4.dep_00872DBC * (D * 1000) * F30 / F2C;
  V := F8.F44.dep_00890D28;
  V.Y := 0;
  W := F20;
  W.Y := 0;
  L := dep_005103E0(V, W);
  if L < S then
  begin
    D := (1 - L / S) * D;
    F8.F44.dep_00890C7C(W);
  end
  else
  begin
    D := 0;
    with F8 do
      F44.dep_00890C7C(dep_004A27A4(F44.dep_00890C98, dep_007CC45C, S));
  end;
end;
end.
