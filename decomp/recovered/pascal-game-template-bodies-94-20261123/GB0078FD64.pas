unit GB0078FD64;
interface
type
TPt = record X, Y: Integer; end;
TR = record A: TPt; C, D: Integer; end;
TI = class(TObject)
  procedure dep_0078E8B0(const R: TR);
  procedure dep_0078E7E4(const R: TR);
end;
TQ = class(TObject) procedure dep_007A4E40(const R: TR); end;
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TQ;
  Pad1: array[0..$90-$48-1] of Byte;
  F90: TPt;
  F98: TR;
  function dep_0078F8D4: Boolean;
  function dep_0078FAC8: Boolean;
  function dep_0078FFF4: Integer;
  function dep_0078F8E4(I: Integer): TI;
  procedure sub_0078FD64(const R: TR);
end;
implementation
procedure TI.dep_0078E8B0(const R: TR); begin end;
procedure TI.dep_0078E7E4(const R: TR); begin end;
procedure TQ.dep_007A4E40(const R: TR); begin end;
function TX.dep_0078F8D4: Boolean; begin Result := False; end;
function TX.dep_0078FAC8: Boolean; begin Result := False; end;
function TX.dep_0078FFF4: Integer; begin Result := 0; end;
function TX.dep_0078F8E4(I: Integer): TI; begin Result := nil; end;
procedure TX.sub_0078FD64(const R: TR);
var I: Integer;
begin
  if dep_0078F8D4 then begin
    F98 := R;
    F44.dep_007A4E40(R);
    if not dep_0078FAC8 then begin
      F90 := R.A;
      for I := dep_0078FFF4 - 1 downto 0 do
        dep_0078F8E4(I).dep_0078E8B0(R);
    end else begin
      F90 := R.A;
      for I := dep_0078FFF4 - 1 downto 0 do
        dep_0078F8E4(I).dep_0078E7E4(R);
    end;
  end;
end;
end.
