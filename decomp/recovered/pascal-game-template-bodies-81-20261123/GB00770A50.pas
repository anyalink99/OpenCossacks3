unit GB00770A50;
interface
type
TC004E72F8 = class(TObject) end;
TK = class(TObject)
  procedure dep_00434E90(P: TObject);
end;
TJ = class(TObject)
  function dep_004EA8F4: TK;
end;
TH = class(TObject)
  Pad: array[0..$24-4-1] of Byte;
  F24: TJ;
  procedure dep_004EBF9C(const S: AnsiString);
  procedure dep_004ED22C;
  procedure dep_004EC124(B: Boolean);
end;
TG = class(TObject)
  function dep_004EF158: TH;
end;
TO1 = class(TObject)
  Pad: array[0..$18-4-1] of Byte;
  F18: TG;
end;
TM = class(TObject)
  function dep_00870B20: TO1;
end;
TL = class(TObject)
  Pad: array[0..$1C-4-1] of Byte;
  F1C: TM;
end;
TX = class(TObject)
  Pad: array[0..$268-4-1] of Byte;
  F268: TL;
  function sub_00770A50(A: Integer; P: TObject): Boolean;
end;
implementation
procedure TK.dep_00434E90(P: TObject); begin end;
function TJ.dep_004EA8F4: TK; begin Result := nil; end;
procedure TH.dep_004EBF9C(const S: AnsiString); begin end;
procedure TH.dep_004ED22C; begin end;
procedure TH.dep_004EC124(B: Boolean); begin end;
function TG.dep_004EF158: TH; begin Result := nil; end;
function TM.dep_00870B20: TO1; begin Result := nil; end;
function TX.sub_00770A50(A: Integer; P: TObject): Boolean;
var O: TO1;
begin
  Result := False;
  O := F268.F1C.dep_00870B20;
  if O <> nil then
  begin
    if not (TObject(O.F18.dep_004EF158.F24) is TC004E72F8) then
      O.F18.dep_004EF158.dep_004EBF9C('TOSWPersistentImage');
    O.F18.dep_004EF158.dep_004ED22C;
    O.F18.dep_004EF158.F24.dep_004EA8F4.dep_00434E90(P);
    O.F18.dep_004EF158.dep_004EC124(False);
    Result := True;
  end;
end;
end.
