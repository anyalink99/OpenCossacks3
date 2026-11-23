unit GB005FA5D8;
interface
type
TV005FA5D8 = class;
TV005FA5D8 = class(TObject)
  function dep_005FA86C(P0: Integer; P1: Integer; const P2: AnsiString): Integer;
  procedure sub_005FA5D8(A: Integer; B: Integer; S0: Integer);
end;
procedure dep_005FAC50(P0: TObject; P1: Integer); stdcall;
implementation
function TV005FA5D8.dep_005FA86C(P0: Integer; P1: Integer; const P2: AnsiString): Integer;
begin Result := 0; end;
procedure dep_005FAC50(P0: TObject; P1: Integer); stdcall;
begin end;
procedure TV005FA5D8.sub_005FA5D8(A: Integer; B: Integer; S0: Integer);
begin
  if dep_005FA86C(A, B, 'edit') = 0 then Exit;
  dep_005FAC50(Self, S0);
end;
end.
