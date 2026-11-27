unit GB0078A43C;
interface
type
TW1 = class(TObject)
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
TW3 = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: Integer;
  Pad1: array[0..151] of Byte;
  FD8: Integer;
  Pad2: array[0..119] of Byte;
  F154: Integer;
  function dep_007B1F4C: Integer;
  procedure dep_007B3C28;
  procedure dep_007B24BC(D: Single);
end;
TW2 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_007C00F0(I: Integer): TW3;
end;
TW4 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW2;
end;
TV0078A43C = class(TObject)
  F4: Integer;
  F8: TW4;
  FC: TW1;
  procedure dep_0078A368;
  procedure dep_0078A27C;
  function dep_0078A374: Integer;
  procedure dep_0078A580(I: Integer);
  procedure sub_0078A43C;
end;
implementation
procedure TW1.V0; begin end;
procedure TW1.V1; begin end;
procedure TW1.V2; begin end;
procedure TW1.V3; begin end;
procedure TW1.V4; begin end;
procedure TW1.V5; begin end;
procedure TW1.V6; begin end;
procedure TW1.V7; begin end;
procedure TW1.V8; begin end;
procedure TW1.V9; begin end;
procedure TW1.V10; begin end;
procedure TW1.V11; begin end;
procedure TW1.V12; begin end;
procedure TW1.V13; begin end;
procedure TW1.V14; begin end;
procedure TW1.V15; begin end;
procedure TW1.V16; begin end;
procedure TW1.V17; begin end;
procedure TW1.V18; begin end;
function TW3.dep_007B1F4C: Integer; begin Result := 0; end;
procedure TW3.dep_007B3C28; begin end;
procedure TW3.dep_007B24BC(D: Single); begin end;
function TW2.dep_00425DDC: Integer; begin Result := 0; end;
function TW2.dep_007C00F0(I: Integer): TW3; begin Result := nil; end;
procedure TV0078A43C.dep_0078A368; begin end;
procedure TV0078A43C.dep_0078A27C; begin end;
function TV0078A43C.dep_0078A374: Integer; begin Result := 0; end;
procedure TV0078A43C.dep_0078A580(I: Integer); begin end;
procedure TV0078A43C.sub_0078A43C;
var P: TW3; I: Integer; Again: Boolean;
begin
  FC.V18;
  dep_0078A368;
  for I := 0 to F8.F30.dep_00425DDC - 1 do begin
    P := F8.F30.dep_007C00F0(I);
    begin
      if P.dep_007B1F4C > 0 then P.dep_007B3C28;
      P.FD8 := -1;
      P.F154 := -1;
      P.dep_007B24BC(3.4e38);
    end;
  end;
  for I := 0 to F8.F30.dep_00425DDC - 1 do
    if (F8.F30.dep_007C00F0(I).dep_007B1F4C = 0) or (F8.F30.dep_007C00F0(I).F3C = 8) then
      F8.F30.dep_007C00F0(I).FD8 := -2;
  Again := True;
  while Again do begin
    dep_0078A27C;
    dep_0078A580(dep_0078A374 - 1);
    Again := False;
    for I := 0 to F8.F30.dep_00425DDC - 1 do
      if F8.F30.dep_007C00F0(I).dep_007B1F4C > 0 then if F8.F30.dep_007C00F0(I).FD8 > -2 then begin
        Again := True;
        Break;
      end;
  end;
end;
end.
