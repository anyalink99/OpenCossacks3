unit GB0075E67C;
//keep ["TC007C3160", "TC007AF5E8"]
interface
type
TC007C3160 = class(TObject)
  Pad0: array[0..$AC-5] of Byte;
  FAC: TObject;
  Pad1: array[0..$150-$B0-1] of Byte;
  F150: Boolean;
end;
TC007AF5E8 = class(TObject)
end;
TL = class(TObject)
  procedure dep_0089E038(P: TObject);
end;
TK = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: TObject;
end;
TS = class(TObject)
  F4: TK;
  F8: TL;
  FC: Integer;
  F10: Boolean;
  procedure sub_0075E67C(P: TObject);
end;
procedure dep_007BE014(O: TObject; B: Boolean);
procedure dep_00741C90(O: TObject);
implementation
procedure TL.dep_0089E038(P: TObject); begin end;
procedure dep_007BE014(O: TObject; B: Boolean); begin end;
procedure dep_00741C90(O: TObject); begin end;
procedure TS.sub_0075E67C(P: TObject);
begin
  if P <> nil then begin
    F8.dep_0089E038(P);
    if P is TC007C3160 then begin
      if F10 and (TC007C3160(P).FAC <> nil) then dep_007BE014(TC007C3160(P).FAC, False)
      else TC007C3160(P).F150 := False;
    end else if P is TC007AF5E8 then
      dep_007BE014(P, False);
    if not (P is TC007C3160) and (F4 <> nil) then dep_00741C90(F4.F68);
  end;
end;
end.
