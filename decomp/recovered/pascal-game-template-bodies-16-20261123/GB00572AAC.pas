unit GB00572AAC;
interface
type
TV00572AAC = class;
TW00572AAC_1 = class;
TV00572AAC = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW00572AAC_1;
  function dep_00572B60: Integer;
  procedure sub_00572AAC(A: Integer; B: Integer);
end;
TW00572AAC_1 = class(TObject)
  function dep_00573D24(P0: Integer): Integer;
end;
procedure dep_00573AF0(P0: Integer; P1: Integer);
implementation
function TV00572AAC.dep_00572B60: Integer;
begin Result := 0; end;
function TW00572AAC_1.dep_00573D24(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00573AF0(P0: Integer; P1: Integer);
begin end;
procedure TV00572AAC.sub_00572AAC(A: Integer; B: Integer);
begin
  if A < 0 then Exit;
  if A >= dep_00572B60 then Exit;
  dep_00573AF0(F34.dep_00573D24(A), B);
end;
end.
