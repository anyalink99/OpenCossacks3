unit GB0051C844;
interface
type
TNode = class(TObject)
  F4: AnsiString;
  Pad1: array[8..$13] of Byte;
  F14: Integer;
  F18: TNode;
end;
TX = class(TObject)
  procedure dep_0051BFD4(const P: AnsiString; var A, B: AnsiString);
  procedure dep_0051BF44(const P: AnsiString; var A, B: AnsiString);
  procedure dep_0051BD90(var N: Integer; var P: TNode; var S: AnsiString);
  function dep_0051C060(N: Integer; var P: TNode; var V: Variant): Boolean;
  function sub_0051C844(const P1: AnsiString; var P2: TNode; var V: Variant; var N: Integer): Boolean;
end;
function dep_0051F2A8(N: TNode): Boolean;
function dep_0051F980(N: TNode): Integer;
function dep_0051F958(N: TNode; I: Integer): TNode;
function dep_0051F3C8(N: TNode): Boolean;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
procedure TX.dep_0051BFD4(const P: AnsiString; var A, B: AnsiString); begin end;
procedure TX.dep_0051BF44(const P: AnsiString; var A, B: AnsiString); begin end;
procedure TX.dep_0051BD90(var N: Integer; var P: TNode; var S: AnsiString); begin end;
function TX.dep_0051C060(N: Integer; var P: TNode; var V: Variant): Boolean; begin Result := False; end;
function dep_0051F2A8(N: TNode): Boolean; begin Result := False; end;
function dep_0051F980(N: TNode): Integer; begin Result := 0; end;
function dep_0051F958(N: TNode; I: Integer): TNode; begin Result := nil; end;
function dep_0051F3C8(N: TNode): Boolean; begin Result := False; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_0051C844(const P1: AnsiString; var P2: TNode; var V: Variant; var N: Integer): Boolean;
var I: Integer; S1, S2, S3: AnsiString; X: TNode;
begin
  Result := False;
  V := '';
  if not dep_0051F2A8(P2) then Exit;
  dep_0051BFD4(P1, S1, S2);
  dep_0051BF44(S1, S1, S3);
  for I := 0 to dep_0051F980(P2) - 1 do begin
    X := dep_0051F958(P2, I);
    if dep_0040BE30(X.F4, S1) then begin
      N := N + X.F14;
      P2 := X.F18;
      if dep_0051F3C8(X) then dep_0051BD90(N, P2, S3);
      Break;
    end;
  end;
  if dep_0051F2A8(P2) and (S2 <> '') then
    Result := sub_0051C844(S2, P2, V, N)
  else
    Result := dep_0051C060(N, P2, V);
end;
end.
