unit GB004A1A28;
interface
type
TV004A1A28 = class;
TP004A1A28 = class(TObject) destructor Destroy; override; end;
TV004A1A28 = class(TP004A1A28)
  Pad0: array[0..15] of Byte;
  F14: AnsiString;
  F18: Byte;
  procedure dep_00427C84(P0: Single; P1: Single);
  procedure dep_004283C4(const P0: AnsiString);
  destructor Destroy; override;
end;
implementation
procedure TV004A1A28.dep_00427C84(P0: Single; P1: Single);
begin end;
procedure TV004A1A28.dep_004283C4(const P0: AnsiString);
begin end;
destructor TP004A1A28.Destroy;
begin end;
destructor TV004A1A28.Destroy;
begin
  if (F14 <> '') and ((F18 and 1) <> 0) then begin
dep_00427C84(0.0, 0.0);
dep_004283C4(F14);
end;
  inherited Destroy;
end;
end.
