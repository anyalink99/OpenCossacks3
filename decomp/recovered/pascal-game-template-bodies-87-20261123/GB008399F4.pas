unit GB008399F4;
//keep ["TC00836C14"]
interface
type
TC00836C14 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  Pad1: array[0..$14-$10-1] of Byte;
  F14: AnsiString;
  Pad2: array[0..$20-$18-1] of Byte;
  F20: Integer;
  F24: Byte;
  F25: Byte;
  F26: Byte;
end;
TXMainProperty = class(TObject)
  Pad0: array[0..$9-5] of Byte;
  F9: Boolean;
  Pad1: array[0..$C-$A-1] of Byte;
  FC: AnsiString;
  Pad2: array[0..$14-$10-1] of Byte;
  F14: AnsiString;
  Pad3: array[0..$20-$18-1] of Byte;
  F20: Integer;
  F24: Byte;
  F25: Byte;
  F26: Byte;
  function sub_008399F4(Source: TObject): Boolean;
end;
implementation
function TXMainProperty.sub_008399F4(Source: TObject): Boolean;
begin
  if not F9 and (Source <> Self) and (Source is TC00836C14) then begin
    F14 := TC00836C14(Source).F14;
    F20 := TC00836C14(Source).F20;
    F24 := TC00836C14(Source).F24;
    F26 := TC00836C14(Source).F26;
    FC := TC00836C14(Source).FC;
    Result := True;
  end else Result := False;
end;
end.