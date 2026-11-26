unit GB00850684;
interface
type
TL = class(TObject)
  F4: Pointer;
  F8: Integer;
  function dep_00424D50(I: Integer): Pointer;
end;
PLArr = ^TLArr;
TLArr = array[0..$FFFF] of TL;
PPArr = ^TPArr;
TPArr = array[0..$FFFF] of Pointer;
TXCliffBlockSet = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: array[0..$70] of PPArr;
  F1CC: array[0..$7F] of PLArr;
  F3CC: array[0..$70] of Byte;
  procedure SetCurrentLibMatName(const Name: AnsiString);
end;
procedure dep_0084F710(P: Pointer; const Name: AnsiString);
implementation
function TL.dep_00424D50(I: Integer): Pointer; begin Result := nil; end;
procedure dep_0084F710(P: Pointer; const Name: AnsiString); begin end;
procedure TXCliffBlockSet.SetCurrentLibMatName(const Name: AnsiString);
var I, J, K: Integer;
begin
  for I := 0 to $70 do
    for J := 0 to F3CC[I] - 1 do begin
      dep_0084F710(F8[I]^[J], Name);
      for K := 0 to F1CC[I]^[J].F8 - 1 do
        dep_0084F710(F1CC[I]^[J].dep_00424D50(K), Name);
    end;
end;
end.
