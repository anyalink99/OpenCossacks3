unit GB0055E0B8;
interface
type
TW0055E0B8_0 = class;
TV0055E0B8 = class;
TW0055E0B8_2 = class;
TW0055E0B8_0 = class(TObject)
  procedure V0; virtual;
end;
TV0055E0B8 = class(TObject)
  Pad0: array[0..97] of Byte;
  F66: Byte;
  function dep_0055E024: Integer;
  procedure sub_0055E0B8(A: TW0055E0B8_0; B: TW0055E0B8_2);
end;
TW0055E0B8_2 = class(TObject)
  procedure dep_004C2960(P0: Integer; P1: Byte; P2: Integer);
end;
implementation
procedure TW0055E0B8_0.V0;
begin end;
function TV0055E0B8.dep_0055E024: Integer;
begin Result := 0; end;
procedure TW0055E0B8_2.dep_004C2960(P0: Integer; P1: Byte; P2: Integer);
begin end;
procedure TV0055E0B8.sub_0055E0B8(A: TW0055E0B8_0; B: TW0055E0B8_2);
begin
  A.V0;
  B.dep_004C2960(3553, F66, dep_0055E024);
end;
end.
