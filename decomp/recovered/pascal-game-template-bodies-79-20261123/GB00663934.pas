unit GB00663934;
interface
type
TAC = class(TObject)
  function dep_007B03C0: TObject;
end;
TA8 = class(TObject)
  function dep_0078EB78(P: TA8): Boolean;
end;
TC007C3160 = class(TObject)
  Pad0: array[0..$A8-$4-1] of Byte;
  FA8: TA8;
  FAC: TAC;
end;
TOb = class(TObject)
  procedure dep_007BDF6C(A, B, C, D: Single);
  function dep_007BDF54: Integer;
  function dep_007BDF28(I: Integer): TObject;
  function dep_007B049C: TA8;
end;
TM = class(TObject)
  function dep_007060D8(Id: Integer): TOb;
end;
function sub_00663934(Id: Integer; A, B, C, D: Single): TObject; stdcall;
function dep_00705944: TM;
implementation
function TAC.dep_007B03C0: TObject; begin Result := nil; end;
function TA8.dep_0078EB78(P: TA8): Boolean; begin Result := False; end;
procedure TOb.dep_007BDF6C(A, B, C, D: Single); begin end;
function TOb.dep_007BDF54: Integer; begin Result := 0; end;
function TOb.dep_007BDF28(I: Integer): TObject; begin Result := nil; end;
function TOb.dep_007B049C: TA8; begin Result := nil; end;
function TM.dep_007060D8(Id: Integer): TOb; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
function sub_00663934(Id: Integer; A, B, C, D: Single): TObject; stdcall;
var O: TOb; I: Integer;
begin
  Result := nil;
  O := dep_00705944.dep_007060D8(Id);
  if O <> nil then
  begin
    O.dep_007BDF6C(A, B, C, D);
    for I := 0 to O.dep_007BDF54 - 1 do
      if (O.dep_007BDF28(I) is TC007C3160) and (TC007C3160(O.dep_007BDF28(I)).FAC <> nil) and
         ((TC007C3160(O.dep_007BDF28(I)).FA8 = O.dep_007B049C) or
          O.dep_007B049C.dep_0078EB78(TC007C3160(O.dep_007BDF28(I)).FA8)) then
      begin
        Result := TC007C3160(O.dep_007BDF28(I)).FAC.dep_007B03C0;
        Break;
      end;
  end;
end;
end.
