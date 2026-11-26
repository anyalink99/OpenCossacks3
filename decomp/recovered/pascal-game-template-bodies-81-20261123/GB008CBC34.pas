unit GB008CBC34;
interface
type
TC008625E4 = class(TObject) end;
TA = class(TObject)
  Pad: array[0..$28-4-1] of Byte;
  F28: Pointer;
end;
TB = class(TObject)
  Pad: array[0..$60-4-1] of Byte;
  F60: TObject;
end;
TM = class(TObject)
  function dep_0051D710: TB;
end;
TL = class(TObject)
  function dep_0051B760: TM;
end;
TF = class(TObject)
  Pad: array[0..$3B0-4-1] of Byte;
  F3B0: TL;
  function dep_008CB514: Boolean;
  procedure dep_008CAA5C;
  procedure sub_008CBC34(Sender: TObject);
end;
var dep_008625B0: Pointer;
procedure dep_00406E7C(var A: Pointer; T: Pointer);
implementation
function TM.dep_0051D710: TB; begin Result := nil; end;
function TL.dep_0051B760: TM; begin Result := nil; end;
function TF.dep_008CB514: Boolean; begin Result := False; end;
procedure TF.dep_008CAA5C; begin end;
procedure dep_00406E7C(var A: Pointer; T: Pointer); begin end;
procedure TF.sub_008CBC34(Sender: TObject);
begin
  if dep_008CB514 then Exit;
  if F3B0.dep_0051B760.dep_0051D710.F60 is TC008625E4 then
    dep_00406E7C(TA(F3B0.dep_0051B760.dep_0051D710.F60).F28, dep_008625B0);
  dep_008CAA5C;
end;
end.
