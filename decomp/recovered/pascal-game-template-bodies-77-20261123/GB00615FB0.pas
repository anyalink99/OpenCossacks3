unit GB00615FB0;
interface
type
TRd = class(TObject)
  procedure dep_004294D4(var Buf; Count: Integer);
  function dep_0042AD70: AnsiString;
  function dep_0042A020: Integer;
  function dep_00429E48: Extended;
  function dep_0042955C: Boolean;
end;
TQ = class(TObject)
  procedure dep_006172E8(R: TRd);
end;
TV00615FB0 = class(TObject)
  F4: Byte;
  F5: Byte;
  F6: Byte;
  F7: Byte;
  F8: Byte;
  F9: Byte;
  Pad0: array[0..$14-$A-1] of Byte;
  F14: Integer;
  F18: Single;
  F1C: Boolean;
  F20: AnsiString;
  F24: Integer;
  F28: TQ;
  procedure dep_006160D8(const S: AnsiString);
  procedure dep_00616118(N: Integer);
  procedure sub_00615FB0(R: TRd);
end;
implementation
procedure TRd.dep_004294D4(var Buf; Count: Integer); begin end;
function TRd.dep_0042AD70: AnsiString; begin end;
function TRd.dep_0042A020: Integer; begin Result := 0; end;
function TRd.dep_00429E48: Extended; begin Result := 0; end;
function TRd.dep_0042955C: Boolean; begin Result := False; end;
procedure TQ.dep_006172E8(R: TRd); begin end;
procedure TV00615FB0.dep_006160D8(const S: AnsiString); begin end;
procedure TV00615FB0.dep_00616118(N: Integer); begin end;
procedure TV00615FB0.sub_00615FB0(R: TRd);
begin
  R.dep_004294D4(F4, 1);
  R.dep_004294D4(F5, 1);
  R.dep_004294D4(F6, 1);
  R.dep_004294D4(F7, 1);
  R.dep_004294D4(F8, 1);
  R.dep_004294D4(F9, 1);
  dep_006160D8(R.dep_0042AD70);
  dep_00616118(R.dep_0042A020);
  F14 := R.dep_0042A020;
  F18 := R.dep_00429E48;
  F1C := R.dep_0042955C;
  F20 := R.dep_0042AD70;
  F28.dep_006172E8(R);
end;
end.
