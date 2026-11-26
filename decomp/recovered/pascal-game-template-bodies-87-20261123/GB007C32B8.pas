unit GB007C32B8;
interface
type
TV = class(TObject)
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
  function V15: Boolean; virtual;
end;
TXGameObject = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TV;
  Pad1: array[0..$64-$5C-1] of Byte;
  F64: Boolean;
  Pad2: array[0..$A0-$65-1] of Byte;
  FA0: Boolean;
  function sub_007C32B8: Boolean;
end;
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3; begin end;
procedure TV.V4; begin end;
procedure TV.V5; begin end;
procedure TV.V6; begin end;
procedure TV.V7; begin end;
procedure TV.V8; begin end;
procedure TV.V9; begin end;
procedure TV.V10; begin end;
procedure TV.V11; begin end;
procedure TV.V12; begin end;
procedure TV.V13; begin end;
procedure TV.V14; begin end;
function TV.V15: Boolean; begin Result := False; end;
function TXGameObject.sub_007C32B8: Boolean;
begin
  if F64 and (FA0 = False) then Result := F58.V15 else Result := F64;
end;
end.