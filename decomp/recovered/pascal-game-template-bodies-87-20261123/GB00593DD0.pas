unit GB00593DD0;
//keep ["TC0059356C"]
interface
type
TX = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Integer;
  F30: Integer;
  F34: Byte;
  Pad1: array[0..2] of Byte;
  F38: Integer;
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
  procedure dep_00425698(Source: TObject);
  procedure sub_00593DD0(Source: TObject);
end;
TC0059356C = class(TX)
end;
implementation
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3; begin end;
procedure TX.V4; begin end;
procedure TX.V5; begin end;
procedure TX.V6; begin end;
procedure TX.V7; begin end;
procedure TX.V8; begin end;
procedure TX.V9; begin end;
procedure TX.V10; begin end;
procedure TX.V11; begin end;
procedure TX.V12; begin end;
procedure TX.V13; begin end;
procedure TX.dep_00425698(Source: TObject); begin end;
procedure TX.sub_00593DD0(Source: TObject);
begin
  if (Source <> nil) and (Source is TC0059356C) then begin
    with TC0059356C(Source) do begin
      Self.F2C := F2C;
      Self.F30 := F30;
      Self.F34 := F34;
      Self.F38 := F38;
    end;
    V13;
  end else
    dep_00425698(Source);
end;
end.
