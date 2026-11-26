//@TS.sub_007CDACC
unit GB007CDACC;
interface
type
TQ = class(TObject)
  function dep_0081F8A4: Single;
end;
TS = class(TObject)
  Pad: array[0..$98-5] of Byte;
  F98: TQ;
  F9C: Integer;
  FA0: Boolean;
  function dep_004CA7DC: Single;
  function sub_007CDACC: Single;
end;
implementation
function TQ.dep_0081F8A4: Single; begin Result := 0; end;
function TS.dep_004CA7DC: Single; begin Result := 0; end;
function TS.sub_007CDACC: Single;
begin
  if FA0 then Result := F98.dep_0081F8A4 else Result := dep_004CA7DC;
end;
end.
