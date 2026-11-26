// symbol=GB007CB48C.sub_007CB48C keep=@Outer size=746
unit GB007CB48C;
interface
type
  TMat = record A: array[0..15] of Single; end;
  TVec4 = record X, Y, Z, W: Single; end;
  TFA0 = class(TObject)
    Pad0: array[0..$EC-4-1] of Byte;
    FEC: Byte;
    function dep_005530DC(P: Integer): TMat;
  end;
  TFA4 = class(TObject)
    Pad0: array[0..$A0-4-1] of Byte;
    FA0: TFA0;
    Pad1: array[0..$B4-$A4-1] of Byte;
    FB4: Integer;
    function dep_005694DC(var A, B: TMat; var C, D, E, F: TVec4): Boolean;
  end;
  TItem = class(TObject)
    Pad0: array[0..$A4-4-1] of Byte;
    FA4: TFA4;
    function dep_007CCFF8: Boolean;
    function dep_007CD060: Boolean;
    function dep_007CD1E0(var A, B, C, D: TVec4): Boolean;
    function dep_007CD094: string;
  end;
  PItem = ^TItem;
  PObject = ^TObject;
  TOb = class(TObject)
    function dep_007CA844: Single;
  end;
  TList = class(TObject)
    function dep_004C9D90: Integer;
    function dep_004C9D70(I: Integer): TItem;
    procedure dep_007CA360(const S: string);
  end;
var dep_008FCB10: PItem; dep_008FC4B8: PObject;
procedure dep_004A50B8(var M: TMat);
procedure Outer(O: TOb; var Best: Single);
implementation
function TFA0.dep_005530DC(P: Integer): TMat; begin Result.A[0] := 0; end;
function TFA4.dep_005694DC(var A, B: TMat; var C, D, E, F: TVec4): Boolean; begin Result := False; end;
function TItem.dep_007CCFF8: Boolean; begin Result := False; end;
function TItem.dep_007CD060: Boolean; begin Result := False; end;
function TItem.dep_007CD1E0(var A, B, C, D: TVec4): Boolean; begin Result := False; end;
function TItem.dep_007CD094: string; begin Result := ''; end;
function TOb.dep_007CA844: Single; begin Result := 0; end;
function TList.dep_004C9D90: Integer; begin Result := 0; end;
function TList.dep_004C9D70(I: Integer): TItem; begin Result := nil; end;
procedure TList.dep_007CA360(const S: string); begin end;
procedure dep_004A50B8(var M: TMat); begin end;
procedure Outer(O: TOb; var Best: Single);
var P40: TMat; P50, P60: TVec4; PA0: TMat; PB0, PC0: TVec4;
  A40: Pointer absolute P40; A50: Pointer absolute P50; A60: Pointer absolute P60;
  AA0: Pointer absolute PA0; AB0: Pointer absolute PB0; AC0: Pointer absolute PC0;
  procedure sub_007CB48C(L: TList);
  var I: Integer;
  begin
    for I := 1 to L.dep_004C9D90 - 1 do
      if L.dep_004C9D70(I).dep_007CCFF8 then
      begin
        if L.dep_004C9D70(I).dep_007CD060 and (L.dep_004C9D70(I).FA4.FA0.FEC = 3) then
        begin
          PA0 := L.dep_004C9D70(I).FA4.FA0.dep_005530DC(L.dep_004C9D70(I).FA4.FB4);
          P40 := PA0;
          dep_004A50B8(P40);
      if L.dep_004C9D70(I).FA4.dep_005694DC(PA0, P40, PB0, PC0, P50, P60) then
      begin
        if P50.Y > Best then
          Best := O.dep_007CA844 + P50.Y;
        if Length(L.dep_004C9D70(I).dep_007CD094) > 0 then
        begin
          dep_008FCB10^ := L.dep_004C9D70(I);
          dep_008FC4B8^ := O;
          L.dep_007CA360(L.dep_004C9D70(I).dep_007CD094);
        end;
      end;
        end
        else
        begin
      if L.dep_004C9D70(I).dep_007CD1E0(PB0, PC0, P50, P60) then
      begin
        if P50.Y > Best then
          Best := O.dep_007CA844 + P50.Y;
        if Length(L.dep_004C9D70(I).dep_007CD094) > 0 then
        begin
          dep_008FCB10^ := L.dep_004C9D70(I);
          dep_008FC4B8^ := O;
          L.dep_007CA360(L.dep_004C9D70(I).dep_007CD094);
        end;
      end;
        end;
        sub_007CB48C(TList(L.dep_004C9D70(I)));
      end;
  end;
begin
  sub_007CB48C(nil);
end;
end.
