unit GB006007FC;
interface
type
TR = class(TObject)
  function dep_007AA044(const N: ShortString): Integer;
end;
TB = class(TObject)
  function dep_00710270: TR;
end;
TM = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TB;
end;
function dep_00705944: TM;
function sub_006007FC(const S: AnsiString): Boolean; stdcall;
implementation
function TR.dep_007AA044(const N: ShortString): Integer; begin Result := 0; end;
function TB.dep_00710270: TR; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
function sub_006007FC(const S: AnsiString): Boolean; stdcall;
begin
  Result := dep_00705944.F4C.dep_00710270.dep_007AA044(S) >= 0;
end;
end.
