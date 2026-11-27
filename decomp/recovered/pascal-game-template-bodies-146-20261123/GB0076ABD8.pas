//va=76ABD8
//size=366
//sym=TX.sub_0076ABD8
//keep=@TX.sub_0076ABD8
unit GB0076ABD8;
interface
type
TR = class(TObject)
  function dep_008967B4(const N: AnsiString; D: Boolean): Boolean;
  function dep_008959F8(const N: AnsiString): TR;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TR;
  function dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString;
end;
TB = class(TObject)
  F4: TObject;
  constructor Create(AOwner: TObject); virtual;
  procedure V1(E: TR); virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(S: Single); virtual;
end;
TBC = class of TB;
TL = class(TObject)
  procedure dep_0089DD90(O: TB);
end;
TX = class(TObject)
  Pad0: array[0..$280-5] of Byte;
  F280: TL;
  Pad1: array[0..$28C-$284-1] of Byte;
  F28C, F28D: Boolean;
  procedure dep_00769FD0;
  procedure dep_005A9488(R: TR; B: Boolean);
  function dep_00869D10(const S: AnsiString): TObject;
  procedure dep_0076AAC4(P: TX);
  procedure sub_0076ABD8(R: TR; B: Boolean);
end;
function dep_00769BC8(const S: AnsiString): TBC;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TR.dep_008967B4(const N: AnsiString; D: Boolean): Boolean; begin Result := False; end;
function TR.dep_008959F8(const N: AnsiString): TR; begin Result := nil; end;
function TR.dep_008959B0: Integer; begin Result := 0; end;
function TR.dep_00895D5C(I: Integer): TR; begin Result := nil; end;
function TR.dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString; begin end;
constructor TB.Create(AOwner: TObject); begin end;
procedure TB.V1(E: TR); begin end;
procedure TB.V2; begin end;
procedure TB.V3; begin end;
procedure TB.V4(S: Single); begin end;
procedure TL.dep_0089DD90(O: TB); begin end;
procedure TX.dep_00769FD0; begin end;
procedure TX.dep_005A9488(R: TR; B: Boolean); begin end;
function TX.dep_00869D10(const S: AnsiString): TObject; begin Result := nil; end;
procedure TX.dep_0076AAC4(P: TX); begin end;
function dep_00769BC8(const S: AnsiString): TBC; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_0076ABD8(R: TR; B: Boolean);
var BA: Byte absolute B; I: Integer; E: TR; P: TObject; S: AnsiString; C: TBC; O: TB;
begin
  while False and (@E = nil) do ;
  if B then dep_00769FD0;
  dep_005A9488(R, B);
  F28D := True;
  if R <> nil then begin
    F28C := R.dep_008967B4('FullScreen', F28C);
    R := R.dep_008959F8('progress');
    if R <> nil then
      for I := 0 to R.dep_008959B0 - 1 do begin
        E := R.dep_00895D5C(I);
        S := E.dep_00896BAC('name', '');
        if dep_0040BE30('self', S) then P := Self
        else P := dep_00869D10(S);
        if P <> nil then begin
          C := dep_00769BC8(E.dep_00896BAC('class', ''));
          if C <> nil then begin
            O := C.Create(Self);
            O := O; O := O; O := O; O := O; O := O; O := O; O := O; O := O;
            O.F4 := P;
            F280.dep_0089DD90(O);
            O.V1(E);
            O.V4(0);
          end;
        end;
      end;
    dep_0076AAC4(Self);
  end;
end;
end.
