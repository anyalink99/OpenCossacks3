unit GB008F0808;
interface
type
TV008F0808 = class;
TP008F0808 = class(TObject) constructor Create(P0: Integer); end;
TV008F0808 = class(TP008F0808)
  procedure dep_008F07B0;
  constructor Create(A: Integer);
end;
procedure dep_00607E30(P0: Byte);
procedure dep_00607E5C(P0: Byte);
implementation
procedure TV008F0808.dep_008F07B0;
begin end;
procedure dep_00607E30(P0: Byte);
begin end;
procedure dep_00607E5C(P0: Byte);
begin end;
constructor TP008F0808.Create(P0: Integer);
begin end;
constructor TV008F0808.Create(A: Integer);
begin
  dep_00607E30(1);
  dep_00607E5C(1);
  inherited Create(A);
  dep_008F07B0;
end;
end.
