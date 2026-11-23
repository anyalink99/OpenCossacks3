unit GB00775CB0;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TW00775CB0_0 = class;
TV00775CB0 = class;
TW00775CB0_2 = class;
TW00775CB0_3 = class;
TW00775CB0_0 = class(TObject)
  function dep_004C3618: Boolean;
end;
TV00775CB0 = class(TObject)
  Pad0: array[0..555] of Byte;
  F230: TW00775CB0_2;
  procedure sub_00775CB0(A: TW00775CB0_0);
end;
TW00775CB0_2 = class(TObject)
  procedure dep_004EEE8C(P0: Integer);
end;
TW00775CB0_3 = class(TObject)

end;
var dep_00894E68: TD008986C0C;
procedure dep_008990CC(P0: TObject; P1: TObject);
function dep_008990A4(P0: TObject; P1: Integer): Integer;
function dep_008959F8(P0: Integer; const P1: AnsiString): Integer;
implementation
constructor TD008986C0.dep_008986C0;
begin end;
function TW00775CB0_0.dep_004C3618: Boolean;
begin Result := False; end;
procedure TW00775CB0_2.dep_004EEE8C(P0: Integer);
begin end;
procedure dep_008990CC(P0: TObject; P1: TObject);
begin end;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
function dep_008959F8(P0: Integer; const P1: AnsiString): Integer;
begin Result := 0; end;
procedure TV00775CB0.sub_00775CB0(A: TW00775CB0_0);
var L0: TD008986C0;
begin
  if not A.dep_004C3618 then Exit;
  L0 := dep_00894E68.dep_008986C0;
  dep_008990CC(L0, A);
  if dep_008990A4(L0, 0) <> 0 then begin
F230.dep_004EEE8C(dep_008959F8(dep_008990A4(L0, 0), 'Material'));
end;
  L0.Destroy;
end;
end.
