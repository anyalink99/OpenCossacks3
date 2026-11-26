unit GB006C4AB0;
interface
type
TSL = class(TObject)
  procedure V0; virtual;
  procedure V4; virtual;
  procedure V8; virtual;
  function VC(I: Integer): AnsiString; virtual;
  procedure V10; virtual;
  function V14: Integer; virtual;
end;
TS = class(TObject)
  Pad: array[0..$68-5] of Byte;
  F68: TSL;
end;
function dep_00705944: TS;
function sub_006C4AB0(A1: Integer): AnsiString; pascal;
implementation
procedure TSL.V0; begin end;
procedure TSL.V4; begin end;
procedure TSL.V8; begin end;
function TSL.VC(I: Integer): AnsiString; begin end;
procedure TSL.V10; begin end;
function TSL.V14: Integer; begin Result := 0; end;
function dep_00705944: TS; begin Result := nil; end;
function sub_006C4AB0(A1: Integer): AnsiString; pascal;
begin
  if (A1 >= 0) and (A1 < dep_00705944.F68.V14) then Result := dep_00705944.F68.VC(A1)
  else Result := '';
end;
end.
