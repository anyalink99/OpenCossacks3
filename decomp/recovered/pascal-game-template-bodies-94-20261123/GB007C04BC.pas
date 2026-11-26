unit GB007C04BC;
interface
type
TX = class(TObject)
  Pad: array[0..$5C-5] of Byte;
  F5C: TObject;
  procedure dep_007C04F0;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_007C04F0; begin end;
destructor TX.Destroy;
begin
  dep_007C04F0;
  F5C.Free;
  inherited Destroy;
end;
end.
