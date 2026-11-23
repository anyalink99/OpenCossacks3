unit GB0080C0FC;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TV0080C0FC = class;
TW0080C0FC_1 = class;
TW0080C0FC_2 = class;
TV0080C0FC = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: TW0080C0FC_2;
  procedure dep_00425D38;
  function dep_0080BE9C: Integer;
  procedure sub_0080C0FC(A: Integer);
end;
TW0080C0FC_1 = class(TObject)

end;
TW0080C0FC_2 = class(TObject)
  procedure dep_0080C274;
end;
var dep_00894E68: TD008986C0C;
procedure dep_0089917C(P0: TObject; P1: Integer);
function dep_0089909C(P0: TObject): Integer;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
procedure dep_0080B878(P0: Integer; P1: Integer);
implementation
constructor TD008986C0.dep_008986C0;
begin end;
procedure TV0080C0FC.dep_00425D38;
begin end;
function TV0080C0FC.dep_0080BE9C: Integer;
begin Result := 0; end;
procedure TW0080C0FC_2.dep_0080C274;
begin end;
procedure dep_0089917C(P0: TObject; P1: Integer);
begin end;
function dep_0089909C(P0: TObject): Integer;
begin Result := 0; end;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
procedure dep_0080B878(P0: Integer; P1: Integer);
begin end;
procedure TV0080C0FC.sub_0080C0FC(A: Integer);
var L0: TD008986C0; L1: Integer; I2: Integer;
begin
  L0 := dep_00894E68.dep_008986C0;
  dep_0089917C(L0, A);
  dep_00425D38;
  L1 := dep_0089909C(L0);
  for I2 := 0 to (L1 - 1) do begin
dep_0080B878(dep_0080BE9C, dep_008990A4(L0, I2));
end;
  L0.Free;
  F24.dep_0080C274;
end;
end.
