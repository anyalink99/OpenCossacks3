unit GB008F0A1C;
interface
type
TR = record A, B: Double; end;
TB = class(TObject)
  procedure v0; virtual;
  procedure v4; virtual;
  procedure v8; virtual;
  procedure vC; virtual;
  procedure v10; virtual;
  procedure v14; virtual;
  procedure v18; virtual;
  procedure v1C; virtual;
  procedure v20; virtual;
  procedure v24; virtual;
  procedure v28; virtual;
  procedure v2C; virtual;
  procedure v30(const R: TR); virtual;
end;
TX = class(TObject)
  Pad: array[0..$314-5] of Byte;
  F314: TB;
  procedure sub_008F0A1C;
end;
implementation
procedure TB.v0; begin end;
procedure TB.v4; begin end;
procedure TB.v8; begin end;
procedure TB.vC; begin end;
procedure TB.v10; begin end;
procedure TB.v14; begin end;
procedure TB.v18; begin end;
procedure TB.v1C; begin end;
procedure TB.v20; begin end;
procedure TB.v24; begin end;
procedure TB.v28; begin end;
procedure TB.v2C; begin end;
procedure TB.v30(const R: TR); begin end;
procedure TX.sub_008F0A1C;
var L: TR;
begin
  if F314 <> nil then begin
    L.A := 55;
    L.B := 0;
    F314.v30(L);
  end;
end;
end.
