unit GB0078D2A4;
{$G+}
interface
uses GC0078D2A4;
type
PVec3 = ^TVec3;
TU = class(TObject)
  procedure dep_007B3C28;
  procedure dep_007B40C4(var V: TVec3);
end;
TL = class(TObject)
  F4: Integer;
  F8: Pointer;
  FC: Integer;
  function dep_0089DF30(I: Integer): TU;
end;
TG = class(TObject)
  F4: Integer;
  F8: TL;
  Pad0: array[0..$6C-$C-1] of Byte;
  F6C: TVec3;
end;
TX = class;
TF8 = class(TObject)
  Pad0: array[0..$6C-5] of Byte;
  F6C: TX;
end;
TX = class(TObject)
  F4: Integer;
  F8: TF8;
  function dep_0078A03C(I: Integer): TG;
  function sub_0078D2A4(A, B: Integer; S: Single): Byte;
end;
var dep_008FC308: PVec3;
procedure dep_004A23F8(var A: TVec3; const B: TVec3);
procedure dep_004A35D4(var A: TVec3; S: Single);
function dep_004A368C(const A: TVec3; S: Single): TVec3;
procedure dep_004A3A84(var V: TVec3; const Axis: TVec3; Angle: Single);
function dep_00510414(const A, B, C: TVec3; S: Single): Boolean;
procedure dep_004A2504(const A, B: TVec3; var R: TVec3);
function dep_004A3528(const A, B: TVec3): Single;
implementation
procedure TU.dep_007B3C28; begin end;
procedure TU.dep_007B40C4(var V: TVec3); begin end;
function TL.dep_0089DF30(I: Integer): TU; begin Result := nil; end;
function TX.dep_0078A03C(I: Integer): TG; begin Result := nil; end;
procedure dep_004A23F8(var A: TVec3; const B: TVec3); begin end;
procedure dep_004A35D4(var A: TVec3; S: Single); begin end;
function dep_004A368C(const A: TVec3; S: Single): TVec3; begin end;
procedure dep_004A3A84(var V: TVec3; const Axis: TVec3; Angle: Single); begin end;
function dep_00510414(const A, B, C: TVec3; S: Single): Boolean; begin Result := False; end;
procedure dep_004A2504(const A, B: TVec3; var R: TVec3); begin end;
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
function TX.sub_0078D2A4(A, B: Integer; S: Single): Byte;
var GA, GB: TG; C1, C2, D, E, F, V: TVec3; I: Integer; U: TU;
begin
  B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B;
  GA := dep_0078A03C(A);
  GB := F8.F6C.dep_0078A03C(B);
  if (GA <> nil) and (GB <> nil) then begin
    C1 := dep_008FC308^;
    for I := 0 to GA.F8.FC - 1 do begin
      U := GA.F8.dep_0089DF30(I);
      U.dep_007B3C28;
      U.dep_007B40C4(V);
      dep_004A23F8(C1, V);
    end;
    if GA.F8.FC > 0 then
      dep_004A35D4(C1, 1 / GA.F8.FC);
    C2 := dep_008FC308^;
    for I := 0 to GB.F8.FC - 1 do begin
      U := GB.F8.dep_0089DF30(I);
      U.dep_007B3C28;
      U.dep_007B40C4(V);
      dep_004A23F8(C2, V);
    end;
    if GB.F8.FC > 0 then
      dep_004A35D4(C2, 1 / GB.F8.FC);
    D := GA.F6C;
    E := dep_004A368C(D, -1);
    F := D;
    dep_004A3A84(F, dep_008F4A74, Pi / 2);
    if dep_00510414(C1, D, C2, S) then
      Result := 2
    else if dep_00510414(C1, E, C2, S) then
      Result := 0
    else begin
      dep_004A2504(C2, C1, V);
      if dep_004A3528(F, V) >= 0 then
        Result := 3
      else
        Result := 1;
    end;
  end;
end;
end.
