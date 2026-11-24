unit GB00618394;
interface
type
TW00618394_0 = class;
TV00618394 = class;
TW00618394_2 = class;
TW00618394_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00618394 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: TW00618394_2;
  procedure dep_00617FFC(const P0: AnsiString);
  procedure sub_00618394(A: TW00618394_0; B: AnsiString);
end;
TW00618394_2 = class(TObject)
  procedure dep_00617628(P0: TObject; const P1: AnsiString);
end;
implementation
function TW00618394_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00618394.dep_00617FFC(const P0: AnsiString);
begin end;
procedure TW00618394_2.dep_00617628(P0: TObject; const P1: AnsiString);
begin end;
procedure TV00618394.sub_00618394(A: TW00618394_0; B: AnsiString);
begin
  if A.dep_0040BE30('StateName') then begin
dep_00617FFC(B);
end else begin
F20.dep_00617628(A, B);
end;
end;
end.
