unit GB005B5BA0;
interface
type
TRec = record F0, F4, F8, FC: Integer; end;
TItem = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: Pointer;
  function dep_005AB6B0: TRec;
  procedure dep_005AB334;
end;
TList1 = class(TObject)
  function dep_005AC674: Integer;
  function dep_005AC67C(I: Integer): TItem;
end;
THold = class(TObject)
  Pad0: array[0..$90-5] of Byte;
  F90: TList1;
end;
TL = class(TObject)
  procedure dep_005B4544(A: Integer);
  procedure dep_005B4774(A: Integer);
  procedure dep_005B41B8(A, B: Integer; C: TList1);
end;
TX = class(TObject)
  F4: THold;
  F8: THold;
  Pad0: array[0..$1C-$C-1] of Byte;
  F1C: Byte;
  Pad1: array[0..$80-$1D-1] of Byte;
  F80: Integer;
  function dep_005BAB04(P: Integer): Pointer;
  function dep_005B72C0: Boolean;
  procedure sub_005B5BA0(P: Integer);
end;
function dep_005B3D08: TL;
procedure dep_005B3D2C(L: TL);
implementation
function TItem.dep_005AB6B0: TRec; begin end;
procedure TItem.dep_005AB334; begin end;
function TList1.dep_005AC674: Integer; begin Result := 0; end;
function TList1.dep_005AC67C(I: Integer): TItem; begin Result := nil; end;
procedure TL.dep_005B4544(A: Integer); begin end;
procedure TL.dep_005B4774(A: Integer); begin end;
procedure TL.dep_005B41B8(A, B: Integer; C: TList1); begin end;
function TX.dep_005BAB04(P: Integer): Pointer; begin Result := nil; end;
function TX.dep_005B72C0: Boolean; begin Result := False; end;
function dep_005B3D08: TL; begin Result := nil; end;
procedure dep_005B3D2C(L: TL); begin end;
procedure TX.sub_005B5BA0(P: Integer);
var
  L: TL;
  R: TRec;
  I: Integer;
begin
  if not (F1C in [2..3]) then Exit;
  if dep_005BAB04(P) = nil then Exit;
  if dep_005B72C0 then begin
    L := dep_005B3D08;
    try
      L.dep_005B4544($1B5);
      L.dep_005B4774(P);
      L.dep_005B41B8(F80, 0, F8.F90);
    finally
      dep_005B3D2C(L);
    end;
  end else begin
    for I := F4.F90.dep_005AC674 - 1 downto 0 do
      if F4.F90.dep_005AC67C(I).F48 <> nil then begin
        R := F4.F90.dep_005AC67C(I).dep_005AB6B0;
        if R.F4 = P then begin
          F4.F90.dep_005AC67C(I).dep_005AB334;
          Exit;
        end;
      end;
  end;
end;
end.
