unit GB0082E650l;
interface
type
TE = class(TObject)
  F4: AnsiString;
end;
TA = array[0..1000] of TE;
PA = ^TA;
TX = class(TObject)
  F4: Integer;
  F8: PA;
  FC: Integer;
  Pad: array[0..$28-$10-1] of Byte;
  F28: TE;
  function sub_0082E650(const S: AnsiString): TE;
end;
implementation
function TX.sub_0082E650(const S: AnsiString): TE;
var I: Integer; E: TE;
begin
  Result := F28;
  for I := 0 to FC - 1 do begin
    if F8^[I].F4 = S then begin
      Result := F8^[I];
      Break;
    end;
  end;
end;
end.
