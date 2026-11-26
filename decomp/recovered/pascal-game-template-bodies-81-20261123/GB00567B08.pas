unit GB00567B08;
interface
type
T14 = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: Pointer;
end;
T1C = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: T14;
end;
TLib = class(TObject)
  function dep_008714F4(const S: AnsiString): T1C;
end;
TA0 = class(TObject)
  procedure dep_004EF2AC(P: Pointer);
end;
TC = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TA0;
end;
TX = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TC;
  Pad1: array[0..$18-$10-1] of Byte;
  F18: AnsiString;
  F1C: T1C;
  function dep_00567B00: TLib;
  procedure SetMaterialLibraryInterfaceName(const Value: AnsiString);
end;
implementation
function TLib.dep_008714F4(const S: AnsiString): T1C; begin Result := nil; end;
procedure TA0.dep_004EF2AC(P: Pointer); begin end;
function TX.dep_00567B00: TLib; begin Result := nil; end;
procedure TX.SetMaterialLibraryInterfaceName(const Value: AnsiString);
begin
  F1C := nil;
  F18 := Value;
  if dep_00567B00 <> nil then begin
    F1C := dep_00567B00.dep_008714F4(F18);
    if F1C <> nil then
      FC.FA0.dep_004EF2AC(F1C.F14.F38)
    else begin
      FC.FA0.dep_004EF2AC(nil);
      Exit;
    end;
  end else
    FC.FA0.dep_004EF2AC(nil);
end;
end.
