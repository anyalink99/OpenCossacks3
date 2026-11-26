unit GB007CAA80;
//SYM TX.sub_007CAA80
interface
type
TR = class(TObject)
  procedure dep_0080F710(X, Y, A, B, C: Integer);
  procedure dep_0080F848(X, Y, A, B: Integer);
end;
TG = class(TObject) end;
PG = ^TG;
TF = class(TObject) Pad: array[4..$1B] of Byte; F1C: Single; F20: Single; F24: Single; end;
TX = class(TObject)
  Pad: array[4..$43] of Byte; F44: TF;
  function dep_007CA8AC: Extended;
  function dep_007CA824: Boolean;
  procedure dep_007CBA68(P: Pointer);
  procedure sub_007CAA80(P: Pointer);
end;
var dep_008FC414: PG;
function dep_004A6A5C(X: Single): Integer;
function dep_007101F8(G: TG): TR;
implementation
procedure TR.dep_0080F710(X, Y, A, B, C: Integer); begin end;
procedure TR.dep_0080F848(X, Y, A, B: Integer); begin end;
function TX.dep_007CA8AC: Extended; begin Result := 0; end;
function TX.dep_007CA824: Boolean; begin Result := False; end;
procedure TX.dep_007CBA68(P: Pointer); begin end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
function dep_007101F8(G: TG): TR; begin Result := nil; end;
procedure TX.sub_007CAA80(P: Pointer);
var S: Single; G: PG; I: Integer;
begin
  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;  P := P;
  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;  I := I;
  G := dep_008FC414;
  S := dep_007CA8AC;
  dep_007101F8(G^).dep_0080F710(dep_004A6A5C(F44.F1C), -dep_004A6A5C(F44.F24), 1, dep_004A6A5C(S), 0);
  dep_007101F8(G^).dep_0080F710(dep_004A6A5C(F44.F1C), -dep_004A6A5C(F44.F24), 1, dep_004A6A5C(S), 1);
  for I := 1 to 10 do
    dep_007101F8(G^).dep_0080F848(dep_004A6A5C(F44.F1C), -dep_004A6A5C(F44.F24), 1, dep_004A6A5C(S) * 2);
  if dep_007CA824 then dep_007CBA68(P);
end;
end.
