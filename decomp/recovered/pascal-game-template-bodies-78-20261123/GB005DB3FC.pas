unit GB005DB3FC;
interface
type
TSt = (s0, s1, s2, s3, s4, s5, s6, s7);
TSts = set of TSt;
TGLS = record
  Pad0: array[0..$8C-1] of Byte;
  F8C: TSts;
  Pad1: array[0..$114-$8D-1] of Byte;
  F114: Byte;
end;
PGLS = ^TGLS;
TRCI = record
  Pad0: array[0..$3C-1] of Byte;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  Pad1: array[0..$64-$48-1] of Byte;
  F64: PGLS;
  Pad2: array[0..$102-$68-1] of Byte;
  F102: Boolean;
end;
TMat = array[0..15] of Single;
{$A1}
T50 = class(TObject)
  Pad0: array[0..$B0-$4-1] of Byte;
  FB0: TMat;
  function dep_004D1868: Integer;
end;
T5C = class(TObject)
  Pad0: array[0..$50-$4-1] of Byte;
  F50: T50;
end;
TX = class(TObject)
  Pad0: array[0..$5C-$4-1] of Byte;
  F5C: T5C;
  procedure sub_005DB3FC(var R: TRCI);
end;
{$A8}
procedure dep_0088EF90(var S: TGLS; St: Byte);
procedure dep_0088FAF8(var S: TGLS; B: Byte);
procedure dep_0088F0E0(var S: TGLS; St: Byte; B: Boolean);
procedure dep_004AFB34(R, G, B, A: ByteBool); stdcall;
procedure dep_004AFD74(Mode: Cardinal); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFD54(M: Pointer); stdcall;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall;
procedure dep_004AFE74(X, Y, Z: Single); stdcall;
procedure dep_004AFD4C; stdcall;
procedure dep_004AFC6C(Mode: Cardinal); stdcall;
procedure dep_004AFE7C(X, Y: Single); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFDBC; stdcall;
implementation
function T50.dep_004D1868: Integer; begin Result := 0; end;
procedure dep_0088EF90(var S: TGLS; St: Byte); begin end;
procedure dep_0088FAF8(var S: TGLS; B: Byte); begin end;
procedure dep_0088F0E0(var S: TGLS; St: Byte; B: Boolean); begin end;
procedure dep_004AFB34(R, G, B, A: ByteBool); stdcall; begin end;
procedure dep_004AFD74(Mode: Cardinal); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFD54(M: Pointer); stdcall; begin end;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFE74(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFD4C; stdcall; begin end;
procedure dep_004AFC6C(Mode: Cardinal); stdcall; begin end;
procedure dep_004AFE7C(X, Y: Single); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure TX.sub_005DB3FC(var R: TRCI);
var
  A, Bv, C, D, Sc: Single;
  Sv: Byte;
  Fl: Boolean;
begin
  Self := Self; Self := Self; Self := Self; Fl := Fl; Fl := Fl;
  if R.F102 then Exit;
  Fl := s5 in R.F64^.F8C;
  Sv := R.F64^.F114;
  dep_0088EF90(R.F64^, 5);
  dep_0088FAF8(R.F64^, 1);
  dep_004AFB34(False, False, False, False);
  dep_004AFD74($1700);
  dep_004AFDCC;
  dep_004AFD54(@F5C.F50.FB0);
  if R.F44 = 96 then
    Sc := 1
  else
    Sc := R.F44 / 96;
  dep_004AFDEC(2 / R.F3C, 2 / R.F40, 1);
  dep_004AFE74(Sc * 0 - R.F3C * 0.5, R.F40 * 0.5 - (F5C.F50.dep_004D1868 - 1) * Sc, 0);
  dep_004AFD74($1701);
  dep_004AFDCC;
  dep_004AFD4C;
  A := -0.5125 * Sc;
  C := 1.025 * Sc + A;
  Bv := 0.5125 * Sc;
  D := Bv - 1.025 * Sc;
  dep_004AFC6C(7);
  dep_004AFE7C(A, D);
  dep_004AFE7C(C, D);
  dep_004AFE7C(C, Bv);
  dep_004AFE7C(A, Bv);
  dep_004AFCD4;
  dep_004AFDBC;
  dep_004AFD74($1700);
  dep_004AFDBC;
  dep_0088FAF8(R.F64^, Sv);
  dep_0088F0E0(R.F64^, 5, Fl);
  dep_004AFB34(True, True, True, True);
end;
end.
