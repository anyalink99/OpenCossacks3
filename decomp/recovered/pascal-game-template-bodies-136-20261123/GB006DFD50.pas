unit GB006DFD50;
interface
type
PSingle = ^Integer;
T6C = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
end;
T10 = class(TObject)
  Pad0: array[0..$6C-5] of Byte;
  F6C: T6C;
end;
TOb = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: T10;
  function dep_0075F3C0: Byte;
end;
T88 = class(TObject)
  function dep_0076046C(A: Integer): TOb;
end;
T50 = class(TObject)
  Pad0: array[0..$88-5] of Byte;
  F88: T88;
end;
TJ = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: T50;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TJ;
end;
function dep_00705944: TG;
procedure sub_006DFD50(A1: Integer; var A2: Integer; A3, A4, A5: PSingle); stdcall;
implementation
function TOb.dep_0075F3C0: Byte; begin Result := 0; end;
function T88.dep_0076046C(A: Integer): TOb; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_006DFD50(A1: Integer; var A2: Integer; A3, A4, A5: PSingle); stdcall;
var O: TOb;
begin
  while False and ((@A3 = nil) or (@A4 = nil) or (@A5 = nil)) do ;
  O := dep_00705944.F4C.F50.F88.dep_0076046C(A1);
  if (O <> nil) and (O.dep_0075F3C0 = 2) then begin
    with O.F10.F6C do begin
      A2 := F18;
      A3^ := F1C * 1;
      A4^ := F20 * 1;
      A5^ := F24 * 1;
    end;
  end else begin
    A2 := 0;
    A3^ := 0;
    A4^ := 0;
    A5^ := 0;
  end;
end;
end.

