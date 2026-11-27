unit GB007452D0b;
interface
type
TT = class(TObject)
  procedure dep_0074A0D0(P: Pointer);
end;
TA = class(TObject)
  function dep_00425C6C: TT;
end;
TB = class(TObject)
  function dep_0074A2E4(const S: AnsiString): Pointer;
end;
TX = class(TObject)
  Pad: array[0..$2C-4-1] of Byte;
  F2C: TB;
  F30: TA;
  F34: TT;
  procedure dep_00746AD8;
  function sub_007452D0(S: AnsiString): TT;
end;
implementation
procedure TT.dep_0074A0D0(P: Pointer); begin end;
function TA.dep_00425C6C: TT; begin Result := nil; end;
function TB.dep_0074A2E4(const S: AnsiString): Pointer; begin Result := nil; end;
procedure TX.dep_00746AD8; begin end;
function TX.sub_007452D0(S: AnsiString): TT;
begin
  Result := F30.dep_00425C6C;
  Result.dep_0074A0D0(F2C.dep_0074A2E4(S));
  F34 := Result;
  dep_00746AD8;
end;
end.
