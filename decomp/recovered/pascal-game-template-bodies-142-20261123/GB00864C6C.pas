unit GB00864C6C;
// sym: TL00864C6C.sub_00864C6C
interface
type
T20 = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  function V1C: string; virtual;
end;
T24 = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TObject;
end;
TG = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: Boolean;
  function dep_0070653C(const S: string; A: Integer): T24;
end;
TL00864C6C = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: string;
  Pad1: array[0..3] of Byte;
  F10: Boolean;
  F11: Boolean;
  Pad2: array[0..$20-$12-1] of Byte;
  F20: T20;
  F24: T24;
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  function dep_008649F8: Integer;
  procedure dep_00865130;
  procedure sub_00864C6C;
end;
function dep_0040C138(const S: string): string;
function dep_00705944: TG;
function dep_008CEC54(const Fmt: string; const Args: array of const): string;
implementation
procedure T20.V00; begin end; procedure T20.V04; begin end; procedure T20.V08; begin end; procedure T20.V0C; begin end;
procedure T20.V10; begin end; procedure T20.V14; begin end; procedure T20.V18; begin end;
function T20.V1C: string; begin end;
function TG.dep_0070653C(const S: string; A: Integer): T24; begin Result := nil; end;
procedure TL00864C6C.V00; begin end; procedure TL00864C6C.V04; begin end; procedure TL00864C6C.V08; begin end; procedure TL00864C6C.V0C; begin end;
procedure TL00864C6C.V10; begin end; procedure TL00864C6C.V14; begin end; procedure TL00864C6C.V18; begin end;
procedure TL00864C6C.V1C; begin end;
function TL00864C6C.dep_008649F8: Integer; begin Result := 0; end;
procedure TL00864C6C.dep_00865130; begin end;
function dep_0040C138(const S: string): string; begin end;
function dep_00705944: TG; begin Result := nil; end;
function dep_008CEC54(const Fmt: string; const Args: array of const): string; begin end;
procedure TL00864C6C.sub_00864C6C;
begin
  V1C;
  if Length(dep_0040C138(F20.V1C)) > 0 then
  begin
    F24 := dep_00705944.dep_0070653C(F20.V1C, dep_008649F8);
    F10 := dep_00705944.F48;
  end;
  F11 := True;
  if F24 <> nil then
  begin
    F24.F60 := Self;
    dep_00865130;
    if F10 then
      dep_008CEC54('Compile script error: %s', [F8]);
  end;
end;
end.
