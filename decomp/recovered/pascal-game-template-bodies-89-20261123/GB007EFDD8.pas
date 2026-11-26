//@TS.sub_007EFDD8
unit GB007EFDD8;
interface
type
TI = class(TObject)
  Pad: array[0..$10-5] of Byte;
  F10: Integer;
end;
TL = class(TObject)
  F4: Pointer;
  F8: Pointer;
  FC: Integer;
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v2; virtual;
  procedure v3; virtual;
  procedure v4; virtual;
  procedure v5; virtual;
  procedure v6; virtual;
  procedure v7; virtual;
  procedure v8; virtual;
  procedure v9; virtual;
  procedure v10; virtual;
  procedure v11; virtual;
  procedure v12; virtual;
  procedure v13; virtual;
  procedure v14; virtual;
  procedure v15; virtual;
  procedure v16; virtual;
  procedure v17; virtual;
  procedure v48; virtual;
  function dep_0089DF30(I: Integer): TI;
end;
TS = class(TObject)
  Pad: array[0..$30-5] of Byte;
  F30: TL;
  procedure sub_007EFDD8;
end;
implementation
procedure TL.v0; begin end;
procedure TL.v1; begin end;
procedure TL.v2; begin end;
procedure TL.v3; begin end;
procedure TL.v4; begin end;
procedure TL.v5; begin end;
procedure TL.v6; begin end;
procedure TL.v7; begin end;
procedure TL.v8; begin end;
procedure TL.v9; begin end;
procedure TL.v10; begin end;
procedure TL.v11; begin end;
procedure TL.v12; begin end;
procedure TL.v13; begin end;
procedure TL.v14; begin end;
procedure TL.v15; begin end;
procedure TL.v16; begin end;
procedure TL.v17; begin end;
procedure TL.v48; begin end;
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
procedure TS.sub_007EFDD8;
var I: Integer;
begin
  for I := 0 to F30.FC - 1 do
    F30.dep_0089DF30(I).F10 := 0;
  F30.v48;
end;
end.
