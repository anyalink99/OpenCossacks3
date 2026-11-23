unit GB005BADFC;
interface
type
TV005BADFC = class;
TW005BADFC_1 = class;
TV005BADFC = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Boolean;
  Pad1: array[0..3] of Byte;
  F24: TW005BADFC_1;
  function dep_005BAB04(P0: Integer): Integer;
  procedure dep_005BA3A4(P0: Integer; P1: Integer; P2: Integer; P3: Integer);
  procedure sub_005BADFC(A: Integer);
end;
TW005BADFC_1 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
end;
implementation
function TV005BADFC.dep_005BAB04(P0: Integer): Integer;
begin Result := 0; end;
procedure TV005BADFC.dep_005BA3A4(P0: Integer; P1: Integer; P2: Integer; P3: Integer);
begin end;
procedure TV005BADFC.sub_005BADFC(A: Integer);
begin
  if not F1C then Exit;
  dep_005BA3A4(A, 0, dep_005BAB04(F24.F1C), 0);
end;
end.
