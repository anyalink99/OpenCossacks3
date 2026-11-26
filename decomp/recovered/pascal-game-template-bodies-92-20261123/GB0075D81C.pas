// symbol=GB0075D81C.TObj.sub_0075D81C keep=@TObj.sub_0075D81C keep_classes=TC00894E68 size=872
unit GB0075D81C;
interface
type
  TX = class;
  TLst = class;
  TR = class;
  TF20 = class(TObject)
    function dep_004C3618: Boolean;
    function dep_004C32FC(A, B: Integer): TObject;
  end;
  TC00894E68 = class(TObject)
    constructor dep_008986C0;
    procedure dep_0089917C(N: TObject);
    function dep_0089909C: Integer;
    function dep_008990A4(I: Integer): TX;
  end;
  TX = class(TObject)
    function dep_00896BAC(const S: string; N: Integer): string;
    function dep_008959F8(const S: string): TLst;
  end;
  TLst = class(TObject)
    function dep_008959B0: Integer;
    function dep_00895D5C(I: Integer): TObject;
  end;
  TR = class(TObject)
    procedure dep_0075463C(P: TObject);
    procedure dep_007547CC(P: TObject);
    procedure dep_00754BB0(P: TObject);
  end;
  TE = class(TObject)
    Pad0: array[0..$14-4-1] of Byte;
    F14: string;
    Pad1: array[0..$89-$18-1] of Byte;
    F89: Boolean;
    F8A: Boolean;
    F8B: Boolean;
    F8C: Boolean;
    procedure dep_0075CA34;
    function dep_00754E1C: TR;
    function dep_00754E40: TR;
    function dep_00754E64: TR;
  end;
  TEArr = array[0..65535] of TE;
  PEArr = ^TEArr;
  TF4 = class(TObject)
    F4: Integer;
    F8: PEArr;
    FC: Integer;
  end;
  TObj = class(TObject)
    F4: TF4;
    Pad0: array[0..$20-8-1] of Byte;
    F20: TF20;
    function dep_0075D298(L: TC00894E68; const S: string): TX;
    procedure sub_0075D81C(A, B: Boolean);
  end;
function dep_0040BE30(const A, B: string): Boolean;
implementation
function dep_0040BE30(const A, B: string): Boolean; begin Result := False; end;
function TF20.dep_004C3618: Boolean; begin Result := False; end;
function TF20.dep_004C32FC(A, B: Integer): TObject; begin Result := nil; end;
constructor TC00894E68.dep_008986C0; begin end;
procedure TC00894E68.dep_0089917C(N: TObject); begin end;
function TC00894E68.dep_0089909C: Integer; begin Result := 0; end;
function TC00894E68.dep_008990A4(I: Integer): TX; begin Result := nil; end;
function TX.dep_00896BAC(const S: string; N: Integer): string; begin Result := S; end;
function TX.dep_008959F8(const S: string): TLst; begin Result := nil; end;
function TLst.dep_008959B0: Integer; begin Result := 0; end;
function TLst.dep_00895D5C(I: Integer): TObject; begin Result := nil; end;
procedure TR.dep_0075463C(P: TObject); begin end;
procedure TR.dep_007547CC(P: TObject); begin end;
procedure TR.dep_00754BB0(P: TObject); begin end;
procedure TE.dep_0075CA34; begin end;
function TE.dep_00754E1C: TR; begin Result := nil; end;
function TE.dep_00754E40: TR; begin Result := nil; end;
function TE.dep_00754E64: TR; begin Result := nil; end;
function TObj.dep_0075D298(L: TC00894E68; const S: string): TX; begin Result := nil; end;
procedure TObj.sub_0075D81C(A, B: Boolean);
var N: TObject; L: TC00894E68; J: Integer; X: TX; L1, L2, L3: TLst; I: Integer; E: TE;
  procedure dep_0075D7C0;
  begin
    if B then
      if F20.dep_004C3618 then
      begin
        N := F20.dep_004C32FC(0, 0);
        L := TC00894E68.dep_008986C0;
        L.dep_0089917C(N);
      end;
  end;
begin
  N := nil;
  L := nil;
  for I := 0 to F4.FC - 1 do
  begin
    E := F4.F8^[I];
    if A and not E.F89 then E.dep_0075CA34;
    if B and not E.F8A then
    begin
      if L = nil then dep_0075D7C0;
      if L <> nil then
      begin
        if I < L.dep_0089909C then
        begin
          X := L.dep_008990A4(I);
          if not dep_0040BE30(E.F14, X.dep_00896BAC('Name', 0)) then
            X := dep_0075D298(L, E.F14);
        end
        else
          X := dep_0075D298(L, E.F14);
        if X <> nil then
        begin
          L1 := X.dep_008959F8('Objects');
          if L1 <> nil then
            for J := 0 to L1.dep_008959B0 - 1 do
              E.dep_00754E1C.dep_0075463C(L1.dep_00895D5C(J));
        end;
      end;
      E.F8A := True;
    end;
    if B and not E.F8B then
    begin
      if L = nil then dep_0075D7C0;
      if L <> nil then
      begin
        if I < L.dep_0089909C then
        begin
          X := L.dep_008990A4(I);
          if not dep_0040BE30(E.F14, X.dep_00896BAC('Name', 0)) then
            X := dep_0075D298(L, E.F14);
        end
        else
          X := dep_0075D298(L, E.F14);
        if X <> nil then
        begin
          L2 := X.dep_008959F8('Decals');
          if L2 <> nil then
            for J := 0 to L2.dep_008959B0 - 1 do
              E.dep_00754E40.dep_007547CC(L2.dep_00895D5C(J));
        end;
      end;
      E.F8B := True;
    end;
    if B and not E.F8C then
    begin
      if L = nil then dep_0075D7C0;
      if L <> nil then
      begin
        if I < L.dep_0089909C then
        begin
          X := L.dep_008990A4(I);
          if not dep_0040BE30(E.F14, X.dep_00896BAC('Name', 0)) then
            X := dep_0075D298(L, E.F14);
        end
        else
          X := dep_0075D298(L, E.F14);
        if X <> nil then
        begin
          L3 := X.dep_008959F8('Waters');
          if L3 <> nil then
            for J := 0 to L3.dep_008959B0 - 1 do
              E.dep_00754E64.dep_00754BB0(L3.dep_00895D5C(J));
        end;
      end;
      E.F8C := True;
    end;
  end;
  L.Free;
  N.Free;
end;
end.
