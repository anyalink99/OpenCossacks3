unit GB0052D9B4;
interface
type
TV0052D9B4 = class;
TP0052D9B4 = class(TObject) destructor Destroy; override; end;
TV0052D9B4 = class(TP0052D9B4)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  destructor Destroy; override;
end;
procedure dep_0051F1C0(var P0; P1: Integer; P2: Integer);
implementation
procedure dep_0051F1C0(var P0; P1: Integer; P2: Integer);
begin end;
destructor TP0052D9B4.Destroy;
begin end;
destructor TV0052D9B4.Destroy;
begin
  if F10 <> 0 then begin
dep_0051F1C0(F10, 0, F14);
end;
  F18 := 0;
  F14 := 0;
  F10 := 0;
  inherited Destroy;
end;
end.
