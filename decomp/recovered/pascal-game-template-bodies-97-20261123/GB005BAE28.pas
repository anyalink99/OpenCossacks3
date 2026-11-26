unit GB005BAE28;
interface
type TC00422CFC = class(TObject)
  F4: Integer;
  function V0: Integer; virtual; abstract;
end;
TQ = class(TObject)
  procedure dep_005B4544(N: Integer);
  procedure dep_005B4774(P: Pointer);
  procedure dep_005B4620(A, B: Integer);
  procedure dep_005B3D2C;
end;
TC = class(TObject)
  procedure dep_008982D4(L: TC00422CFC);
end;
TX = class(TObject)
  Pad: array[0..$1C-5] of Byte;
  F1C: Boolean;
  Pad2: array[0..2] of Byte;
  F20: Integer;
  procedure dep_005BA194(O: TQ; F: Integer; A, B: Integer);
  procedure sub_005BAE28(P: Pointer; C: TC);
end;
function dep_005B3D08: TQ;
implementation
procedure TQ.dep_005B4544(N: Integer); begin end;
procedure TQ.dep_005B4774(P: Pointer); begin end;
procedure TQ.dep_005B4620(A, B: Integer); begin end;
procedure TQ.dep_005B3D2C; begin end;
procedure TC.dep_008982D4(L: TC00422CFC); begin end;
procedure TX.dep_005BA194(O: TQ; F: Integer; A, B: Integer); begin end;
function dep_005B3D08: TQ; begin Result := nil; end;
procedure TX.sub_005BAE28(P: Pointer; C: TC);
var O: TQ; L: TC00422CFC;
begin
  if F1C and (C <> nil) then begin
    L := TC00422CFC.Create;
    O := dep_005B3D08;
    try
      O.dep_005B4544($32);
      O.dep_005B4774(P);
      C.dep_008982D4(L);
      O.dep_005B4620(L.F4, L.V0);
      dep_005BA194(O, F20, 0, 0);
    finally
      O.dep_005B3D2C;
      L.Free;
    end;
  end;
end;
end.
