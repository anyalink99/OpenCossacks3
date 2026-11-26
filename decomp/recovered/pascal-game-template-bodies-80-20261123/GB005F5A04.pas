unit GB005F5A04;
interface
type
T270 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function V3(I: Integer): AnsiString; virtual;
  function dep_0053E4AC(I: Integer): WideString;
end;
TX = class(TObject)
  Pad0: array[0..$270-4-1] of Byte;
  F270: T270;
  Pad1: array[0..$2B4-$274-1] of Byte;
  F2B4: Boolean;
  function dep_005F5AE4: Integer;
  function sub_005F5A04(I: Integer): WideString;
end;
var dep_008FBEE4: ^WideString;
implementation
procedure T270.V0; begin end;
procedure T270.V1; begin end;
procedure T270.V2; begin end;
function T270.V3(I: Integer): AnsiString; begin end;
function T270.dep_0053E4AC(I: Integer): WideString; begin end;
function TX.dep_005F5AE4: Integer; begin end;
function TX.sub_005F5A04(I: Integer): WideString;
begin
  if (I < dep_005F5AE4) and (I >= 0) then
  begin
    if F2B4 then
      Result := F270.dep_0053E4AC(I)
    else
      Result := F270.V3(I);
  end
  else
    Result := dep_008FBEE4^;
end;
end.
