unit GB006C51C4;
interface
type
TL = class(TObject) Pad: Integer; F8: Integer; end;
TA = class(TObject) Pad: array[4..$2B] of Byte; F2C: TL; end;
TC = class(TObject) function dep_00866B98(P: Pointer): Integer; end;
TB = class(TObject) Pad: array[4..$1B] of Byte; F1C: TC; end;
TM = class(TObject)
  function dep_00706048(P: Pointer): TA;
  function dep_00706000(P: Pointer): TB;
end;
function dep_00705944: TM;
function dep_004AA618(L: TL; I: Integer): Pointer;
function sub_006C51C4(A, B, C: Integer; Idx: Integer; N1, N2: Pointer): Integer;
implementation
function TC.dep_00866B98(P: Pointer): Integer; begin Result := 0; end;
function TM.dep_00706048(P: Pointer): TA; begin Result := nil; end;
function TM.dep_00706000(P: Pointer): TB; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
function dep_004AA618(L: TL; I: Integer): Pointer; begin Result := nil; end;
function sub_006C51C4(A, B, C: Integer; Idx: Integer; N1, N2: Pointer): Integer;
var M: TA; N: TB;
begin
  M := dep_00705944.dep_00706048(N1);
  if M <> nil then begin
    N := dep_00705944.dep_00706000(N2);
    if (N <> nil) and (N.F1C <> nil) and (M.F2C <> nil) and (Idx >= 0) and (Idx < M.F2C.F8) then
      Result := N.F1C.dep_00866B98(dep_004AA618(TL(Integer(M.F2C) * 1), Idx))
    else Result := 0;
  end else Result := 0;
end;
end.
