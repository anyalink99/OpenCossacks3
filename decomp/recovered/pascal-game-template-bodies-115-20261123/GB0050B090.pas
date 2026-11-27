unit GB0050B090;
interface
type
TPT = record DeltaTime, NewTime: Double; end;
TEv = procedure(Sender: TObject; const A, B: Double) of object;
TCC = class(TObject)
  procedure v0; virtual;
  procedure v4; virtual;
  procedure v8; virtual;
  procedure vC; virtual;
  procedure v10; virtual;
  procedure v14; virtual;
  procedure v18; virtual;
  procedure v1C; virtual;
  procedure v20; virtual;
  procedure v24; virtual;
  procedure v28; virtual;
  procedure v2C; virtual;
  procedure DoProgress(const PT: TPT); virtual;
end;
TPA = array[0..1000] of Pointer;
TL = class(TObject)
  FList: ^TPA;
  FCount: Integer;
end;
TSc = class(TObject)
  procedure dep_004D06D4(const A, B: Double);
end;
TApp = class(TObject)
  procedure dep_0047C6C8;
end;
TLst = class(TObject)
  function dep_00424DAC(P: Pointer): Integer;
end;
TCad = class(TObject)
  Pad: array[0..$1C-5] of Byte;
  FState: set of 0..7;
  Pad1: array[0..$30-$1D-1] of Byte;
  F30: TL;
  F34: TSc;
  F38: Double;
  F40: Boolean;
  F44: Integer;
  F48: Byte;
  F50, F58, F60, F68, F70: Double;
  F78, F80, F88: TEv;
  F90, F94: Integer;
  F98: Boolean;
  FA0: Int64;
  FA8, FB0, FB8, FC0, FC8: Double;
  FD0: Integer;
  function dep_0050B6A8: Double;
  procedure sub_0050B090;
end;
var
  dep_008FC6AC: ^TApp;
  dep_00902EF8: TLst;
procedure dep_00412538(A: Integer); stdcall;
implementation
procedure TCC.v0; begin end; procedure TCC.v4; begin end; procedure TCC.v8; begin end; procedure TCC.vC; begin end;
procedure TCC.v10; begin end; procedure TCC.v14; begin end; procedure TCC.v18; begin end; procedure TCC.v1C; begin end;
procedure TCC.v20; begin end; procedure TCC.v24; begin end; procedure TCC.v28; begin end; procedure TCC.v2C; begin end;
procedure TCC.DoProgress(const PT: TPT); begin end;
procedure TSc.dep_004D06D4(const A, B: Double); begin end;
procedure TApp.dep_0047C6C8; begin end;
function TLst.dep_00424DAC(P: Pointer): Integer; begin Result := 0; end;
function TCad.dep_0050B6A8: Double; begin Result := 0; end;
procedure dep_00412538(A: Integer); stdcall; begin end;
procedure TCad.sub_0050B090;
var TotalDelta: Double; N: Integer; PT: TPT; I: Integer;
begin
  if F90 < 0 then Exit;
  if not F40 then Exit;
  if F44 >= 0 then dep_00412538(F44);
  if F48 = 1 then begin
    dep_008FC6AC^.dep_0047C6C8;
    if dep_00902EF8 = nil then Exit;
    if dep_00902EF8.dep_00424DAC(Self) < 0 then Exit;
  end;
  Inc(F90);
  try
    FA0 := FA0 + 1;
    if F98 then begin
      if FD0 > 0 then FC0 := 1 / FD0 * F38
      else FC0 := dep_0050B6A8 - FC8;
      F50 := FC8;
      F58 := FC0 / F38 + F58;
      if FC0 > FC8 then FC0 := FC8;
      FA8 := FC8 - FC0;
    end else begin
      if FD0 > 0 then begin
        FC0 := 1 / FD0 * F38;
        FC8 := FC8 + FC0;
      end else begin
        FC8 := dep_0050B6A8;
        FC0 := FC8 - FA8;
      end;
    end;
    if (FC0 >= F68) and (FC0 >= F70) then begin
      if (F60 > 0) and (FC0 > F60) then begin
        if F98 then begin
          FC0 := F60;
          FA8 := FC8 - FC0;
        end else begin
          F58 := (FC0 - F60) / F38 + F58;
          FC0 := F60;
          FC8 := FA8 + FC0;
        end;
        F50 := FC8;
      end;
      TotalDelta := FC0;
      if F70 > 0 then FC0 := F70;
      N := 0;
      if (TotalDelta >= FC0) and Assigned(F80) and not (4 in FState) then begin
        F80(Self, FC0, FC8);
        N := 1;
      end;
      while TotalDelta >= FC0 do begin
        Inc(N);
        FA8 := FA8 + FC0;
        if (F34 <> nil) and (FC0 <> 0) then begin
          F90 := -F90;
          try
            F34.dep_004D06D4(FC0, FA8);
          finally
            F90 := -F90;
          end;
        end;
        PT.DeltaTime := FC0;
        PT.NewTime := FA8;
        if not F98 and (F30 <> nil) then
          for I := 0 to F30.FCount - 1 do
            if F30.FList^[I] <> nil then TCC(F30.FList^[I]).DoProgress(PT);
        if Assigned(F78) and not (4 in FState) then F78(Self, FC0, FA8);
        if FC0 <= 0 then Break;
        TotalDelta := TotalDelta - FC0;
      end;
      if (N > 0) and Assigned(F88) then F88(Self, FC0, FC8);
    end;
  finally
    Dec(F90);
  end;
end;
end.
