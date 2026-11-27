unit GB0083AA54;
interface
uses GC0083AA54;
type
TBS = set of 0..7;
TItem = class Pad0: array[0..$10-5] of Byte; F10: string; end;
TNode = class
  function dep_008959F8(const S: string): TNode;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TItem;
  procedure dep_00895E58(var V: Integer; const S: string);
  procedure dep_00895F10(var V: Single; const S: string);
  procedure dep_00895DFC(var V: Boolean; const S: string);
  function dep_00895F6C(var V: string; const S: string): Boolean;
  procedure dep_008960F4(O: TObject; const S: string; C: Integer);
end;
TGrid = class Pad0: array[0..$8-5] of Byte; F8: Integer; FC: Integer;
  procedure dep_0084A188;
  procedure dep_0084A1C8(A, B: Integer);
  procedure dep_0084A220(A: Integer);
  procedure dep_0084A25C(A: Integer);
  procedure dep_0084A150(A, B: Integer; C: Boolean);
end;
TV = class
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  procedure V17; virtual; abstract;
end;
TL = class Pad0: array[0..$C-5] of Byte; FC: Integer; F10: Integer; F14: Integer; F18: Single; F1C: Integer; F20: TGrid;
  F24, F25, F26, F27, F28: TBS; F29, F2A, F2B: Byte; F2C: TV; F30: Byte; Pad1: array[0..2] of Byte; F34: TV;
  function dep_0083959C(P: TNode): Boolean;
  procedure dep_0083B118(B: Boolean);
  function sub_0083AA54(P1: TNode): Boolean;
end;
function dep_00895398(const A: array of string; C: TItem; var D: Integer): Boolean;
function dep_00895358(const A: array of string; const S: string; D: Integer): Byte;
implementation
function TNode.dep_008959F8(const S: string): TNode; begin Result := nil; end;
function TNode.dep_008959B0: Integer; begin Result := 0; end;
function TNode.dep_00895D5C(I: Integer): TItem; begin Result := nil; end;
procedure TNode.dep_00895E58(var V: Integer; const S: string); begin end;
procedure TNode.dep_00895F10(var V: Single; const S: string); begin end;
procedure TNode.dep_00895DFC(var V: Boolean; const S: string); begin end;
function TNode.dep_00895F6C(var V: string; const S: string): Boolean; begin Result := False; end;
procedure TNode.dep_008960F4(O: TObject; const S: string; C: Integer); begin end;
procedure TGrid.dep_0084A188; begin end;
procedure TGrid.dep_0084A1C8(A, B: Integer); begin end;
procedure TGrid.dep_0084A220(A: Integer); begin end;
procedure TGrid.dep_0084A25C(A: Integer); begin end;
procedure TGrid.dep_0084A150(A, B: Integer; C: Boolean); begin end;
function TL.dep_0083959C(P: TNode): Boolean; begin Result := False; end;
procedure TL.dep_0083B118(B: Boolean); begin end;
function dep_00895398(const A: array of string; C: TItem; var D: Integer): Boolean; begin Result := False; end;
function dep_00895358(const A: array of string; const S: string; D: Integer): Byte; begin Result := 0; end;
function TL.sub_0083AA54(P1: TNode): Boolean;
var J: Integer; B10: Integer; B11: Boolean; S: string; N: TNode; I: Integer;
begin
  Result := False;
  if dep_0083959C(P1) then begin
    F2C.V17; F34.V17;
    F24 := []; F25 := []; F26 := []; F27 := []; F28 := [];
    F20.dep_0084A188; F20.dep_0084A1C8(0, 0);
    P1.dep_00895E58(FC, 'Priority'); P1.dep_00895E58(F10, 'NullPriority'); P1.dep_00895E58(F14, 'Rotate'); P1.dep_00895F10(F18, 'ScaleFactor');
    N := P1.dep_008959F8('Mask');
    if (N <> nil) and (N.dep_008959B0 > 0) then begin
      F20.dep_0084A220(Length(N.dep_00895D5C(0).F10));
      F20.dep_0084A25C(N.dep_008959B0);
      for I := 0 to F20.FC - 1 do begin
        S := N.dep_00895D5C(I).F10;
        for J := 0 to F20.F8 - 1 do
          if PChar(Pointer(S))[J] = '1' then F20.dep_0084A150(I, J, True) else F20.dep_0084A150(I, J, False);
      end;
    end;
    P1.dep_00895DFC(B11, 'Reflect'); dep_0083B118(B11);
    S := '';
    N := P1.dep_008959F8('TransformMaskOptions');
    if N <> nil then
      for I := 0 to N.dep_008959B0 - 1 do
        if dep_00895398(dep_008FA7F0, N.dep_00895D5C(I), B10) then F24 := F24 + [Byte(B10)];
    S := '';
    N := P1.dep_008959F8('TransformChildrenMaskOptions');
    if N <> nil then
      for I := 0 to N.dep_008959B0 - 1 do
        if dep_00895398(dep_008FA7F0, N.dep_00895D5C(I), B10) then F25 := F25 + [Byte(B10)];
    S := '';
    N := P1.dep_008959F8('LayerOptions');
    if N <> nil then
      for I := 0 to N.dep_008959B0 - 1 do
        if dep_00895398(dep_008FA7FC, N.dep_00895D5C(I), B10) then F26 := F26 + [Byte(B10)];
    S := '';
    N := P1.dep_008959F8('Options');
    if N <> nil then
      for I := 0 to N.dep_008959B0 - 1 do
        if dep_00895398(dep_008FA808, N.dep_00895D5C(I), B10) then F27 := F27 + [Byte(B10)];
    S := '';
    N := P1.dep_008959F8('ChildrenOptions');
    if N <> nil then
      for I := 0 to N.dep_008959B0 - 1 do
        if dep_00895398(dep_008FA808, N.dep_00895D5C(I), B10) then F28 := F28 + [Byte(B10)];
    if P1.dep_00895F6C(S, 'TestTypeOption') then F29 := dep_00895358(dep_008FA810, S, F29);
    if P1.dep_00895F6C(S, 'TestPriorityOption') then F2A := dep_00895358(dep_008FA820, S, F2A);
    if P1.dep_00895F6C(S, 'TestClassificationUnitOption') then F2B := dep_00895358(dep_008FA840, S, F2B);
    P1.dep_008960F4(F2C, 'TestClassificationUnitList', 0);
    if P1.dep_00895F6C(S, 'TestBaseNameUnitOption') then F30 := dep_00895358(dep_008FA840, S, F30);
    P1.dep_008960F4(F34, 'TestBaseNameUnitList', 0);
    Result := True;
  end;
end;

end.
