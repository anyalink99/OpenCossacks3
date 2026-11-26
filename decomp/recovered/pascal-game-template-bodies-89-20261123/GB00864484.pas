unit GB00864484;
//SYM TX.sub_00864484
interface
type
TA = class(TObject) function dep_00865374(A: Pointer): AnsiString; end;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TA;
  function sub_00864484(A: Pointer): AnsiString;
end;
implementation
function TA.dep_00865374(A: Pointer): AnsiString; begin end;
function TX.sub_00864484(A: Pointer): AnsiString;
begin
  Result := F18.dep_00865374(A);
end;
end.
