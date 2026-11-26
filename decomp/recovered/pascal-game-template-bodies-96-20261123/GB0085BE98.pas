unit GB0085BE98;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  Pad: array[0..$20-5] of Byte;
  F20: Pointer;
  F24: Pointer;
  F28: Pointer;
  F2C: TObject;
  F30: TObject;
  F34: Pointer;
  destructor Destroy; override;
end;
var
  dep_0085BB38: Pointer;
  dep_0085BB58: Pointer;
  dep_0085BB8C: Pointer;
procedure dep_00406E7C(var A: Pointer; T: Pointer);
implementation
procedure dep_00406E7C(var A: Pointer; T: Pointer); begin end;
destructor TP.Destroy; begin end;
destructor TX.Destroy;
begin
  F2C.Destroy;
  F30.Destroy;
  dep_00406E7C(F20, dep_0085BB38);
  dep_00406E7C(F24, dep_0085BB58);
  dep_00406E7C(F28, dep_0085BB58);
  dep_00406E7C(F34, dep_0085BB8C);
  inherited Destroy;
end;
end.
