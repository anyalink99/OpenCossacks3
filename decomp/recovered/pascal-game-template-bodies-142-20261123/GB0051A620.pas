unit GB0051A620;
// sym: TL0051A620.sub_0051A620
// binds: {"Variants.@VarClr": "419B00"}
// keep: ["TC0051879C"]
interface
type
T24 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: string;
end;
TC0051879C = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: T24;
  constructor dep_00517364;
  procedure dep_00517400(A: TObject);
  procedure dep_00517C98;
  function dep_00517DB4(K: Byte): Boolean;
end;
TL0051A620 = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
  procedure V30; virtual;
  procedure V34; virtual;
  function V38(const S: string; N: Integer; const V: Variant): Integer; virtual;
  function dep_00519638(O: TC0051879C; S: TL0051A620; var N: Integer; var V: Variant): Boolean;
  function sub_0051A620(A: TObject): Integer;
end;
implementation
constructor TC0051879C.dep_00517364; begin end;
procedure TC0051879C.dep_00517400(A: TObject); begin end;
procedure TC0051879C.dep_00517C98; begin end;
function TC0051879C.dep_00517DB4(K: Byte): Boolean; begin Result := False; end;
procedure TL0051A620.V00; begin end; procedure TL0051A620.V04; begin end; procedure TL0051A620.V08; begin end; procedure TL0051A620.V0C; begin end;
procedure TL0051A620.V10; begin end; procedure TL0051A620.V14; begin end; procedure TL0051A620.V18; begin end; procedure TL0051A620.V1C; begin end;
procedure TL0051A620.V20; begin end; procedure TL0051A620.V24; begin end; procedure TL0051A620.V28; begin end; procedure TL0051A620.V2C; begin end;
procedure TL0051A620.V30; begin end; procedure TL0051A620.V34; begin end;
function TL0051A620.V38(const S: string; N: Integer; const V: Variant): Integer; begin Result := 0; end;
function TL0051A620.dep_00519638(O: TC0051879C; S: TL0051A620; var N: Integer; var V: Variant): Boolean; begin Result := False; end;
function TL0051A620.sub_0051A620(A: TObject): Integer;
var
  S: string;
  N: Integer;
  V: Variant;
  O: TC0051879C;
begin
  O := TC0051879C.dep_00517364;
  O.dep_00517400(A);
  O.dep_00517C98;
  Result := 0;
  if O.dep_00517DB4(5) then
  begin
    S := O.F24.F8;
    if O.dep_00517DB4(8) then
      if dep_00519638(O, Self, N, V) then
        Result := V38(S, N, V);
  end;
  O.Free;
end;
end.
