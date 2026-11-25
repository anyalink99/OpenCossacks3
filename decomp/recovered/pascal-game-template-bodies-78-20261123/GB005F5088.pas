unit GB005F5088;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TG = record A, B: Integer; end;
PG = ^TG;
TS = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TVec4;
end;
TB18 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TS;
end;
TR = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TB18;
end;
TQ = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TR;
end;
TA = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: PG;
end;
TB = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TB18;
  Pad1: array[0..39] of Byte;
  F44: TQ;
  procedure dep_004EF810(A: TA);
  procedure dep_004EFAFC(A: TA);
end;
TX = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: Integer;
  Pad1: array[0..51] of Byte;
  FD8: Single;
  Pad2: array[0..179] of Byte;
  F190: Integer;
  Pad3: array[0..223] of Byte;
  F274: Integer;
  F278: Integer;
  F27C: Integer;
  function dep_005F5AE4: Integer;
  procedure sub_005F5088(A: TA; B: TB; Row: Integer);
end;
var dep_008FC430: ^Single;
function dep_0043A13C(A, B: Integer): Integer;
procedure dep_0088F0F0(const G: TG; B: Byte);
procedure dep_0088FB78(const G: TG; A, B: Byte);
procedure dep_0088FC8C(const G: TG; A, B: Integer);
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFC6C(M: Integer); stdcall;
procedure dep_004AFDFC(S, T: Single); stdcall;
procedure dep_004AFE7C(X, Y: Single); stdcall;
procedure dep_004AFCD4; stdcall;
implementation
procedure TB.dep_004EF810(A: TA); begin end;
procedure TB.dep_004EFAFC(A: TA); begin end;
function TX.dep_005F5AE4: Integer; begin Result := 0; end;
function dep_0043A13C(A, B: Integer): Integer; begin Result := 0; end;
procedure dep_0088F0F0(const G: TG; B: Byte); begin end;
procedure dep_0088FB78(const G: TG; A, B: Byte); begin end;
procedure dep_0088FC8C(const G: TG; A, B: Integer); begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_004AFC6C(M: Integer); stdcall; begin end;
procedure dep_004AFDFC(S, T: Single); stdcall; begin end;
procedure dep_004AFE7C(X, Y: Single); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure TX.sub_005F5088(A: TA; B: TB; Row: Integer);
var Col: TVec4;
begin
  if Row < F278 then Exit;
  if Row > dep_0043A13C(F278 + F274 - 1, dep_005F5AE4 - 1) then Exit;
  Row := -(Row - F278) * F27C + F190;
  B.dep_004EF810(A);
  if 1 - dep_008FC430^ > FD8 then begin
    dep_0088F0F0(A.F64^, 2);
    dep_0088F0F0(A.F64^, 0);
    dep_0088FB78(A.F64^, 6, 7);
    dep_0088FC8C(A.F64^, $408, $1602);
    if B.F44 <> nil then
      Col := B.F44.F18.F18.F1C.F18
    else
      Col := B.F18.F1C.F18;
    Col.W := Col.W * FD8;
    dep_004AFCA4(@Col);
  end;
  dep_004AFC6C(7);
  dep_004AFDFC(0, 0);
  dep_004AFE7C(0, Row);
  dep_004AFDFC(0, -1);
  dep_004AFE7C(0, Row - F27C);
  dep_004AFDFC(1, -1);
  dep_004AFE7C(FA0, Row - F27C);
  dep_004AFDFC(1, 0);
  dep_004AFE7C(FA0, Row);
  dep_004AFCD4;
  B.dep_004EFAFC(A);
end;
end.
