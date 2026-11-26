unit GB004CF2DC;
interface
type
TV3 = record X, Y, Z: Single; end;
TY = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  function V21: TV3; virtual;
end;
TX = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TY;
  function dep_004CA690: TV3;
  function sub_004CF2DC: TV3;
end;
implementation
procedure TY.V0; begin end;
procedure TY.V1; begin end;
procedure TY.V2; begin end;
procedure TY.V3; begin end;
procedure TY.V4; begin end;
procedure TY.V5; begin end;
procedure TY.V6; begin end;
procedure TY.V7; begin end;
procedure TY.V8; begin end;
procedure TY.V9; begin end;
procedure TY.V10; begin end;
procedure TY.V11; begin end;
procedure TY.V12; begin end;
procedure TY.V13; begin end;
procedure TY.V14; begin end;
procedure TY.V15; begin end;
procedure TY.V16; begin end;
procedure TY.V17; begin end;
procedure TY.V18; begin end;
procedure TY.V19; begin end;
procedure TY.V20; begin end;
function TY.V21: TV3; begin end;
function TX.dep_004CA690: TV3; begin end;
function TX.sub_004CF2DC: TV3;
begin
  if FA4 <> nil then Result := FA4.V21 else Result := dep_004CA690;
end;
end.
