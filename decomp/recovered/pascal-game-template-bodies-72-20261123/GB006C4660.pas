unit GB006C4660;
interface
type
TItem = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  function V7: AnsiString; virtual;
end;
TE = class(TObject)
  F4: AnsiString;
  function dep_005200B4: Integer;
  function dep_0052008C(I: Integer): TItem;
  function dep_005200F0: Integer;
  function dep_005200C8(I: Integer): TItem;
  function dep_0051944C: Integer;
  function dep_00519424(I: Integer): TItem;
  function dep_0052012C: Integer;
  function dep_00520104(I: Integer): TItem;
end;
TD0051FCFC = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  constructor dep_0051FCFC(AOwner: TObject; B: Boolean);
  procedure dep_0089DD90(O: TObject);
  function dep_0089DF30(I: Integer): TE;
end;
TD0051FCFCC = class of TD0051FCFC;
var dep_0051EB0C: TD0051FCFCC;
function dep_00705944: TObject;
function dep_008CE9BC(const S: AnsiString): AnsiString;
procedure sub_006C4660(A, B, C, D: Boolean); stdcall;
implementation
procedure TItem.V0; begin end;
procedure TItem.V1; begin end;
procedure TItem.V2; begin end;
procedure TItem.V3; begin end;
procedure TItem.V4; begin end;
procedure TItem.V5; begin end;
procedure TItem.V6; begin end;
function TItem.V7: AnsiString; begin Result := ''; end;
function TE.dep_005200B4: Integer; begin Result := 0; end;
function TE.dep_0052008C(I: Integer): TItem; begin Result := nil; end;
function TE.dep_005200F0: Integer; begin Result := 0; end;
function TE.dep_005200C8(I: Integer): TItem; begin Result := nil; end;
function TE.dep_0051944C: Integer; begin Result := 0; end;
function TE.dep_00519424(I: Integer): TItem; begin Result := nil; end;
function TE.dep_0052012C: Integer; begin Result := 0; end;
function TE.dep_00520104(I: Integer): TItem; begin Result := nil; end;
constructor TD0051FCFC.dep_0051FCFC(AOwner: TObject; B: Boolean); begin end;
procedure TD0051FCFC.dep_0089DD90(O: TObject); begin end;
function TD0051FCFC.dep_0089DF30(I: Integer): TE; begin Result := nil; end;
function dep_00705944: TObject; begin Result := nil; end;
function dep_008CE9BC(const S: AnsiString): AnsiString; begin Result := ''; end;
procedure sub_006C4660(A, B, C, D: Boolean); stdcall;
var I: Integer; L: TD0051FCFC; E: TE; J: Integer;
begin
  L := dep_0051EB0C.dep_0051FCFC(nil, True);
  L.dep_0089DD90(dep_00705944);
  for I := 0 to L.FC - 1 do
  begin
    E := L.dep_0089DF30(I);
    dep_008CE9BC('---- ' + E.F4 + ' ----');
    if A then
    begin
      dep_008CE9BC('---- Function ----');
      for J := 0 to E.dep_005200B4 - 1 do
        dep_008CE9BC(E.dep_0052008C(J).V7);
    end;
    if B then
    begin
      dep_008CE9BC('---- Constants ----');
      for J := 0 to E.dep_005200F0 - 1 do
        dep_008CE9BC(E.dep_005200C8(J).V7);
    end;
    if C then
    begin
      dep_008CE9BC('---- Variables ----');
      for J := 0 to E.dep_0051944C - 1 do
        dep_008CE9BC(E.dep_00519424(J).V7);
    end;
    if D then
    begin
      dep_008CE9BC('---- Types ----');
      for J := 0 to E.dep_0052012C - 1 do
        dep_008CE9BC(E.dep_00520104(J).V7);
    end;
  end;
  L.Free;
end;
end.
