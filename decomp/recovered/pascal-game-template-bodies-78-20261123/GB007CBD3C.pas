unit GB007CBD3C;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TPt = record X, Y: Integer; end;
{$A1}
TF4 = class(TObject)
  function dep_007D9374(const V: TVec3): TPt;
end;
TD0 = class(TObject)
  F4: TF4;
  Pad0: array[0..$1C-$8-1] of Byte;
  F1C: Integer;
  Pad1: array[0..$24-$20-1] of Byte;
  F24: Byte;
  function dep_0084DF38: Boolean;
  function dep_0084A958(X, Y: Integer): Boolean;
  procedure dep_0084A548(X, Y: Integer);
end;
T44 = class(TObject)
  function dep_00890D28: TVec3;
end;
TX = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: T44;
  Pad1: array[0..$A0-$48-1] of Byte;
  FA0: Boolean;
  Pad2: array[0..$D0-$A1-1] of Byte;
  FD0: TD0;
  function dep_007CC45C: TVec3;
  procedure dep_007CA720(A: TX);
  procedure sub_007CBD3C;
end;
{$A8}
var
  dep_008FA5DC: TD0;
  dep_008FC834: PVec3;
function dep_004A3528(A: TVec3; B: PVec3): Single;
function dep_004A67B8(A: Single): Single;
function dep_004A6520(A: Single): Single;
function dep_004A6A5C(A: Single): Integer;
function dep_004A2A60(A: TVec3; B: PVec3): TVec3;
implementation
function TF4.dep_007D9374(const V: TVec3): TPt; begin end;
function TD0.dep_0084DF38: Boolean; begin Result := False; end;
function TD0.dep_0084A958(X, Y: Integer): Boolean; begin Result := False; end;
procedure TD0.dep_0084A548(X, Y: Integer); begin end;
function T44.dep_00890D28: TVec3; begin end;
function TX.dep_007CC45C: TVec3; begin end;
procedure TX.dep_007CA720(A: TX); begin end;
function dep_004A3528(A: TVec3; B: PVec3): Single; begin Result := 0; end;
function dep_004A67B8(A: Single): Single; begin Result := 0; end;
function dep_004A6520(A: Single): Single; begin Result := 0; end;
function dep_004A6A5C(A: Single): Integer; begin Result := 0; end;
function dep_004A2A60(A: TVec3; B: PVec3): TVec3; begin end;
procedure TX.sub_007CBD3C;
var
  P: TPt;
  V1: TVec3;
  A: Integer;
begin
  if not FA0 then Exit;
  if Pointer(FD0) = Pointer(dep_008FA5DC) then Exit;
  if not FD0.dep_0084DF38 then Exit;
  P := FD0.F4.dep_007D9374(F44.dep_00890D28);
  if FD0.dep_0084A958(P.X, P.Y) then
  begin
    if FD0.F24 and 2 <> 0 then
    begin
      V1 := dep_007CC45C;
      A := dep_004A6A5C(dep_004A6520(dep_004A67B8(dep_004A3528(V1, dep_008FC834))));
      if dep_004A2A60(V1, dep_008FC834).Y < 0 then
        A := 360 - A;
      FD0.F1C := A;
    end;
    FD0.dep_0084A548(P.X, P.Y);
  end
  else
    dep_007CA720(Self);
end;
end.
