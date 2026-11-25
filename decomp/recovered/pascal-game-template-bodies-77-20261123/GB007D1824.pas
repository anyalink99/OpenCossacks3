unit GB007D1824;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVR = ^TVR;
TVR = record F0: Integer; F4: TVec3; end;
TV = class(TObject)
  function dep_00890D28: TVec3;
end;
TAC = class(TObject)
  Pad0: array[0..$90-5] of Byte;
  F90: Single;
  F94: Single;
  F98: Boolean;
end;
T8 = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TV;
  Pad1: array[0..$AC-$48-1] of Byte;
  FAC: TAC;
end;
TC = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): PVR;
end;
TX = class(TObject)
  F4: Integer;
  F8: T8;
  FC: TC;
  Pad0: array[0..$1C-$10-1] of Byte;
  F1C: Boolean;
  Pad1: array[0..$20-$1D-1] of Byte;
  F20: TVec3;
  Pad2: array[0..$3C-$2C-1] of Byte;
  F3C: Single;
  F40: Integer;
  F44: Integer;
  Pad3: array[0..$12C-$48-1] of Byte;
  F12C: Integer;
  function dep_007D1E2C: Integer;
  function sub_007D1824: Boolean;
end;
procedure dep_004A21B4(var R: TVec3; const V: TVec3);
function dep_004A3910(const A, B: TVec3): Single;
function dep_004A31C8(A, B: Single): Single;
implementation
function TV.dep_00890D28: TVec3; begin end;
function TC.dep_0089DF30(I: Integer): PVR; begin Result := nil; end;
function TX.dep_007D1E2C: Integer; begin Result := 0; end;
procedure dep_004A21B4(var R: TVec3; const V: TVec3); begin end;
function dep_004A3910(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A31C8(A, B: Single): Single; begin Result := 0; end;
function TX.sub_007D1824: Boolean;
var S: Single; A: TVec3; B: TVec3; C: TVec3; T: TAC;
begin
  if F1C then Result := False
  else if F12C >= 0 then begin
    C := F8.F44.dep_00890D28;
    dep_004A21B4(A, C);
    A.Y := 0;
    B := F20;
    B.Y := 0;
    Result := dep_004A3910(B, A) < F3C;
  end
  else if FC.FC <= F44 then Result := True
  else if (F44 = dep_007D1E2C) and (F44 >= 0) then begin
    C := F8.F44.dep_00890D28;
    dep_004A21B4(A, C);
    A.Y := 0;
    B := FC.dep_0089DF30(F44).F4;
    B.Y := 0;
    T := F8.FAC;
    if (T <> nil) and T.F98 then S := dep_004A31C8(T.F90, T.F94) else S := 0;
    if dep_004A3910(B, A) < F3C + S then Result := True else Result := False;
  end
  else Result := False;
end;
end.
