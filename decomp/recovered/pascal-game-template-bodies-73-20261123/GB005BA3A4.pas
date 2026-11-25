unit GB005BA3A4;
interface
type
TRec16 = record A, B, C, D: Integer; end;
TB = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
end;
TA = class(TObject)
  function dep_005B3E30: Integer;
  procedure dep_005B4084(I: Integer);
  procedure dep_005B3E08(P: Integer);
  procedure dep_005B3E24(Q: Integer);
end;
TItem = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: Pointer;
  function dep_005AB6B0: TRec16;
end;
TL = class(TObject)
  function dep_005AC674: Integer;
  function dep_005AC67C(I: Integer): TItem;
end;
TX = class(TObject)
  Pad0: array[0..$90-5] of Byte;
  F90: TL;
end;
TX2 = class(TObject)
  Pad0: array[0..$90-5] of Byte;
  F90: TObject;
end;
TS = class(TObject)
  procedure dep_005BB2C4(A: TA; P, Q: Integer; X: TObject);
end;
TV = class(TObject)
  F4: TX;
  F8: TX2;
  Pad0: array[0..$1C-$C-1] of Byte;
  F1C: Byte;
  F20: TB;
  Pad1: array[0..$68-$24-1] of Byte;
  F68: Int64;
  Pad2: array[0..$C4-$70-1] of Byte;
  FC4: TS;
  function dep_005B72C0: Boolean;
  procedure dep_005B77E4(B: TB; A: TA);
  procedure sub_005BA3A4(A: TA; B: TB; C: TB; D: ByteBool);
end;
implementation
function TA.dep_005B3E30: Integer; begin Result := 0; end;
procedure TA.dep_005B4084(I: Integer); begin end;
procedure TA.dep_005B3E08(P: Integer); begin end;
procedure TA.dep_005B3E24(Q: Integer); begin end;
function TItem.dep_005AB6B0: TRec16; begin end;
function TL.dep_005AC674: Integer; begin Result := 0; end;
function TL.dep_005AC67C(I: Integer): TItem; begin Result := nil; end;
procedure TS.dep_005BB2C4(A: TA; P, Q: Integer; X: TObject); begin end;
function TV.dep_005B72C0: Boolean; begin Result := False; end;
procedure TV.dep_005B77E4(B: TB; A: TA); begin end;
procedure TV.sub_005BA3A4(A: TA; B: TB; C: TB; D: ByteBool);
var I, P, Q: Integer;
begin
  if B = nil then P := F20.F10 else P := B.F10;
  if C = nil then Q := 0 else Q := C.F10;
  if Q <> F20.F10 then
    case F1C of
      1: begin
        FC4.dep_005BB2C4(A, P, Q, F8.F90);
        F68 := F68 + A.dep_005B3E30;
      end;
      2..3:
        if dep_005B72C0 then begin
          FC4.dep_005BB2C4(A, P, Q, F8.F90);
          F68 := F68 + A.dep_005B3E30;
        end else if Q = 0 then begin
          for I := F4.F90.dep_005AC674 - 1 downto 0 do
            if F4.F90.dep_005AC67C(I).F48 <> nil then begin
              FC4.dep_005BB2C4(A, P, Q, F4.F90.dep_005AC67C(I));
              F68 := F68 + A.dep_005B3E30;
            end;
        end else
          for I := F4.F90.dep_005AC674 - 1 downto 0 do
            if (F4.F90.dep_005AC67C(I).F48 <> nil) and (Q = F4.F90.dep_005AC67C(I).dep_005AB6B0.B) then begin
              FC4.dep_005BB2C4(A, P, Q, F4.F90.dep_005AC67C(I));
              F68 := F68 + A.dep_005B3E30;
              Break;
            end;
    end;
  if (Q = F20.F10) or D then begin
    A.dep_005B4084(0);
    A.dep_005B3E08(P);
    A.dep_005B3E24(Q);
    if B = nil then dep_005B77E4(F20, A) else dep_005B77E4(B, A);
  end;
end;

end.
