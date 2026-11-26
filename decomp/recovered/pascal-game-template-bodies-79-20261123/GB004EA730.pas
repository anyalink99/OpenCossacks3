unit GB004EA730;
interface
type
TPA = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure Assign(S: TObject); virtual;
  procedure dep_00434E90(S: TObject);
end;
TC0043047C = class(TObject) end;
TC004305D0 = class(TObject) end;
TC004C1FAC = class(TObject)
  function dep_004C25FC(B: Integer): TObject;
end;
TC004E72F8 = class(TObject)
  function dep_004EA8F4: TPA;
  procedure dep_00425698(S: TObject);
  procedure sub_004EA730(Source: TObject);
end;
implementation
procedure TPA.V0; begin end;
procedure TPA.V1; begin end;
procedure TPA.Assign(S: TObject); begin end;
procedure TPA.dep_00434E90(S: TObject); begin end;
function TC004C1FAC.dep_004C25FC(B: Integer): TObject; begin Result := nil; end;
function TC004E72F8.dep_004EA8F4: TPA; begin Result := nil; end;
procedure TC004E72F8.dep_00425698(S: TObject); begin end;
procedure TC004E72F8.sub_004EA730(Source: TObject);
begin
  if Source <> nil then begin
    if Source is TC004E72F8 then dep_004EA8F4.Assign(TC004E72F8(Source).dep_004EA8F4)
    else if Source is TC0043047C then dep_004EA8F4.Assign(Source)
    else if Source is TC004305D0 then dep_004EA8F4.Assign(Source)
    else if Source is TC004C1FAC then begin
      Source := TC004C1FAC(Source).dep_004C25FC(0);
      dep_004EA8F4.dep_00434E90(Source);
      Source.Free;
    end else dep_00425698(Source);
  end else dep_00425698(Source);
end;
end.
