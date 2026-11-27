unit GB005DB2A8d;
interface
type
TQ = class(TObject)
  Pad: array[0..$D4-5] of Byte;
  FD4: Integer;
  FD8: Integer;
end;
TOB0 = class(TObject)
  procedure V0; virtual;
  procedure V4; virtual;
  procedure V8; virtual;
  procedure VC; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
  procedure V30; virtual;
  procedure V34; virtual;
  procedure V38(V: Boolean); virtual;
end;
TOb = class(TOB0)
  Pad: array[0..$64-5] of Byte;
  F64: Boolean;
  procedure V38(V: Boolean); override;
  procedure dep_00764498(A, B: Integer);
end;
TX = class(TObject)
  Pad: array[0..$B4-5] of Byte;
  FB4: TQ;
  Pad2: array[0..$118-$B8-1] of Byte;
  F118: TOb;
  procedure SetFOWEnable(V: Boolean);
end;
implementation
procedure TOB0.V0; begin end;
procedure TOB0.V4; begin end;
procedure TOB0.V8; begin end;
procedure TOB0.VC; begin end;
procedure TOB0.V10; begin end;
procedure TOB0.V14; begin end;
procedure TOB0.V18; begin end;
procedure TOB0.V1C; begin end;
procedure TOB0.V20; begin end;
procedure TOB0.V24; begin end;
procedure TOB0.V28; begin end;
procedure TOB0.V2C; begin end;
procedure TOB0.V30; begin end;
procedure TOB0.V34; begin end;
procedure TOB0.V38(V: Boolean); begin end;
procedure TOb.V38(V: Boolean); begin end;
procedure TOb.dep_00764498(A, B: Integer); begin end;
procedure TX.SetFOWEnable(V: Boolean);
begin
  if V <> F118.F64 then
  begin
    F118.V38(V);
    F118.dep_00764498(FB4.FD4, FB4.FD8);
  end;
end;
end.
