unit GB00698668;
interface
type
TP = class(TObject)
  procedure dep_0078F770(D: TP);
end;
T6C = class(TObject)
  procedure dep_0078AC34;
  procedure dep_0078AC04(V: Integer);
  procedure dep_0078D5C8;
end;
TU = class(TObject)
  Pad: array[0..$6C-4-1] of Byte;
  F6C: T6C;
  function dep_0078EBD8(P: TP): Boolean;
end;
TL = class(TObject)
  function dep_0078FFF4: Integer;
  function dep_0078F8E4(I: Integer): TU;
end;
TW = class(TObject)
  function dep_00706180(V: Integer): TP;
  function dep_00705DBC: TL;
end;
function dep_00705944: TW;
procedure sub_00698668(A, B: Integer); stdcall;
implementation
procedure TP.dep_0078F770(D: TP); begin end;
procedure T6C.dep_0078AC34; begin end;
procedure T6C.dep_0078AC04(V: Integer); begin end;
procedure T6C.dep_0078D5C8; begin end;
function TU.dep_0078EBD8(P: TP): Boolean; begin Result := False; end;
function TL.dep_0078FFF4: Integer; begin Result := 0; end;
function TL.dep_0078F8E4(I: Integer): TU; begin Result := nil; end;
function TW.dep_00706180(V: Integer): TP; begin Result := nil; end;
function TW.dep_00705DBC: TL; begin Result := nil; end;
function dep_00705944: TW; begin Result := nil; end;
procedure sub_00698668(A, B: Integer); stdcall;
var S, D: TP; I: Integer;
begin
  S := dep_00705944.dep_00706180(A);
  D := dep_00705944.dep_00706180(B);
  if (S <> nil) and (D <> nil) and (S <> D) then
  begin
    S.dep_0078F770(D);
    for I := 0 to dep_00705944.dep_00705DBC.dep_0078FFF4 - 1 do
      if dep_00705944.dep_00705DBC.dep_0078F8E4(I).dep_0078EBD8(D)
        or dep_00705944.dep_00705DBC.dep_0078F8E4(I).dep_0078EBD8(S) then
      begin
        dep_00705944.dep_00705DBC.dep_0078F8E4(I).F6C.dep_0078AC34;
        dep_00705944.dep_00705DBC.dep_0078F8E4(I).F6C.dep_0078AC04(0);
        dep_00705944.dep_00705DBC.dep_0078F8E4(I).F6C.dep_0078D5C8;
      end;
  end;
end;
end.
