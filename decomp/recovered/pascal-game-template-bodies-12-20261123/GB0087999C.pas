unit GB0087999C;
interface
type
TP0087999C = class(TObject) constructor Create; end;
TV0087999C = class(TP0087999C) Pad0: array[0..15] of Byte; F14: Pointer; procedure dep_00879B74; constructor Create(A: TObject); end;
implementation
constructor TP0087999C.Create;
begin end;
procedure TV0087999C.dep_00879B74;
begin end;
constructor TV0087999C.Create(A: TObject);
begin inherited Create; dep_00879B74; F14 := A; end;
end.
