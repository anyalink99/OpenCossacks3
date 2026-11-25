unit GB00716858;
interface
type
TVec3 = array[0..2] of Single;
TVec4 = array[0..3] of Single;
TPt = record X, Y: Integer; end;
TOE8 = class(TObject)
  Pad0: array[0..$118-5] of Byte;
  F118: Single;
end;
TOR = class(TObject)
  Pad0: array[0..$D4-5] of Byte;
  FD4: Integer;
  FD8: Integer;
  Pad1: array[0..$E8-$DC-1] of Byte;
  FE8: TOE8;
end;
TO54 = class(TObject)
  function dep_0057D220(X, Y: Integer): TVec4;
end;
TV00716858 = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Integer;
  F34: Integer;
  Pad1: array[0..$54-$38-1] of Byte;
  F54: TO54;
  Pad2: array[0..$74-$58-1] of Byte;
  F74: Boolean;
  Pad3: array[0..$8C-$75-1] of Byte;
  F8C: Integer;
  F90: Integer;
  F94: Integer;
  F98: Integer;
  Pad4: array[0..$B4-$9C-1] of Byte;
  FB4: Single;
  FB8: Single;
  FBC: Single;
  Pad5: array[0..$C4-$C0-1] of Byte;
  FC4: TVec3;
  Pad6: array[0..$16C-$D0-1] of Byte;
  F16C: Boolean;
  Pad7: array[0..$17D-$16D-1] of Byte;
  F17D: Boolean;
  function dep_00716420(X, Y: Integer): TVec3;
  function dep_007101F8: TOR;
  procedure sub_00716858(X, Y: Integer);
end;
procedure dep_0050DBDC(var A, B: Single);
function dep_004A6A5C(X: Single): Integer;
procedure dep_004A229C(var V: Single; const S: TVec4);
function dep_0043A184(A, B: Single): Single;
function dep_0043A23C(A, B: Single): Single;
procedure dep_0057A980(var P: TPt);
implementation
function TO54.dep_0057D220(X, Y: Integer): TVec4; begin end;
function TV00716858.dep_00716420(X, Y: Integer): TVec3; begin end;
function TV00716858.dep_007101F8: TOR; begin Result := nil; end;
procedure dep_0050DBDC(var A, B: Single); begin end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
procedure dep_004A229C(var V: Single; const S: TVec4); begin end;
function dep_0043A184(A, B: Single): Single; begin Result := 0; end;
function dep_0043A23C(A, B: Single): Single; begin Result := 0; end;
procedure dep_0057A980(var P: TPt); begin end;
procedure TV00716858.sub_00716858(X, Y: Integer);
var B: Integer; P: TPt; V: TVec3; W: TVec4; A: Integer;
begin
  if F74 then
  begin
    V := dep_00716420(X, Y);
    FC4 := V;
    dep_0050DBDC(FC4[1], FC4[2]);
    if F17D then
      F16C := True
    else
      F16C := (X <> F94) or (Y <> F98);
    A := A; X := X; Y := Y;
    F94 := X;
    F98 := Y;
    A := (dep_004A6A5C(dep_007101F8.FE8.F118 * 2) + dep_007101F8.FD4) div 2;
    B := (dep_004A6A5C(dep_007101F8.FE8.F118 * 2) + dep_007101F8.FD8) div 2;
    W := F54.dep_0057D220(X, Y);
    dep_004A229C(FB4, W);
    FB4 := dep_0043A23C(dep_0043A184(FB4, A), -A);
    FBC := dep_0043A23C(dep_0043A184(FBC, B), -B);
    dep_0057A980(P);
    F8C := F30 - P.X;
    F90 := P.Y - F34;
  end;
end;
end.
