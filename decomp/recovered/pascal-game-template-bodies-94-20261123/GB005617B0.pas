unit GB005617B0;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: TObject;
  Pad1: array[0..$1C-$10-1] of Byte;
  F1C: TObject;
  procedure dep_00562260;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
procedure TX.dep_00562260; begin end;
destructor TX.Destroy;
begin
  dep_00562260;
  FC.Free;
  F1C.Free;
  inherited Destroy;
end;
end.
