unit GB00551888;
interface
type
TV00551888 = class;
TW00551888_1 = class;
TW00551888_2 = class;
TP00551888 = class(TObject) destructor Destroy; override; end;
TV00551888 = class(TP00551888)
  Pad0: array[0..219] of Byte;
  FE0: TW00551888_1;
  Pad1: array[0..95] of Byte;
  F144: TW00551888_2;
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
  destructor Destroy; override;
end;
TW00551888_1 = class(TObject)

end;
TW00551888_2 = class(TObject)

end;
implementation
procedure TV00551888.V0;
begin end;
procedure TV00551888.V1;
begin end;
procedure TV00551888.V2;
begin end;
procedure TV00551888.V3;
begin end;
procedure TV00551888.V4;
begin end;
procedure TV00551888.V5;
begin end;
procedure TV00551888.V6;
begin end;
procedure TV00551888.V7;
begin end;
procedure TV00551888.V8;
begin end;
procedure TV00551888.V9;
begin end;
procedure TV00551888.V10;
begin end;
procedure TV00551888.V11;
begin end;
procedure TV00551888.V12;
begin end;
procedure TV00551888.V13;
begin end;
procedure TV00551888.V14;
begin end;
procedure TV00551888.V15;
begin end;
procedure TV00551888.V16;
begin end;
destructor TP00551888.Destroy;
begin end;
destructor TV00551888.Destroy;
begin
  V16;
  FE0.Free;
  F144.Destroy;
  inherited Destroy;
end;
end.
