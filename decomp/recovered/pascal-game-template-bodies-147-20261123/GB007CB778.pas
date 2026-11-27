unit GB007CB778;
{$G+}
interface
uses GC007CB778;
type
PVec4 = ^TVec4;
TVec4 = record X, Y, Z, W: Single; end;
TMat = record M: array[0..15] of Single; end;
TA0 = class(TObject)
  Pad0: array[0..$EC-5] of Byte;
  FEC: Byte;
  procedure dep_005530DC(P: Pointer; var R: TMat);
end;
TA4 = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TA0;
  Pad1: array[0..$B4-$A4-1] of Byte;
  FB4: Pointer;
  function dep_005694DC(const A, B: TMat; const C, D: TVec4; var E, F: TVec4): Boolean;
end;
TIt = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TA4;
  function dep_007CCFF8: Boolean;
  function dep_007CD060: Boolean;
  function dep_007CD094: string;
  function dep_007CD1E0(const A, B: TVec4; var C, D: TVec4): Boolean;
  procedure dep_007CA360(const S: string);
end;
TE = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TIt;
end;
T98 = class(TObject)
  function dep_0081FBC4: Integer;
  function dep_0081FBCC(I: Integer): TE;
end;
TX = class(TObject)
  Pad0: array[0..$98-5] of Byte;
  F98: T98;
  function dep_004CA480: PVec4;
  function dep_007CA844: Single;
  procedure sub_007CB778(P: PSingle);
end;
procedure dep_004A229C(var D: TVec4; const S: TVec4);
procedure dep_004A25C4(const A, B: TVec4; var C: TVec4);
procedure dep_004A3418(var V: TVec4);
procedure dep_004A50B8(var M: TMat);
implementation
procedure dep_004A229C(var D: TVec4; const S: TVec4); begin end;
procedure dep_004A25C4(const A, B: TVec4; var C: TVec4); begin end;
procedure dep_004A3418(var V: TVec4); begin end;
procedure dep_004A50B8(var M: TMat); begin end;
procedure TA0.dep_005530DC(P: Pointer; var R: TMat); begin end;
function TA4.dep_005694DC(const A, B: TMat; const C, D: TVec4; var E, F: TVec4): Boolean; begin Result := False; end;
function TIt.dep_007CCFF8: Boolean; begin Result := False; end;
function TIt.dep_007CD060: Boolean; begin Result := False; end;
function TIt.dep_007CD094: string; begin Result := ''; end;
function TIt.dep_007CD1E0(const A, B: TVec4; var C, D: TVec4): Boolean; begin Result := False; end;
procedure TIt.dep_007CA360(const S: string); begin end;
function T98.dep_0081FBC4: Integer; begin Result := 0; end;
function T98.dep_0081FBCC(I: Integer): TE; begin Result := nil; end;
function TX.dep_004CA480: PVec4; begin Result := nil; end;
function TX.dep_007CA844: Single; begin Result := 0; end;
procedure TX.sub_007CB778(P: PSingle);
var M: TMat; V3, V4: TVec4; R: TMat; V1, V2: TVec4; I: Integer; It: TIt; D: Integer;
  MA: Pointer absolute M; V3A: Pointer absolute V3; V4A: Pointer absolute V4; RA: Pointer absolute R; V1A: Pointer absolute V1; V2A: Pointer absolute V2;
  procedure dep_007CB48C(O: TIt);
  begin
    if (P = nil) or (Self = nil) then ;
  end;
begin
  dep_004A229C(V1, Self.dep_004CA480^);
  V1.Y := V1.Y + 0.2;
  dep_004A25C4(Self.dep_004CA480^, V1, V2);
  dep_004A3418(V2);
  for I := 0 to Self.F98.dep_0081FBC4 - 1 do
    if Self.F98.dep_0081FBCC(I).FC.dep_007CCFF8 then begin
      It := Self.F98.dep_0081FBCC(I).FC;
      D := I;
      D := I;
      if It.dep_007CD060 and (It.FA4.FA0.FEC = 3) then begin
        It.FA4.FA0.dep_005530DC(TA4(Integer(It.FA4) * 1).FB4, R);
        M := R;
        dep_004A50B8(M);
        if It.FA4.dep_005694DC(R, M, V1, V2, V3, V4) and (V3.Y > P^) then begin
          P^ := Self.dep_007CA844 + V3.Y;
          if Length(It.dep_007CD094) > 0 then begin
            TIt(dep_00904464) := It;
            TX(dep_00904468) := Self;
            It.dep_007CA360(It.dep_007CD094);
          end;
        end;
      end else
        if It.dep_007CD1E0(V1, V2, V3, V4) and (V3.Y > P^) then begin
          P^ := Self.dep_007CA844 + V3.Y;
          if Length(It.dep_007CD094) > 0 then begin
            TIt(dep_00904464) := It;
            TX(dep_00904468) := Self;
            It.dep_007CA360(It.dep_007CD094);
          end;
        end;
      dep_007CB48C(Self.F98.dep_0081FBCC(I).FC);
    end;
end;
end.
