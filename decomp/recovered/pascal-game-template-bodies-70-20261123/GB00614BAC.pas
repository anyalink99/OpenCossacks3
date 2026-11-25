unit GB00614BAC;
interface
type
TW0 = class(TObject)
  function dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
  function dep_008967B4(const P0: AnsiString; P1: Boolean): Boolean;
  function dep_008959F8(const P0: AnsiString): TW0;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TW0;
end;
TW1 = class(TObject)
  function dep_007CCD38(const S: AnsiString; B: Boolean): TObject;
end;
TV00614BAC = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  FC: Boolean;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(const P0: AnsiString); virtual;
  function dep_004CC5C8: TW1;
  procedure dep_00614EC4;
  procedure dep_00614EA0(O: TObject);
  function sub_00614BAC(A: TW0): Boolean;
end;
implementation
function TW0.dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
begin Result := ''; end;
function TW0.dep_008967B4(const P0: AnsiString; P1: Boolean): Boolean;
begin Result := False; end;
function TW0.dep_008959F8(const P0: AnsiString): TW0;
begin Result := nil; end;
function TW0.dep_008959B0: Integer;
begin Result := 0; end;
function TW0.dep_00895D5C(I: Integer): TW0;
begin Result := nil; end;
function TW1.dep_007CCD38(const S: AnsiString; B: Boolean): TObject;
begin Result := nil; end;
procedure TV00614BAC.V0;
begin end;
procedure TV00614BAC.V1;
begin end;
procedure TV00614BAC.V2;
begin end;
procedure TV00614BAC.V3(const P0: AnsiString);
begin end;
function TV00614BAC.dep_004CC5C8: TW1;
begin Result := nil; end;
procedure TV00614BAC.dep_00614EC4;
begin end;
procedure TV00614BAC.dep_00614EA0(O: TObject);
begin end;
function TV00614BAC.sub_00614BAC(A: TW0): Boolean;
var I: Integer; Arr, Item: TW0; O: TObject; S2: AnsiString;
begin
  Result := False;
  if A <> nil then begin
    V3(A.dep_00896BAC('Name', F8));
    FC := A.dep_008967B4('FullProgress', FC);
    Arr := A.dep_008959F8('ProgressObjects');
    if (Arr <> nil) and (dep_004CC5C8 <> nil) then begin
      dep_00614EC4;
      for I := 0 to Arr.dep_008959B0 - 1 do begin
        Item := Arr.dep_00895D5C(I);
        S2 := Item.dep_00896BAC('CustomName', '');
        O := dep_004CC5C8.dep_007CCD38(S2, True);
        if O <> nil then dep_00614EA0(O);
      end;
    end;
    Result := True;
  end;
end;
end.
