unit GB0086498C;
{$G+}
interface
uses GC0086498C;
type
TK = class(TObject)
end;
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  Pad0: array[0..$20-5] of Byte;
  F20: TK;
  Pad1: array[0..3] of Byte;
  F28: TXBreakpoints;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure dep_00865118;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3; begin end;
procedure TX.V4; begin end;
procedure TX.V5; begin end;
procedure TX.V6; begin end;
procedure TX.V7; begin end;
procedure TX.dep_00865118; begin end;
destructor TX.Destroy;
begin
  V7;
  F20.Free;
  F28 := nil;
  dep_00865118;
  inherited;
end;
end.
