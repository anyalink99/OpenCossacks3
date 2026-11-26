unit GB00795D64;
interface
type
TX = class(TObject)
  Pad0: array[0..$E4-5] of Byte;
  FE4: Single;
  Pad1: array[0..$F4-$E8-1] of Byte;
  FF4: Boolean;
  procedure v00; virtual;
  procedure v04; virtual;
  procedure v08; virtual;
  procedure v0C; virtual;
  procedure v10; virtual;
  procedure v14; virtual;
  procedure v18; virtual;
  procedure v1C; virtual;
  procedure v20; virtual;
  procedure v24; virtual;
  procedure v28; virtual;
  procedure v2C; virtual;
  procedure v30; virtual;
  procedure v34; virtual;
  procedure dep_38(B: Boolean); virtual;
  procedure sub_00795D64(V: Single);
end;
implementation
procedure TX.v00; begin end;
procedure TX.v04; begin end;
procedure TX.v08; begin end;
procedure TX.v0C; begin end;
procedure TX.v10; begin end;
procedure TX.v14; begin end;
procedure TX.v18; begin end;
procedure TX.v1C; begin end;
procedure TX.v20; begin end;
procedure TX.v24; begin end;
procedure TX.v28; begin end;
procedure TX.v2C; begin end;
procedure TX.v30; begin end;
procedure TX.v34; begin end;
procedure TX.dep_38(B: Boolean); begin end;
procedure TX.sub_00795D64(V: Single);
begin
  FE4 := V;
  if FE4 < 0 then FE4 := 0;
  if (FE4 <= 0) and FF4 then begin
    FF4 := False;
    dep_38(False);
  end;
end;
end.
