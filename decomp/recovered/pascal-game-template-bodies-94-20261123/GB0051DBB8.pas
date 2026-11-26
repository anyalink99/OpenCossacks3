unit GB0051DBB8;
interface
type
TX = class;
TD005184F0 = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Byte;
  Pad1: array[0..$34-$2D-1] of Byte;
  F34, F38, F3C: Integer;
  constructor dep_005184F0(const P1: AnsiString; P2: Integer; Owner: TX; A1, A2, A3: Integer);
end;
TD005184F0C = class of TD005184F0;
TX = class(TObject)
  function dep_0051FCB0(const S: AnsiString): TD005184F0;
  procedure dep_005203DC(R: TD005184F0);
  function sub_0051DBB8(const P1: AnsiString; P2: Integer; A1, A2, A3: Integer): TD005184F0;
end;
function dep_00517FF0(A1, A2, A3, A4: Integer): AnsiString;
var
  dep_00517F4C: TD005184F0C;
implementation
constructor TD005184F0.dep_005184F0(const P1: AnsiString; P2: Integer; Owner: TX; A1, A2, A3: Integer); begin end;
function TX.dep_0051FCB0(const S: AnsiString): TD005184F0; begin Result := nil; end;
procedure TX.dep_005203DC(R: TD005184F0); begin end;
function dep_00517FF0(A1, A2, A3, A4: Integer): AnsiString; begin end;
function TX.sub_0051DBB8(const P1: AnsiString; P2: Integer; A1, A2, A3: Integer): TD005184F0;
var S: AnsiString;
begin
  if P1 <> '' then Result := dep_0051FCB0(P1)
  else begin
    S := dep_00517FF0(A1, A2, A3, 0);
    Result := dep_0051FCB0(S);
  end;
  if (Result = nil) or (Result.F2C <> 6) or (Result.F3C <> A3) or (Result.F34 <> A1) or (Result.F38 <> A2) then begin
    Result := dep_00517F4C.dep_005184F0(P1, P2, Self, A1, A2, A3);
    if Result <> nil then dep_005203DC(Result);
  end;
end;
end.
