unit GB004A962C;
interface
type
TBA = array[0..1000] of Byte;
PBA = ^TBA;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  Pad: array[0..$1C-$10-1] of Byte;
  F1C: PBA;
  F20: Integer;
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
  procedure V38; virtual;
  procedure V3C; virtual;
  procedure V40(N: Integer); virtual;
  procedure sub_004A962C(N: Cardinal);
end;
implementation
procedure TX.V0; begin end;
procedure TX.V4; begin end;
procedure TX.V8; begin end;
procedure TX.VC; begin end;
procedure TX.V10; begin end;
procedure TX.V14; begin end;
procedure TX.V18; begin end;
procedure TX.V1C; begin end;
procedure TX.V20; begin end;
procedure TX.V24; begin end;
procedure TX.V28; begin end;
procedure TX.V2C; begin end;
procedure TX.V30; begin end;
procedure TX.V34; begin end;
procedure TX.V38; begin end;
procedure TX.V3C; begin end;
procedure TX.V40(N: Integer); begin end;
procedure TX.sub_004A962C(N: Cardinal);
begin
  if Integer(N) + F8 > FC then V40(Integer(N) + F8);
  FillChar(F1C^[F8 * F20], Integer(N) * F20, 0);
  F8 := F8 + Integer(N);
end;
end.
