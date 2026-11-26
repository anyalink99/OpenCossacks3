unit GB00806E20;
interface
type
TQ = class(TObject)
  procedure dep_00806A38(N: TObject);
end;
TN = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TObject;
  function dep_008959F8(const S: AnsiString): TN;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(const S: AnsiString);
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0C = class of TD008986C0;
TX = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V4C; virtual;
  function dep_00806D20: TQ;
  procedure dep_00807060;
  procedure sub_00806E20(const S: AnsiString);
end;
var dep_00894E68: TD008986C0C;
implementation
procedure TQ.dep_00806A38(N: TObject); begin end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TObject; begin Result := nil; end;
function TN.dep_008959F8(const S: AnsiString): TN; begin Result := nil; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(const S: AnsiString); begin end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3; begin end;
procedure TX.V4; begin end;
procedure TX.V5; begin end;
procedure TX.V6; begin end;
procedure TX.V7; begin end;
procedure TX.V8; begin end;
procedure TX.V9; begin end;
procedure TX.V10; begin end;
procedure TX.V11; begin end;
procedure TX.V12; begin end;
procedure TX.V13; begin end;
procedure TX.V14; begin end;
procedure TX.V15; begin end;
procedure TX.V16; begin end;
procedure TX.V17; begin end;
procedure TX.V18; begin end;
procedure TX.V4C; begin end;
function TX.dep_00806D20: TQ; begin Result := nil; end;
procedure TX.dep_00807060; begin end;
procedure TX.sub_00806E20(const S: AnsiString);
var L: TD008986C0; N: TN; Q: TQ; I: Integer;
begin
  if S <> '' then
  begin
    L := dep_00894E68.dep_008986C0;
    L.dep_0089917C(S);
    N := L.dep_008990A4(0);
    if N = nil then
    begin
      L.Free;
      Exit;
    end;
    V4C;
    N := N.dep_008959F8('DecalSetList');
    for I := 0 to N.dep_008959B0 - 1 do
    begin
      Q := dep_00806D20;
      Q.dep_00806A38(N.dep_00895D5C(I));
    end;
    L.Free;
    dep_00807060;
  end;
end;
end.
