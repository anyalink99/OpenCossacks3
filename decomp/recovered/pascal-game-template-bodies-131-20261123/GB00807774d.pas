unit GB00807774d;
interface
type
TW0 = class(TObject)
  function dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
  function dep_008959F8(const P0: AnsiString): TW0;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TW0;
end;
TW1 = class(TObject)
  procedure dep_00807280(A: TW0);
end;
TW2 = class(TObject)
  procedure dep_00807DE4(A: TW0);
end;
TW3 = class(TObject)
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
  procedure V19; virtual;
  function dep_00808138: TW2;
end;
TV00807774 = class(TObject)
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
  procedure V19; virtual;
  function dep_00807754: TW1;
  procedure sub_00807774(A: TW0);
public
  Pad0: array[0..23] of Byte;
  F1C: AnsiString;
  F20: TW3;
end;
implementation
function TW0.dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString; begin Result := ''; end;
function TW0.dep_008959F8(const P0: AnsiString): TW0; begin Result := nil; end;
function TW0.dep_008959B0: Integer; begin Result := 0; end;
function TW0.dep_00895D5C(I: Integer): TW0; begin Result := nil; end;
procedure TW1.dep_00807280(A: TW0); begin end;
procedure TW2.dep_00807DE4(A: TW0); begin end;
procedure TW3.V0; begin end; procedure TW3.V1; begin end; procedure TW3.V2; begin end; procedure TW3.V3; begin end;
procedure TW3.V4; begin end; procedure TW3.V5; begin end; procedure TW3.V6; begin end; procedure TW3.V7; begin end;
procedure TW3.V8; begin end; procedure TW3.V9; begin end; procedure TW3.V10; begin end; procedure TW3.V11; begin end;
procedure TW3.V12; begin end; procedure TW3.V13; begin end; procedure TW3.V14; begin end; procedure TW3.V15; begin end;
procedure TW3.V16; begin end; procedure TW3.V17; begin end; procedure TW3.V18; begin end; procedure TW3.V19; begin end;
function TW3.dep_00808138: TW2; begin Result := nil; end;
procedure TV00807774.V0; begin end; procedure TV00807774.V1; begin end; procedure TV00807774.V2; begin end; procedure TV00807774.V3; begin end;
procedure TV00807774.V4; begin end; procedure TV00807774.V5; begin end; procedure TV00807774.V6; begin end; procedure TV00807774.V7; begin end;
procedure TV00807774.V8; begin end; procedure TV00807774.V9; begin end; procedure TV00807774.V10; begin end; procedure TV00807774.V11; begin end;
procedure TV00807774.V12; begin end; procedure TV00807774.V13; begin end; procedure TV00807774.V14; begin end; procedure TV00807774.V15; begin end;
procedure TV00807774.V16; begin end; procedure TV00807774.V17; begin end; procedure TV00807774.V18; begin end; procedure TV00807774.V19; begin end;
function TV00807774.dep_00807754: TW1; begin Result := nil; end;
procedure TV00807774.sub_00807774(A: TW0);
var Arr: TW0; W1: TW1; W2: TW2; I: Integer;
begin
  if A = nil then Exit;
  begin
    V19;
    F1C := A.dep_00896BAC('Name', F1C);
    Arr := A.dep_008959F8('RiverDecalSubsets');
    if Arr <> nil then
      for I := 0 to Arr.dep_008959B0 - 1 do begin
        W1 := dep_00807754;
        W1.dep_00807280(Arr.dep_00895D5C(I));
      end;
    Arr := A.dep_008959F8('TransitionDecals');
    F20.V19;
    if Arr <> nil then
      for I := 0 to Arr.dep_008959B0 - 1 do begin
        W2 := F20.dep_00808138;
        W2.dep_00807DE4(Arr.dep_00895D5C(I));
      end;
  end;
end;
end.
