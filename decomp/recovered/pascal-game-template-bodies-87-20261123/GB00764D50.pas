unit GB00764D50;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Pointer;
  Pad1: array[0..$DC-$AC-1] of Byte;
  FDC: TObject;
  procedure dep_007650B0(A, B: Integer);
  destructor Destroy; override;
end;
procedure dep_00406E7C(var A: Pointer; T: Pointer);
var dep_00764B50: Pointer;
implementation
procedure dep_00406E7C(var A: Pointer; T: Pointer); begin end;
destructor TP.Destroy; begin end;
procedure TX.dep_007650B0(A, B: Integer); begin end;
destructor TX.Destroy;
begin
  dep_007650B0(0, 0);
  dep_00406E7C(FA8, dep_00764B50);
  FDC.Free;
  inherited Destroy;
end;
end.
