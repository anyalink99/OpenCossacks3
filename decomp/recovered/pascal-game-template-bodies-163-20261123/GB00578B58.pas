unit GB00578B58;
interface
type
TX = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(P: TObject); virtual;
  procedure sub_00578B58(Sender: TObject);
end;
implementation
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3(P: TObject); begin end;
procedure TX.sub_00578B58(Sender: TObject);
begin
  try
    F64 := True;
    try
      V3(Sender);
    finally
      F64 := False;
    end;
  except
  end;
end;
end.
