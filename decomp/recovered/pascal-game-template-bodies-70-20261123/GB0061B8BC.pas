unit GB0061B8BC;
interface
type
TW1 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Boolean;
  Pad1: array[0..34] of Byte;
  F34: Boolean;
  F35: Boolean;
end;
TW2 = class(TObject)
  function dep_0060590C(I: Integer): TW1;
end;
TV0061B8BC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW2;
  F10: Boolean;
  Pad1: array[0..81] of Byte;
  F63: Boolean;
  F64: Boolean;
  function dep_00605D68: Integer;
  function sub_0061B8BC(const Name: AnsiString): Boolean;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
begin Result := False; end;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
begin Result := 0; end;
function TW2.dep_0060590C(I: Integer): TW1;
begin Result := nil; end;
function TV0061B8BC.dep_00605D68: Integer;
begin Result := 0; end;
function TV0061B8BC.sub_0061B8BC(const Name: AnsiString): Boolean;
var S1, S2: AnsiString; I: Integer;
begin
  if dep_0040BE30(Name, 'Enabled') then Result := F63
  else if dep_0040BE30(Name, 'ForceMatrixOnDestroy') then Result := F64
  else if dep_0040BE30(Name, 'AutoStartNextPath') then Result := F10
  else begin
    I := dep_0089B208(Name, S1, S2);
    if dep_0040BE30(S1, 'PathsLooped') and (I >= 0) and (I < dep_00605D68) then
      Result := FC.dep_0060590C(I).F35
    else if dep_0040BE30(S1, 'PathsShowPath') and (I >= 0) and (I < dep_00605D68) then
      Result := FC.dep_0060590C(I).F10
    else if dep_0040BE30(S1, 'PathsInTravel') and (I >= 0) and (I < dep_00605D68) then
      Result := FC.dep_0060590C(I).F34
    else Result := False;
  end;
end;
end.
