unit GB0078DD60I0;
interface
type
TW0078DD60_0 = class;
TV0078DD60 = class;
TW0078DD60_2 = class;
TW0078DD60_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TV0078DD60 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW0078DD60_2;
  F18: TW0078DD60_0;
  F1C: Integer;
  procedure dep_0078DDCC(P0: Integer);
  procedure sub_0078DD60;
end;
TW0078DD60_2 = class(TObject)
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
end;
procedure dep_00412B18(var P0);
implementation
procedure TV0078DD60.dep_0078DDCC(P0: Integer);
begin end;
procedure TW0078DD60_2.V0;
begin end;
procedure TW0078DD60_2.V1;
begin end;
procedure TW0078DD60_2.V2;
begin end;
procedure TW0078DD60_2.V3;
begin end;
procedure TW0078DD60_2.V4;
begin end;
procedure TW0078DD60_2.V5;
begin end;
procedure TW0078DD60_2.V6;
begin end;
procedure TW0078DD60_2.V7;
begin end;
procedure TW0078DD60_2.V8;
begin end;
procedure TW0078DD60_2.V9;
begin end;
procedure TW0078DD60_2.V10;
begin end;
procedure TW0078DD60_2.V11;
begin end;
procedure TW0078DD60_2.V12;
begin end;
procedure TW0078DD60_2.V13;
begin end;
procedure TW0078DD60_2.V14;
begin end;
procedure TW0078DD60_2.V15;
begin end;
procedure TW0078DD60_2.V16;
begin end;
procedure TW0078DD60_2.V17;
begin end;
procedure TW0078DD60_2.V18;
begin end;
procedure dep_00412B18(var P0);
begin end;
procedure TV0078DD60.sub_0078DD60;
var I1: Integer;
begin
  for I1 := ((F18.FC) - 1) downto 0 do begin
dep_0078DDCC(I1);
end;
  F14.V18;
  if F1C = 0 then Exit;
  dep_00412B18(F1C);
end;
end.
