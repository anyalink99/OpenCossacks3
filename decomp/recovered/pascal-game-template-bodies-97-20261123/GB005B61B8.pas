unit GB005B61B8;
interface
type TD00404544 = class(TObject)
  F4: Integer;
  constructor dep_00404544;
  function V0: Integer; virtual; abstract;
end;
TD00404544C = class of TD00404544;
TC = class(TObject)
  procedure dep_008982D4(L: TD00404544);
end;
TE = class(TObject)
  procedure dep_008983A4(L: TD00404544);
end;
TK = class(TObject)
  procedure dep_005B4544(A: Integer);
  procedure dep_005B4774(A: Integer);
  procedure dep_005B4620(A, B: Integer);
  procedure dep_005B41B8(A, B, C: Integer);
  procedure dep_005B3D2C;
end;
TY = class(TObject)
  Pad0: array[0..$90-5] of Byte;
  F90: Integer;
end;
TX = class(TObject)
  F4: Integer;
  F8: TY;
  Pad0: array[0..$1C-13] of Byte;
  F1C: Byte;
  Pad1: array[0..$74-$1D-1] of Byte;
  F74: TE;
  F78: Integer;
  F7C: Integer;
  F80: Integer;
  Pad2: array[0..$98-$84-1] of Byte;
  F98: Integer;
  F9C: Integer;
  procedure V0; virtual; abstract; procedure V1; virtual; abstract; procedure V2; virtual; abstract; procedure V3; virtual; abstract;
  procedure V4; virtual; abstract; procedure V5; virtual; abstract; procedure V6; virtual; abstract; procedure V7; virtual; abstract;
  procedure V8(B: Byte); virtual; abstract;
  procedure sub_005B61B8(A, B: Integer; C: TC);
end;
var dep_00422CFC: TD00404544C;
function dep_005B3D08: TK;

implementation
constructor TD00404544.dep_00404544; begin end;
procedure TC.dep_008982D4(L: TD00404544); begin end;
procedure TE.dep_008983A4(L: TD00404544); begin end;
procedure TK.dep_005B4544(A: Integer); begin end;
procedure TK.dep_005B4774(A: Integer); begin end;
procedure TK.dep_005B4620(A, B: Integer); begin end;
procedure TK.dep_005B41B8(A, B, C: Integer); begin end;
procedure TK.dep_005B3D2C; begin end;
function dep_005B3D08: TK; begin Result := nil; end;
procedure TX.sub_005B61B8(A, B: Integer; C: TC);
var O: TK; L: TD00404544;
begin
  if (F1C <> 0) and (C <> nil) then
  begin
    O := nil;
    F78 := B;
    F98 := F80;
    F9C := A;
    V8($25);
    try
      L := dep_00422CFC.dep_00404544;
      O := dep_005B3D08;
      C.dep_008982D4(L);
      F74.dep_008983A4(L);
      O.dep_005B4544($1BB);
      O.dep_005B4774(B);
      O.dep_005B4620(L.F4, L.V0);
      O.dep_005B41B8(F80, A, F8.F90);
    finally
      O.dep_005B3D2C;
      L.Free;
    end;
  end;
end;
end.
