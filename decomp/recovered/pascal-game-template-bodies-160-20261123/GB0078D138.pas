unit GB0078D138;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TP2 = class(TObject)
  Pad0: array[0..$48-$4-1] of Byte;
  F48: TVec3;
  procedure dep_007B3C28;
  function dep_007B40C4: TVec3;
end;
T8 = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TP2;
end;
TU = class(TObject)
  Pad0: array[0..$8-$4-1] of Byte;
  F8: T8;
  Pad1: array[0..$6C-$C-1] of Byte;
  F6C: TVec3;
end;
TX = class(TObject)
  function dep_0078A03C(P: Pointer): TU;
  function sub_0078D138(P1: Pointer; P2: TP2; S: Single): Byte;
end;
var dep_008FC308: PVec3;
var dep_008FC6BC: PVec3;
procedure dep_004A23F8(var A: TVec3; const B: TVec3);
procedure dep_004A35D4(var V: TVec3; S: Single);
function dep_004A368C(const A: TVec3; S: Single): TVec3;
procedure dep_004A3A84(var V: TVec3; var Axis: TVec3; Angle: Single);
function dep_00510414(const A, B, C: TVec3; S: Single): Boolean;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A3528(const A, B: TVec3): Single;
implementation
procedure TP2.dep_007B3C28; begin end;
function TP2.dep_007B40C4: TVec3; begin end;
function T8.dep_0089DF30(I: Integer): TP2; begin end;
function TX.dep_0078A03C(P: Pointer): TU; begin end;
procedure dep_004A23F8(var A: TVec3; const B: TVec3); begin end;
procedure dep_004A35D4(var V: TVec3; S: Single); begin end;
function dep_004A368C(const A: TVec3; S: Single): TVec3; begin end;
procedure dep_004A3A84(var V: TVec3; var Axis: TVec3; Angle: Single); begin end;
function dep_00510414(const A, B, C: TVec3; S: Single): Boolean; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A3528(const A, B: TVec3): Single; begin end;
function TX.sub_0078D138(P1: Pointer; P2: TP2; S: Single): Byte;
var
  I: Integer;
  N: Integer;
  C, B, D, E, F: TVec3;
  U: TU;
begin
  U := dep_0078A03C(P1);
  if U = nil then Exit;
  begin
    C := dep_008FC308^;
    for I := 0 to U.F8.FC - 1 do
    begin
      with U.F8.dep_0089DF30(I) do
      begin
        dep_007B3C28;
        dep_004A23F8(C, dep_007B40C4);
      end;
    end;
    N := U.F8.FC;
    if N > 0 then
      dep_004A35D4(C, 1 / N);
    P2.dep_007B3C28;
    B := P2.F48;
    D := U.F6C;
    E := dep_004A368C(D, -1);
    F := D;
    dep_004A3A84(F, dep_008FC6BC^, Pi / 2);
    if dep_00510414(C, D, B, S) then
      Result := 2
    else if dep_00510414(C, E, B, S) then
      Result := 0
    else if dep_004A3528(F, dep_004A2504(B, C)) >= 0 then
      Result := 3
    else
      Result := 1;
  end;
end;
end.
