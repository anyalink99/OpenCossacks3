unit GB008ECE08;
interface
type
TM = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Cardinal;
  F18: Cardinal;
  F1C: Cardinal;
  Pad1: array[0..7] of Byte;
  F28: Int64;
  Pad2: array[0..31] of Byte;
  F50: TObject;
end;
TV008ECE08 = class(TObject)
  Pad0: array[0..$367] of Byte;
  F36C: TM;
  Pad1: array[0..3] of Byte;
  F374: Integer;
  F378: Integer;
  function sub_008ECE08: Integer;
end;
procedure dep_008EC688(O: TObject; var S1, S2: AnsiString);
function dep_0043A13C(A, B: Integer): Integer;
implementation
procedure dep_008EC688(O: TObject; var S1, S2: AnsiString); begin end;
function dep_0043A13C(A, B: Integer): Integer; begin Result := 0; end;
function TV008ECE08.sub_008ECE08: Integer;
var S1, S2: AnsiString;
begin
  if F36C.F28 / 1024 / 1024 < 640 then F378 := 0
  else if F36C.F28 / 1024 / 1024 > 1000 then F378 := 2
  else F378 := 1;
  if (F36C.F1C < 2000) and (F36C.F18 <= 1) and (F36C.F14 <= 1) then F374 := 0
  else if (F36C.F1C < 2500) and (F36C.F18 <= 1) and (F36C.F14 <= 1) then F374 := 1
  else F374 := 2;
  S1 := '';
  S2 := '';
  dep_008EC688(F36C.F50, S1, S2);
  Result := dep_0043A13C(F374, F378);
end;
end.
