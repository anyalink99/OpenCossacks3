unit GB0055DC74;
interface
type
TX = class(TObject)
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v2(P: Pointer); virtual;
  procedure v3(P: Pointer; C: Integer; A: Integer; B: Single); virtual;
  procedure v4(P: Pointer); virtual;
  procedure sub_0055DC74(P: Pointer; C: Integer; A: Integer; B: Single);
end;
implementation
procedure TX.v0; begin end;
procedure TX.v1; begin end;
procedure TX.v2(P: Pointer); begin end;
procedure TX.v3(P: Pointer; C: Integer; A: Integer; B: Single); begin end;
procedure TX.v4(P: Pointer); begin end;
procedure TX.sub_0055DC74(P: Pointer; C: Integer; A: Integer; B: Single);
begin
  v2(P);
  v3(P, C, A, B);
  v4(P);
end;
end.
