unit GB00844D58;
//keep ["TC00838CBC"]
interface
type
TA = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(Source: TObject); virtual;
end;
TC00838CBC = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Byte;
  Pad1: array[0..2] of Byte;
  F10: AnsiString;
  F14: Byte;
  Pad2: array[0..2] of Byte;
  F18: TA;
end;
TXDecalProperty = class(TObject)
  Pad0: array[0..$9-5] of Byte;
  F9: Boolean;
  Pad1: array[0..$C-$A-1] of Byte;
  FC: Byte;
  Pad2: array[0..2] of Byte;
  F10: AnsiString;
  F14: Byte;
  Pad3: array[0..2] of Byte;
  F18: TA;
  function sub_00844D58(Source: TObject): Boolean;
end;
implementation
procedure TA.V0; begin end;
procedure TA.V1; begin end;
procedure TA.V2(Source: TObject); begin end;
function TXDecalProperty.sub_00844D58(Source: TObject): Boolean;
begin
  if not F9 and (Source <> Self) and (Source is TC00838CBC) then begin
    FC := TC00838CBC(Source).FC;
    F10 := TC00838CBC(Source).F10;
    F14 := TC00838CBC(Source).F14;
    F18.V2(TC00838CBC(Source).F18);
    Result := True;
  end else Result := False;
end;
end.