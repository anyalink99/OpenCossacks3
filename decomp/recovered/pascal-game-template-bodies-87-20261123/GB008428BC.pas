unit GB008428BC;
interface
type
TR = class(TObject)
  procedure dep_00895DFC(var V: Integer; const N: AnsiString);
  procedure dep_00895F10(var V: Single; const N: AnsiString);
end;
TXDispersitionProperty = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10: Single;
  F14: Single;
  function dep_0083959C(P: TR): Boolean;
  function sub_008428BC(P: TR): Boolean;
end;
implementation
procedure TR.dep_00895DFC(var V: Integer; const N: AnsiString); begin end;
procedure TR.dep_00895F10(var V: Single; const N: AnsiString); begin end;
function TXDispersitionProperty.dep_0083959C(P: TR): Boolean; begin Result := False; end;
function TXDispersitionProperty.sub_008428BC(P: TR): Boolean;
begin
  Result := False;
  if dep_0083959C(P) then begin
    P.dep_00895DFC(FC, 'RandomDispersition');
    P.dep_00895F10(F10, 'DefaultDispersition');
    P.dep_00895F10(F14, 'MaxDispersition');
    Result := True;
  end;
end;
end.