//@sub_0067DC6C
unit GB0067DC6C;
interface
type
TSArr = array[0..255] of AnsiString;
PSArr = ^TSArr;
TB = class(TObject)
  Pad: array[0..$390-5] of Byte;
  F390: Byte;
end;
TP = class(TObject)
  function dep_00710248: TB;
end;
TA = class(TObject)
  Pad: array[0..$4C-5] of Byte;
  F4C: TP;
end;
var dep_008FBAE0: PSArr;
function dep_00705944: TA;
procedure sub_0067DC6C(var S: AnsiString); stdcall;
implementation
function TP.dep_00710248: TB; begin Result := nil; end;
function dep_00705944: TA; begin Result := nil; end;
procedure sub_0067DC6C(var S: AnsiString); stdcall;
begin
  S := dep_008FBAE0^[dep_00705944.F4C.dep_00710248.F390];
end;
end.
