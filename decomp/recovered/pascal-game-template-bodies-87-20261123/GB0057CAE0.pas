unit GB0057CAE0;
interface
type
TR8 = record A: Integer; B: Integer; end;
TA = class(TObject)
  function dep_004D2B6C: TR8;
end;
TB = class(TObject)
  function dep_00579F88: TR8;
end;
TXViewer = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TA;
  F34: TB;
  F38: TA;
  F3C: Byte;
  function AfterRenderGet: TR8;
end;
implementation
function TA.dep_004D2B6C: TR8; begin end;
function TB.dep_00579F88: TR8; begin end;
function TXViewer.AfterRenderGet: TR8;
begin
  if F3C = 2 then Result := F30.dep_004D2B6C
  else if F3C = 1 then Result := F34.dep_00579F88
  else if F3C = 3 then Result := F38.dep_004D2B6C
  else begin
    Result.A := 0;
    Result.B := Result.A;
  end;
end;
end.