unit GB005F5E38;
interface
type
TV005F5E38 = class;
TW005F5E38_1 = class;
TV005F5E38 = class(TObject)
  Pad0: array[0..619] of Byte;
  F270: TW005F5E38_1;
  Pad1: array[0..63] of Byte;
  F2B4: Boolean;
  function dep_005F5AE4: Integer;
  procedure sub_005F5E38(A: Integer; B: Integer);
end;
TW005F5E38_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8(P0: Integer; const P1: AnsiString); virtual;
  procedure dep_0053E4E8(P0: Integer; P1: Integer);
end;
procedure dep_00405688(var P0; P1: Integer);
implementation
function TV005F5E38.dep_005F5AE4: Integer;
begin Result := 0; end;
procedure TW005F5E38_1.V0;
begin end;
procedure TW005F5E38_1.V1;
begin end;
procedure TW005F5E38_1.V2;
begin end;
procedure TW005F5E38_1.V3;
begin end;
procedure TW005F5E38_1.V4;
begin end;
procedure TW005F5E38_1.V5;
begin end;
procedure TW005F5E38_1.V6;
begin end;
procedure TW005F5E38_1.V7;
begin end;
procedure TW005F5E38_1.V8(P0: Integer; const P1: AnsiString);
begin end;
procedure TW005F5E38_1.dep_0053E4E8(P0: Integer; P1: Integer);
begin end;
procedure dep_00405688(var P0; P1: Integer);
begin end;
procedure TV005F5E38.sub_005F5E38(A: Integer; B: Integer);
var L4: AnsiString;
begin
  if A >= dep_005F5AE4 then Exit;
  if A < 0 then Exit;
  if F2B4 then begin
F270.dep_0053E4E8(A, B);
end else begin
dep_00405688(L4, B);
F270.V8(A, L4);
end;
end;
end.
