unit GB006C5230;
//sym sub_006C5230
interface
type
TL = record
  F0: Integer;
  F4: Integer;
  F8: Integer;
end;
PL = ^TL;
TA = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: PL;
end;
TE = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TM = class(TObject)
  function dep_00866D3C(K: TObject): TE;
  function dep_00866BB4(K: TObject): Pointer;
end;
TB = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TM;
end;
TG = class(TObject)
  function dep_00706048(P: Integer): TA;
  function dep_00706000(P: Integer): TB;
end;
procedure sub_006C5230(P1, P2, P3: Integer; P4: Pointer); stdcall;
function dep_00705944: TG;
function dep_004AA618(const L: TL; I: Integer): TObject;
implementation
function dep_00705944: TG; begin Result := nil; end;
function dep_004AA618(const L: TL; I: Integer): TObject; begin Result := nil; end;
function TM.dep_00866D3C(K: TObject): TE; begin Result := nil; end;
function TM.dep_00866BB4(K: TObject): Pointer; begin Result := nil; end;
function TG.dep_00706048(P: Integer): TA; begin Result := nil; end;
function TG.dep_00706000(P: Integer): TB; begin Result := nil; end;
procedure sub_006C5230(P1, P2, P3: Integer; P4: Pointer); stdcall;
var A: TA; B: TB; K: TObject; E: TE; D: Pointer;
begin
  A := dep_00705944.dep_00706048(P2);
  if A <> nil then begin
    B := dep_00705944.dep_00706000(P1);
    if (B <> nil) and (B.F1C <> nil) and (A.F2C <> nil) and (P3 >= 0) and (P3 < A.F2C^.F8) then begin
      K := dep_004AA618(A.F2C^, P3);
      E := B.F1C.dep_00866D3C(K);
      if E <> nil then begin
        D := B.F1C.dep_00866BB4(K);
        Move(P4^, D^, E.F8);
      end;
    end;
  end;
end;
end.
