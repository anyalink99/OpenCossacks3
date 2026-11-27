unit GB006B8A94;
//META {"symbol": "GB006B8A94.sub_006B8A94", "keep": "@sub_006B8A94"}
//EXTRA u/GC006B8A94.pas
{$G+}
interface
uses GC006B8A94;
type
TR8 = Int64;
TY = class(TObject)
  F4: AnsiString;
  Pad0: array[0..$17] of Byte;
  F20: TR8;
  Pad1: array[0..7] of Byte;
  F30: Integer;
  F34: Byte;
  Pad2: array[0..2] of Byte;
  F38: AnsiString;
  F3C: AnsiString;
  Pad3: array[0..3] of Byte;
  F44: Integer;
  Pad4: array[0..$B] of Byte;
  F54: AnsiString;
  Pad5: array[0..3] of Byte;
  F5C: Byte;
end;
TX = class(TObject)
  F4: AnsiString;
  F8: TR8;
  F10: TY;
  F14: Byte;
  function dep_00892900: AnsiString;
  function dep_00892978: Integer;
  function dep_00893154: Byte;
end;
TL = class(TObject)
  function dep_008933A4(Id: Integer): TX;
end;
TG = class(TObject)
  Pad0: array[0..$2F] of Byte;
  F34: TL;
end;
procedure sub_006B8A94(Id: Integer; var S1, S2, S3, S4, S5, S6, S7, S8, S9: AnsiString;
  var I1, I2: Integer; var B1, B2, B3, B4: Byte); stdcall;
function dep_0040C928(D: Int64): AnsiString;
function dep_004266CC(I: Integer): AnsiString;
implementation
function TX.dep_00892900: AnsiString; begin Result := ''; end;
function TX.dep_00892978: Integer; begin Result := 0; end;
function TX.dep_00893154: Byte; begin Result := 0; end;
function TL.dep_008933A4(Id: Integer): TX; begin Result := nil; end;
function dep_0040C928(D: Int64): AnsiString; begin Result := ''; end;
function dep_004266CC(I: Integer): AnsiString; begin Result := ''; end;
procedure sub_006B8A94(Id: Integer; var S1, S2, S3, S4, S5, S6, S7, S8, S9: AnsiString;
  var I1, I2: Integer; var B1, B2, B3, B4: Byte); stdcall;
var X: TX; D1, D2: TR8;
begin
  X := TG(dep_008F4D44).F34.dep_008933A4(Id);
  if X <> nil then begin
    D1 := X.F8;
    S1 := dep_0040C928(D1 + 0);
    S2 := X.F4;
    S3 := X.dep_00892900;
    I1 := X.dep_00892978;
    B1 := X.F14;
    B4 := X.dep_00893154;
    if X.F10 <> nil then begin
      S4 := X.F10.F38;
      D2 := X.F10.F20;
      S5 := dep_0040C928(D2 + 0);
      S6 := X.F10.F3C;
      S7 := dep_004266CC(X.F10.F44);
      S8 := X.F10.F54;
      S9 := X.F10.F4;
      I2 := X.F10.F30;
      B2 := X.F10.F5C;
      B3 := X.F10.F34;
    end;
  end;
end;
end.
