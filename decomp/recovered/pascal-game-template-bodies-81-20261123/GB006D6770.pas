unit GB006D6770;
interface
type
TEv = procedure(Sender: TObject) of object;
TPArr = array[0..0] of Pointer;
PPArr = ^TPArr;
TOx = class(TObject)
  Pad0: array[0..$13C-5] of Byte;
  F13C: TObject;
  procedure dep_006CDC90(E: TEv);
end;
TL = class(TObject)
  F4: Integer;
  F8: PPArr;
  FC: Integer;
  procedure dep_0089DE54(I: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TL;
  function dep_006D6040(P: Pointer): TOx;
  function dep_004CC5C8: TObject;
  procedure dep_006D62EC(P: Pointer);
  procedure dep_006D67E4(Sender: TObject);
  procedure sub_006D6770(I: Integer);
end;
implementation
procedure TOx.dep_006CDC90(E: TEv); begin end;
procedure TL.dep_0089DE54(I: Integer); begin end;
function TX.dep_006D6040(P: Pointer): TOx; begin Result := nil; end;
function TX.dep_004CC5C8: TObject; begin Result := nil; end;
procedure TX.dep_006D62EC(P: Pointer); begin end;
procedure TX.dep_006D67E4(Sender: TObject); begin end;
procedure TX.sub_006D6770(I: Integer);
var P: Pointer; O: TOx;
begin
  if (I >= 0) and (I < F5C.FC) then begin
    P := F5C.F8^[I];
    O := dep_006D6040(P);
    if (O <> nil) and (dep_004CC5C8 = O.F13C) then begin
      dep_006D62EC(P);
      O.F13C := nil;
    end;
    if O <> nil then
      O.dep_006CDC90(dep_006D67E4);
    F5C.dep_0089DE54(I);
  end;
end;
end.
