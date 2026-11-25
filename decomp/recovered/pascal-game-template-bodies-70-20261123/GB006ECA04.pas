//keep ["TC0053B0A4"]
unit GB006ECA04;
interface
type
TW44 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C, F20, F24: Integer;
end;
TW50 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
end;
TWB4 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18, F1C, F20, F24: Integer;
end;
TC0053B0A4 = class(TObject)
  F4: Integer;
  F8: AnsiString;
  Pad0: array[0..55] of Byte;
  F44: TW44;
  Pad1: array[0..7] of Byte;
  F50: TW50;
  Pad2: array[0..83] of Byte;
  FA8: Integer;
  FAC: AnsiString;
  FB0: Byte;
  FB1: Byte;
  Pad3: array[0..1] of Byte;
  FB4: TWB4;
end;
TL = class(TObject)
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TObject;
end;
TQ = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
end;
TW4 = class(TObject)
  function dep_005A4818(I: Integer): TQ;
end;
TW3 = class(TObject)
  Pad0: array[0..$267] of Byte;
  F26C: TW4;
end;
TW2 = class(TObject)
  function dep_00710248: TW3;
end;
TW1 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW2;
end;
var dep_008FA4E0: TL;
function dep_00705944: TW1;
procedure sub_006ECA04(Index: Integer; var Name, Cls, Script: AnsiString; var A1, A2, A3, A4, A5, A6, A7, A8: Integer; var B1, B2: Integer); stdcall;
implementation
function TL.dep_004C9D90: Integer; begin Result := 0; end;
function TL.dep_004C9D70(I: Integer): TObject; begin Result := nil; end;
function TW4.dep_005A4818(I: Integer): TQ; begin Result := nil; end;
function TW2.dep_00710248: TW3; begin Result := nil; end;
function dep_00705944: TW1; begin Result := nil; end;
procedure sub_006ECA04(Index: Integer; var Name, Cls, Script: AnsiString; var A1, A2, A3, A4, A5, A6, A7, A8: Integer; var B1, B2: Integer); stdcall;
var O: TC0053B0A4; Q: TQ;
begin
  if (dep_008FA4E0 <> nil) and (Index >= 0) and (Index < dep_008FA4E0.dep_004C9D90) and
     (dep_008FA4E0.dep_004C9D70(Index) is TC0053B0A4) then begin
    O := TC0053B0A4(dep_008FA4E0.dep_004C9D70(Index));
    Name := O.F8;
    Q := dep_00705944.F4C.dep_00710248.F26C.dep_005A4818(O.FA8);
    if Q <> nil then Cls := Q.F10 else Cls := '';
    Script := O.FAC;
    A1 := O.F44.F1C; A2 := O.F44.F20; A3 := O.F44.F24;
    A4 := O.F50.F1C;
    A5 := O.FB4.F18; A6 := O.FB4.F1C; A7 := O.FB4.F20; A8 := O.FB4.F24;
    B1 := O.FB0;
    B2 := O.FB1;
  end;
end;
end.
