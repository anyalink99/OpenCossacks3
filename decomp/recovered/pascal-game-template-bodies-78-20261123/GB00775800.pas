unit GB00775800;
interface
type
TVec3 = array[0..2] of Single;
TQuad = array[0..3] of TVec3;
{$A1}
TRCI = record F0: Integer; end;
T200 = class(TObject)
  procedure dep_00877478(var R: TRCI);
  procedure dep_00877624(var R: TRCI);
end;
TX = class(TObject)
  Pad0: array[0..$A8-$4-1] of Byte;
  FA8: Single;
  FAC: Single;
  Pad1: array[0..$19C-$B0-1] of Byte;
  F19C: TQuad;
  Pad1b: array[0..$1FC-$1CC-1] of Byte;
  F1FC: Boolean;
  Pad1c: array[0..$200-$1FD-1] of Byte;
  F200: T200;
  F204: Integer;
  F208: Integer;
  Pad2: array[0..$210-$20C-1] of Byte;
  F210: Single;
  F214: Single;
  F218: Single;
  procedure sub_00775800(var P1: TRCI);
end;
{$A8}
var
  dep_008FC6BC: Pointer;
function dep_004A6BA4(A, B: Extended): Extended;
procedure dep_004A35D4(var V: TVec3; F: Single);
procedure dep_004AFC6C(Mode: Cardinal); stdcall;
procedure dep_004AFD94(P: Pointer); stdcall;
procedure dep_004AFE7C(X, Y: Single); stdcall;
procedure dep_004AFCD4; stdcall;
implementation
procedure T200.dep_00877478(var R: TRCI); begin end;
procedure T200.dep_00877624(var R: TRCI); begin end;
function dep_004A6BA4(A, B: Extended): Extended; begin Result := 0; end;
procedure dep_004A35D4(var V: TVec3; F: Single); begin end;
procedure dep_004AFC6C(Mode: Cardinal); stdcall; begin end;
procedure dep_004AFD94(P: Pointer); stdcall; begin end;
procedure dep_004AFE7C(X, Y: Single); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure TX.sub_00775800(var P1: TRCI);
var
  A, B, Sc: Single;
  Q: TQuad;
  I: Integer;
begin
  if not F1FC then Exit;
  Q := F19C;
  A := F214 - 0.5;
  B := 0.5 - F218;
  A := A * FA8 * F210;
  B := B * FAC * F210;
  Sc := dep_004A6BA4(FA8 / F204, FAC / F208);
  for I := 0 to 3 do
  begin
    dep_004A35D4(Q[I], F210);
    Q[I][0] := Q[I][0] - A / Sc;
    Q[I][2] := B / Sc + -Q[I][2];
    Q[I][0] := Q[I][0] * Sc;
    Q[I][2] := Q[I][2] * Sc;
  end;
  F200.dep_00877478(P1);
  dep_004AFC6C(1);
  dep_004AFD94(dep_008FC6BC);
  for I := 0 to 3 do
  begin
    dep_004AFE7C(Q[I][0], Q[I][2]);
    dep_004AFE7C(Q[(I + 1) mod 4][0], Q[(I + 1) mod 4][2]);
  end;
  dep_004AFCD4;
  F200.dep_00877624(P1);
end;
end.
