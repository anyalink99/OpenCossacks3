//keep_classes ["TC007C3160"]
unit GB00802774;
interface
type
TWA4 = class(TObject)
  Pad0: array[0..$B4-5] of Byte;
  FB4: Integer;
  Pad1: array[0..$BC-$B8-1] of Byte;
  FBC: Integer;
  Pad2: array[0..$F0-$C0-1] of Byte;
  FF0: Integer;
  function dep_0056A5A0: AnsiString;
end;
TW1 = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TWA4;
  function dep_007C770C: Integer;
  function dep_007C76EC: Integer;
end;
TC007C3160 = class(TW1)
end;
TV00802774 = class(TObject)
  Pad0: array[0..$DBF0-5] of Byte;
  FDBF0: TW1;
  Pad1: array[0..$DC16-$DBF4-1] of Byte;
  FDC16: Boolean;
  Pad2: Byte;
  FDC18: AnsiString;
  FDC1C: Integer;
  FDC20: Integer;
  FDC24: Integer;
  function sub_00802774: Boolean;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function TWA4.dep_0056A5A0: AnsiString; begin Result := ''; end;
function TW1.dep_007C770C: Integer; begin Result := 0; end;
function TW1.dep_007C76EC: Integer; begin Result := 0; end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function TV00802774.sub_00802774: Boolean;
var O: TW1;
begin
  O := FDBF0;
  if O is TC007C3160 then
    Result := (O.dep_007C770C > O.dep_007C76EC) and
      (not FDC16 or (O.FA4.FBC = -1)) and
      ((FDC18 = '') or dep_0040BE30(O.FA4.dep_0056A5A0, FDC18)) and
      ((FDC1C = -1) or (FDC1C = O.FA4.FF0)) and
      ((FDC20 = -1) or (O.FA4.FB4 >= FDC20)) and
      ((FDC24 = -1) or (O.FA4.FB4 <= FDC24))
  else
    Result := False;
end;
end.
