unit GB00853448;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TW00853448_0 = class;
TV00853448 = class;
TW00853448_2 = class;
TW00853448_0 = class(TObject)
  function dep_004C3618: Boolean;
end;
TV00853448 = class(TObject)
  procedure dep_00853150(P0: Integer);
  procedure sub_00853448(A: TW00853448_0);
end;
TW00853448_2 = class(TObject)

end;
var dep_00894E68: TD008986C0C;
procedure dep_008990CC(P0: TObject; P1: TObject);
function dep_008990A4(P0: TObject; P1: Integer): Integer;
implementation
constructor TD008986C0.dep_008986C0;
begin end;
function TW00853448_0.dep_004C3618: Boolean;
begin Result := False; end;
procedure TV00853448.dep_00853150(P0: Integer);
begin end;
procedure dep_008990CC(P0: TObject; P1: TObject);
begin end;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
procedure TV00853448.sub_00853448(A: TW00853448_0);
var L0: TD008986C0;
begin
  if not A.dep_004C3618 then Exit;
  L0 := dep_00894E68.dep_008986C0;
  dep_008990CC(L0, A);
  if dep_008990A4(L0, 0) <> 0 then begin
dep_00853150(dep_008990A4(L0, 0));
end;
  L0.Destroy;
end;
end.
