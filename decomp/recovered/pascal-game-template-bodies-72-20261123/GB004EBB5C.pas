unit GB004EBB5C;
interface
type
TS = set of 0..7;
TR64 = record A: array[0..15] of Integer; end;
TP004EBB5C = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure Assign(Source: TObject); virtual;
end;
TA = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure Assign(Source: TObject); virtual;
end;
TC0043047C = class(TObject)
end;
TC004305D0 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TObject;
end;
TDC = class(TObject)
  procedure dep_004EB998(O: TDC);
end;
TC004E7E5C = class(TP004EBB5C)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Byte;
  F1D: Byte;
  F1E: Byte;
  F1F: Byte;
  F20: Byte;
  F21: Byte;
  F22: TS;
  F23: Byte;
  F24: TA;
  F28: Byte;
  Pad1: array[0..$34-$29-1] of Byte;
  F34: Byte;
  Pad2: array[0..$50-$35-1] of Byte;
  F50: Byte;
  Pad3: array[0..$68-$51-1] of Byte;
  F68, F6C, F70, F74, F78, F7C, F80, F84, F88, F8C: Integer;
  F90: Byte;
  Pad4: array[0..2] of Byte;
  F94: TR64;
  FD4: TA;
  FD8: Integer;
  FDC: TDC;
  function dep_004EC2A0: TA;
  function dep_004EC2E0: TA;
  procedure dep_004EBF20(O: TA);
  function dep_004EBDD0: Integer;
  procedure dep_004EBD78(I: Integer);
  function dep_004EBD6C: Boolean;
  procedure Assign(Source: TObject); override;
end;
implementation
procedure TP004EBB5C.V0; begin end;
procedure TP004EBB5C.V1; begin end;
procedure TP004EBB5C.Assign(Source: TObject); begin end;
procedure TA.V0; begin end;
procedure TA.V1; begin end;
procedure TA.Assign(Source: TObject); begin end;
procedure TDC.dep_004EB998(O: TDC); begin end;
function TC004E7E5C.dep_004EC2A0: TA; begin Result := nil; end;
function TC004E7E5C.dep_004EC2E0: TA; begin Result := nil; end;
procedure TC004E7E5C.dep_004EBF20(O: TA); begin end;
function TC004E7E5C.dep_004EBDD0: Integer; begin Result := 0; end;
procedure TC004E7E5C.dep_004EBD78(I: Integer); begin end;
function TC004E7E5C.dep_004EBD6C: Boolean; begin Result := False; end;
procedure TC004E7E5C.Assign(Source: TObject);
begin
  if Source <> nil then
  begin
    if Source is TC004E7E5C then
    begin
      if Source <> Self then
        with TC004E7E5C(Source) do
        begin
          Self.F28 := F28;
          Self.F1C := F1C;
          Self.F1D := F1D;
          Self.F1F := F1F;
          Self.F50 := F50;
          Self.F20 := F20;
          Self.F21 := F21;
          Self.F34 := F34;
          Self.dep_004EC2A0.Assign(dep_004EC2A0);
          Self.dep_004EC2E0.Assign(dep_004EC2E0);
          Self.F23 := F23;
          Self.dep_004EBF20(F24);
          Self.F22 := [0, 1];
          Self.F1E := F1E;
          Self.F68 := F68;
          Self.F6C := F6C;
          Self.F70 := F70;
          Self.F74 := F74;
          Self.F78 := F78;
          Self.F7C := F7C;
          Self.F80 := F80;
          Self.F84 := F84;
          Self.F88 := F88;
          Self.F8C := F8C;
          Self.F90 := F90;
          Self.F94 := F94;
          Self.FD4.Assign(FD4);
          Self.FD8 := FD8;
          Self.dep_004EBD78(dep_004EBDD0);
          if Self.dep_004EBD6C then
            Self.FDC.dep_004EB998(FDC);
        end;
    end
    else if Source is TC0043047C then
      F24.Assign(Source)
    else if Source is TC004305D0 then
      F24.Assign(TC004305D0(Source).FC)
    else
      inherited Assign(Source);
  end
  else
  begin
    F23 := 1;
    dep_004EBF20(nil);
    F22 := [0, 1];
  end;
end;
end.
