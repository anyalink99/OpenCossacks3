unit GB008460C8;
interface
type
TK = class(TObject)
  F4: TObject;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(A: TK); virtual;
end;
TX = class(TObject)
  function dep_0084610C(P1: Pointer; A1: TK): TK;
  function sub_008460C8(P1: Pointer; C: TK; A1: TK): TK;
end;
implementation
procedure TK.V0; begin end;
procedure TK.V1; begin end;
procedure TK.V2; begin end;
procedure TK.V3(A: TK); begin end;
function TX.dep_0084610C(P1: Pointer; A1: TK): TK; begin Result := nil; end;
function TX.sub_008460C8(P1: Pointer; C: TK; A1: TK): TK;
var R: TK; PA: Pointer absolute P1;
begin
  if (C <> nil) and (A1 <> nil) and (A1 <> C) then begin
    R := C;
    if R.F4 = Self then R.V3(A1) else R := dep_0084610C(P1, A1);
  end else R := nil;
  Result := R;
end;
end.
