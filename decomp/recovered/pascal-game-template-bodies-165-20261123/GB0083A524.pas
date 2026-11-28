unit GB0083A524;
interface
uses GC0083A524, SysUtils;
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
  function dep_00895430(const S: string): TNode;
end;
TGrid = class Pad0: array[0..$8-5] of Byte; F8: Integer; FC: Integer;
  procedure dep_0084A188;
  procedure dep_0084A1C8(A, B: Integer);
  procedure dep_0084A220(A: Integer);
  procedure dep_0084A25C(A: Integer);
  procedure dep_0084A150(A, B: Integer; C: Boolean);
  function dep_0084A130(A, B: Integer): Boolean;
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
TL = class Pad0: array[0..$C-5] of Byte; FC: Integer; F10: Integer; F14: Integer; F18: Single; F1C: Boolean; Pad2: array[0..2] of Byte; F20: TGrid;
  F24, F25, F26, F27, F28: TBS; F29, F2A, F2B: Byte; F2C: TV; F30: Byte; Pad1: array[0..2] of Byte; F34: TV;
  function dep_008394E8(P: TNode): Boolean;
  function sub_0083A524(P1: TNode): Boolean;
end;
implementation
function TNode.dep_008959F8(const S: string): TNode; begin Result := nil; end;
function TNode.dep_008959B0: Integer; begin Result := 0; end;
function TNode.dep_00895D5C(I: Integer): TItem; begin Result := nil; end;
procedure TNode.dep_00895E58(var V: Integer; const S: string); begin end;
procedure TNode.dep_00895F10(var V: Single; const S: string); begin end;
procedure TNode.dep_00895DFC(var V: Boolean; const S: string); begin end;
function TNode.dep_00895F6C(var V: string; const S: string): Boolean; begin Result := False; end;
procedure TNode.dep_008960F4(O: TObject; const S: string; C: Integer); begin end;
function TNode.dep_00895430(const S: string): TNode; begin Result := nil; end;
procedure TGrid.dep_0084A188; begin end;
procedure TGrid.dep_0084A1C8(A, B: Integer); begin end;
procedure TGrid.dep_0084A220(A: Integer); begin end;
procedure TGrid.dep_0084A25C(A: Integer); begin end;
procedure TGrid.dep_0084A150(A, B: Integer; C: Boolean); begin end;
function TGrid.dep_0084A130(A, B: Integer): Boolean; begin Result := False; end;
function TL.dep_008394E8(P: TNode): Boolean; begin Result := False; end;
function TL.sub_0083A524(P1: TNode): Boolean;
var
  I: Integer;
  S: string;
  B: Boolean;
  N: TNode;
  E1, E2, E3: Byte;
  J: Integer;
begin
  Result := False;
  if dep_008394E8(P1) then
  begin
    P1.dep_00895E58(FC, 'Priority');
    P1.dep_00895E58(F14, 'Rotate');
    P1.dep_00895F10(F18, 'ScaleFactor');
    P1.dep_00895DFC(F1C, 'Reflect');
    SetLength(S, F20.F8);
    N := P1.dep_00895430('Mask');
    for I := 0 to F20.FC - 1 do
    begin
      S := '';
      for J := 0 to F20.F8 - 1 do
        if F20.dep_0084A130(I, J) then S := S + '1' else S := S + '0';
      N.dep_00895F6C(S, IntToStr(I));
    end;
    S := '';
    N := P1.dep_00895430('TransformMaskOptions');
    for E1 := 0 to 2 do
    begin
      B := E1 in F24;
      N.dep_00895DFC(B, dep_008FA7F0[E1]);
    end;
    S := '';
    N := P1.dep_00895430('TransformChildrenMaskOptions');
    for E1 := 0 to 2 do
    begin
      B := E1 in F25;
      N.dep_00895DFC(B, dep_008FA7F0[E1]);
    end;
    N := P1.dep_00895430('LayerOptions');
    for E2 := 0 to 2 do
    begin
      B := E2 in F26;
      N.dep_00895DFC(B, dep_008FA7FC[E2]);
    end;
    N := P1.dep_00895430('Options');
    for E3 := 0 to 1 do
    begin
      B := E3 in F27;
      N.dep_00895DFC(B, dep_008FA808[E3]);
    end;
    N := P1.dep_00895430('ChildrenOptions');
    for E3 := 0 to 1 do
    begin
      B := E3 in F28;
      N.dep_00895DFC(B, dep_008FA808[E3]);
    end;
    S := dep_008FA810[F29];
    P1.dep_00895F6C(S, 'TestTypeOption');
    S := dep_008FA820[F2A];
    P1.dep_00895F6C(S, 'TestPriorityOption');
    S := dep_008FA840[F2B];
    P1.dep_00895F6C(S, 'TestClassificationUnitOption');
    P1.dep_008960F4(F2C, 'TestClassificationUnitList', 0);
    S := dep_008FA840[F30];
    P1.dep_00895F6C(S, 'TestBaseNameUnitOption');
    P1.dep_008960F4(F34, 'TestBaseNameUnitList', 0);
    Result := True;
  end;
end;

end.
