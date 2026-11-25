unit GB005BA194;
interface
type
TRec = record
  F0, F4, F8, FC: Integer;
end;
TB = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TObject;
end;
TItem = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TObject;
  procedure dep_005AB6B0(var R: TRec);
end;
TL = class(TObject)
  function dep_005AC674: Integer;
  function dep_005AC67C(I: Integer): TItem;
end;
TX4 = class(TObject)
  Pad0: array[0..$90-5] of Byte;
  F90: TL;
end;
TX8 = class(TObject)
  Pad0: array[0..$90-5] of Byte;
  F90: TObject;
end;
TA = class(TObject)
  procedure dep_005B41B8(L, M: TObject; X: TObject);
  function dep_005B3E30: Integer;
  procedure dep_005B4084(V: Integer);
  procedure dep_005B3E08(L: TObject);
  procedure dep_005B3E24(M: TObject);
end;
TV = class(TObject)
  F4: TX4;
  F8: TX8;
  Pad0: array[$C..$1B] of Byte;
  F1C: Byte;
  Pad1: array[$1D..$1F] of Byte;
  F20: TB;
  Pad2: array[$24..$67] of Byte;
  F68: Int64;
  procedure sub_005BA194(A: TA; B: TB; C: TB; Flag: ByteBool);
  function dep_005B72C0: Boolean;
  procedure dep_005B77E4(B: TB; A: TA);
end;
implementation
procedure TItem.dep_005AB6B0(var R: TRec); begin end;
function TL.dep_005AC674: Integer; begin Result := 0; end;
function TL.dep_005AC67C(I: Integer): TItem; begin Result := nil; end;
procedure TA.dep_005B41B8(L, M: TObject; X: TObject); begin end;
function TA.dep_005B3E30: Integer; begin Result := 0; end;
procedure TA.dep_005B4084(V: Integer); begin end;
procedure TA.dep_005B3E08(L: TObject); begin end;
procedure TA.dep_005B3E24(M: TObject); begin end;
function TV.dep_005B72C0: Boolean; begin Result := False; end;
procedure TV.dep_005B77E4(B: TB; A: TA); begin end;
procedure TV.sub_005BA194(A: TA; B: TB; C: TB; Flag: ByteBool);
var I: Integer; L: TObject; R: TRec; M: TObject;
begin
  if B = nil then L := F20.F10 else L := B.F10;
  if C = nil then M := nil else M := C.F10;
  if M <> F20.F10 then
    case F1C of
      1: begin
        A.dep_005B41B8(L, M, F8.F90);
        F68 := F68 + A.dep_005B3E30;
      end;
      2..3:
        if dep_005B72C0 then begin
          A.dep_005B41B8(L, M, F8.F90);
          F68 := F68 + A.dep_005B3E30;
        end else if M = nil then begin
          for I := F4.F90.dep_005AC674 - 1 downto 0 do
            if F4.F90.dep_005AC67C(I).F48 <> nil then begin
              A.dep_005B41B8(L, M, F4.F90.dep_005AC67C(I));
              F68 := F68 + A.dep_005B3E30;
            end;
        end else begin
          for I := F4.F90.dep_005AC674 - 1 downto 0 do
            if F4.F90.dep_005AC67C(I).F48 <> nil then begin
              F4.F90.dep_005AC67C(I).dep_005AB6B0(R);
              if M = TObject(R.F4) then begin
                A.dep_005B41B8(L, M, F4.F90.dep_005AC67C(I));
                F68 := F68 + A.dep_005B3E30;
                Break;
              end;
            end;
        end;
    end;
  if (M = F20.F10) or Flag then begin
    A.dep_005B4084(0);
    A.dep_005B3E08(L);
    A.dep_005B3E24(M);
    if B = nil then dep_005B77E4(F20, A) else dep_005B77E4(B, A);
  end;
end;
end.
