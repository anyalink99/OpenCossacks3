unit GB007A4A90;
interface
type
TEv = procedure(Sender: TObject) of object;
TH = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  FOn: TEv;
end;
TQ = class(TObject)
  F4: Boolean;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
end;
TX = class(TObject)
  F4: Integer;
  F8: TH;
  Pad0: array[0..$18-$C-1] of Byte;
  F18: Integer;
  F1C: Integer;
  F20: Byte;
  F24: Integer;
  function dep_007A4598: TQ;
  procedure dep_007A4A88;
  procedure sub_007A4A90;
end;
implementation
procedure TQ.V0; begin end;
procedure TQ.V1; begin end;
procedure TQ.V2; begin end;
procedure TQ.V3; begin end;
procedure TQ.V4; begin end;
procedure TQ.V5; begin end;
procedure TQ.V6; begin end;
function TX.dep_007A4598: TQ; begin Result := nil; end;
procedure TX.dep_007A4A88; begin end;
procedure TX.sub_007A4A90;
begin
  if F20 = 2 then begin
    while dep_007A4598 <> nil do begin
      if not dep_007A4598.F4 then Exit;
      F18 := 0;
      F1C := F18;
      dep_007A4598.V6;
      Inc(F24);
      if Assigned(F8.FOn) then F8.FOn(Self);
    end;
    dep_007A4A88;
  end;
end;
end.
