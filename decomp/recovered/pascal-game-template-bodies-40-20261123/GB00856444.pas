unit GB00856444;
interface
type
TV00856444 = class;
TP00856444 = class(TObject) destructor Destroy; override; end;
TV00856444 = class(TP00856444)
  Pad0: array[0..239] of Byte;
  FF4: Integer;
  Pad1: array[0..115] of Byte;
  F16C: Integer;
  Pad2: array[0..27] of Byte;
  F18C: Integer;
  procedure dep_00855D10;
  procedure dep_00855DAC;
  procedure dep_00855D78;
  destructor Destroy; override;
end;
procedure dep_00412B18(var P0);
implementation
procedure TV00856444.dep_00855D10;
begin end;
procedure TV00856444.dep_00855DAC;
begin end;
procedure TV00856444.dep_00855D78;
begin end;
procedure dep_00412B18(var P0);
begin end;
destructor TP00856444.Destroy;
begin end;
destructor TV00856444.Destroy;
begin
  dep_00412B18(FF4);
  dep_00412B18(F18C);
  dep_00412B18(F16C);
  dep_00855D10;
  dep_00855DAC;
  dep_00855D78;
  inherited Destroy;
end;
end.
