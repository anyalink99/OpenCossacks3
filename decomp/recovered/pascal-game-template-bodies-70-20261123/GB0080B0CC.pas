unit GB0080B0CC;
interface
type
TNE = procedure(Sender: TObject) of object;
TWL = class(TObject) end;
TW80 = class(TObject)
  function dep_004EEC64: Integer;
end;
TW44 = class(TObject)
  Pad0: array[0..115] of Byte;
  F78: Integer;
  Pad1: array[0..3] of Byte;
  F80: TW80;
  function dep_004F090C: Integer;
end;
TWA = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW44;
  procedure dep_004EF2C0(const S: AnsiString);
end;
TWX = class(TObject)
  function dep_00546174(L: TWL; F: TW44; Ev: TNE; A, B, C: Integer): Integer;
end;
TW58 = class(TObject)
  Pad0: array[0..419] of Byte;
  F1A8: TWX;
  procedure dep_00826DF0(Sender: TObject);
end;
TC0081EDE0 = class(TW58) end;
TW98 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: Integer;
end;
TW138 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TWL;
  F18: TWL;
  function dep_0080C1B8(N: Integer): TWL;
end;
TV0080B0CC = class(TObject)
  Pad0: array[0..83] of Byte;
  F58: TW58;
  Pad1: array[0..59] of Byte;
  F98: TW98;
  Pad2: array[0..3] of Byte;
  FA0: TWA;
  Pad3: array[0..147] of Byte;
  F138: TW138;
  function dep_0080B27C: AnsiString;
  procedure sub_0080B0CC;
end;
implementation
function TW80.dep_004EEC64: Integer; begin Result := 0; end;
function TW44.dep_004F090C: Integer; begin Result := 0; end;
procedure TWA.dep_004EF2C0(const S: AnsiString); begin end;
function TWX.dep_00546174(L: TWL; F: TW44; Ev: TNE; A, B, C: Integer): Integer; begin Result := 0; end;
procedure TW58.dep_00826DF0(Sender: TObject); begin end;
function TW138.dep_0080C1B8(N: Integer): TWL; begin Result := nil; end;
function TV0080B0CC.dep_0080B27C: AnsiString; begin Result := ''; end;
procedure TV0080B0CC.sub_0080B0CC;
var S: AnsiString; L: TWL; E: TW58;
begin
  S := dep_0080B27C;
  FA0.dep_004EF2C0(S);
  if (F58 is TC0081EDE0) and (FA0.F44 <> nil) then begin
    if FA0.F44.F78 < 0 then
      L := F138.dep_0080C1B8(Abs(FA0.F44.F78))
    else if (FA0.F44.dep_004F090C <> 0) or (FA0.F44.F80.dep_004EEC64 > 0) then
      L := F138.F18
    else
      L := F138.F14;
    if L = nil then L := F138.F14;
    E := F58;
    F98.F5C := E.F1A8.dep_00546174(L, FA0.F44, E.dep_00826DF0, 0, 0, 1);
  end;
end;
end.
