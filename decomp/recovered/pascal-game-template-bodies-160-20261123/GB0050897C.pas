unit GB0050897C;
interface
type
TAffineVector = array[0..2] of Single;
TVector = array[0..3] of Single;
TAVA = array[0..0] of TAffineVector;
PAVA = ^TAVA;
TVA = array[0..0] of TVector;
PVA = ^TVA;
TIA = array[0..0] of Integer;
PIA = ^TIA;
TBaseL = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: Integer;
  procedure V0; virtual;
  procedure V4; virtual;
  procedure dep_V08(Src: TBaseL); virtual;
  procedure dep_004A95B4(N: Integer);
end;
TC004A89AC = class(TBaseL)
  Pad1: array[0..$24-$C-1] of Byte;
  F24: PAVA;
  constructor dep_004A9B84;
end;
TC004A8AAC = class(TBaseL)
  Pad1: array[0..$24-$C-1] of Byte;
  F24: PVA;
  constructor dep_004AA0E0;
end;
TIL = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: Integer;
  Pad1: array[0..$24-$C-1] of Byte;
  F24: PIA;
end;
TFr = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TC004A89AC;
  F10: TC004A89AC;
end;
TFrL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_004FB73C(I: Integer): TFr;
end;
TMO = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TC004A89AC;
  F10: TC004A89AC;
  Pad1: array[0..$34-$14-1] of Byte;
  F34: TIL;
  Pad2: array[0..$3C-$38-1] of Byte;
  F3C: TC004A8AAC;
  Pad3: array[0..$50-$40-1] of Byte;
  F50: Integer;
  F54: Integer;
  Pad4: array[0..$5C-$58-1] of Byte;
  F5C: Boolean;
  function dep_004F93D8: TC004A89AC;
  function dep_004F93F0: TC004A89AC;
end;
TC004F6368 = class(TMO)
  F60: TFrL;
end;
TOw = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TMO;
end;
TX = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TOw;
  Pad1: array[0..$1C-$C-1] of Byte;
  F1C: TIL;
  procedure sub_0050897C;
end;
implementation
{$R-}
procedure TBaseL.V0; begin end;
procedure TBaseL.V4; begin end;
procedure TBaseL.dep_V08(Src: TBaseL); begin end;
procedure TBaseL.dep_004A95B4(N: Integer); begin end;
constructor TC004A89AC.dep_004A9B84; begin end;
constructor TC004A8AAC.dep_004AA0E0; begin end;
function TFrL.dep_004FB73C(I: Integer): TFr; begin Result := nil; end;
function TMO.dep_004F93D8: TC004A89AC; begin Result := nil; end;
function TMO.dep_004F93F0: TC004A89AC; begin Result := nil; end;
procedure TX.sub_0050897C;
var J: Integer; IL: PIA; V, N: PAVA; C: PVA; TC, LM: PAVA; HasN, HasC, HasT, HasLM: Boolean;
  NV, NN, NT, NLM: TC004A89AC; NC: TC004A8AAC; MO: TMO; I, K: Integer;
begin
  MO := F8.F1C;
  IL := F1C.F24;
  V := MO.FC.F24;
  N := MO.F10.F24;
  C := MO.F3C.F24;
  if MO.F5C then begin
    if (MO.F50 > -1) and (MO.F50 < MO.F34.F8) then begin
      TC := MO.dep_004F93D8.F24;
      HasT := MO.dep_004F93D8.F8 = MO.FC.F8;
    end else begin
      TC := nil;
      HasT := False;
    end;
    if (MO.F54 > -1) and (MO.F54 < MO.F34.F8) then begin
      LM := MO.dep_004F93F0.F24;
      HasLM := MO.dep_004F93F0.F8 = MO.FC.F8;
    end else begin
      LM := nil;
      HasLM := False;
    end;
  end else begin
    TC := nil;
    HasT := False;
    LM := nil;
    HasLM := False;
  end;
  HasN := MO.FC.F8 = MO.F10.F8;
  HasC := MO.FC.F8 = MO.F3C.F8;
  NV := TC004A89AC.dep_004A9B84;
  NN := TC004A89AC.dep_004A9B84;
  NC := TC004A8AAC.dep_004AA0E0;
  NT := TC004A89AC.dep_004A9B84;
  NLM := TC004A89AC.dep_004A9B84;
  NV.dep_004A95B4(F1C.F8);
  if HasN then NN.dep_004A95B4(F1C.F8);
  if HasC then NC.dep_004A95B4(F1C.F8);
  if HasT then NT.dep_004A95B4(F1C.F8);
  if HasLM then NLM.dep_004A95B4(F1C.F8);
  if MO is TC004F6368 then begin
    for I := 0 to F1C.F8 - 1 do begin
      K := IL[I];
      if MO.FC.F8 > 0 then NV.F24[I] := V[K];
      if HasN and (MO.F10.F8 > 0) then NN.F24[I] := N[K];
      if HasC then NC.F24[I] := C[K];
      if HasT then NT.F24[I] := TC[K];
      if HasLM then NLM.F24[I] := LM[K];
    end;
    MO.FC.dep_V08(NV);
    MO.F10.dep_V08(NN);
    MO.F3C.dep_V08(NC);
    if HasT then MO.dep_004F93D8.dep_V08(NT);
    if HasLM then MO.dep_004F93F0.dep_V08(NLM);
    for J := 0 to TC004F6368(MO).F60.FC - 1 do begin
      with TC004F6368(MO) do begin
        V := F60.dep_004FB73C(J).FC.F24;
        N := F60.dep_004FB73C(J).F10.F24;
      end;
      for I := 0 to F1C.F8 - 1 do begin
        K := IL[I];
        NV.F24[I] := V[K];
        NN.F24[I] := N[K];
      end;
      with TC004F6368(MO) do begin
        F60.dep_004FB73C(J).FC.dep_V08(NV);
        F60.dep_004FB73C(J).F10.dep_V08(NN);
      end;
    end;
    for I := 0 to F1C.F8 - 1 do IL[I] := I;
  end else begin
    for I := 0 to F1C.F8 - 1 do begin
      K := IL[I];
      NV.F24[I] := V[K];
      if HasN then NN.F24[I] := N[K];
      if HasC then NC.F24[I] := C[K];
      if HasT then NT.F24[I] := TC[K];
      if HasLM then NLM.F24[I] := LM[K];
      IL[I] := I;
    end;
    MO.FC.dep_V08(NV);
    MO.F10.dep_V08(NN);
    MO.F3C.dep_V08(NC);
    if HasT then MO.dep_004F93D8.dep_V08(NT);
    if HasLM then MO.dep_004F93F0.dep_V08(NLM);
  end;
  NV.Free;
  NN.Free;
  NC.Free;
  NT.Free;
  NLM.Free;
end;

end.
