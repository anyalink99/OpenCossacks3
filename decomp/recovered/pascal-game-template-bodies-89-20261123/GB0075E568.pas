unit GB0075E568;
interface
type
TBs = class(TObject)
  procedure dep_007BE014(B: Boolean);
end;
TC007C3160 = class(TBs)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Integer;
  FAC: TBs;
  PadB0: array[0..$150-$B0-1] of Byte;
  F150: Boolean;
  function dep_007C7EAC: Boolean;
end;
TC007AF5E8 = class(TBs)
  function dep_007B049C: Integer;
end;
TG = class(TObject)
  Pad0: array[0..$108-5] of Byte;
  F108: Integer;
  procedure dep_00741C90;
end;
TF = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: TG;
end;
TL = class(TObject)
  procedure dep_0089DD90(O: TObject);
end;
TX = class(TObject)
  F4: TF;
  F8: TL;
  PadC: Integer;
  F10, F11, F12: Boolean;
  function dep_0075E0B8(O: TObject): Boolean;
  procedure sub_0075E568(O: TObject);
end;
implementation
procedure TBs.dep_007BE014(B: Boolean); begin end;
function TC007C3160.dep_007C7EAC: Boolean; begin Result := False; end;
function TC007AF5E8.dep_007B049C: Integer; begin Result := 0; end;
procedure TG.dep_00741C90; begin end;
procedure TL.dep_0089DD90(O: TObject); begin end;
function TX.dep_0075E0B8(O: TObject): Boolean; begin Result := False; end;
procedure TX.sub_0075E568(O: TObject);
begin
  if dep_0075E0B8(O) then Exit;
  if O is TC007C3160 then begin
    if F11 and (TC007C3160(O).FA8 <> F4.F68.F108) then Exit;
    if F12 and not TC007C3160(O).dep_007C7EAC then Exit;
    if F10 and (TC007C3160(O).FAC <> nil) then begin
      if not dep_0075E0B8(TC007C3160(O).FAC) then begin
        TC007C3160(O).FAC.dep_007BE014(True);
        F8.dep_0089DD90(TC007C3160(O).FAC);
      end;
    end else begin
      F8.dep_0089DD90(O);
      TC007C3160(O).F150 := True;
    end;
    if F4 <> nil then F4.F68.dep_00741C90;
  end else if O is TC007AF5E8 then begin
    if F11 and (TC007AF5E8(O).dep_007B049C <> F4.F68.F108) then Exit;
    F8.dep_0089DD90(O);
    TC007AF5E8(O).dep_007BE014(True);
    if F4 <> nil then F4.F68.dep_00741C90;
  end;
end;
end.