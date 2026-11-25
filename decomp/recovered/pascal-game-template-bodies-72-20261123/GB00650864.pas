unit GB00650864;
interface
type
TW6 = class(TObject)
  function dep_00863E74(I: Integer): AnsiString;
  function dep_00863C3C(const S: AnsiString): Integer;
end;
TW5 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TW6;
end;
TW4 = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TW5;
end;
TW7 = class(TObject)
  function dep_0078EB78(B: TW7): Boolean;
end;
TR = record P: Pointer; end;
TW3 = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: TR;
  Pad1: array[0..$C8-$AC-1] of Byte;
  FC8: TW4;
  Pad2: array[0..$170-$CC-1] of Byte;
  F170: Integer;
  function dep_007C7EAC: Boolean;
  procedure dep_007CA4F8(I: Integer);
end;
TW2 = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: TR;
  function dep_007CE3C0: Integer;
  function dep_007CE3CC(I: Integer): TW3;
end;
TW1 = class(TObject)
  function dep_00706090(P: TObject): TW2;
end;
function dep_00705944: TW1;
function dep_0078EB78(A, B: TR): Boolean;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
procedure sub_00650864(P: TObject; Kind: Integer; const S: AnsiString); stdcall;
implementation
function TW6.dep_00863E74(I: Integer): AnsiString; begin Result := ''; end;
function TW6.dep_00863C3C(const S: AnsiString): Integer; begin Result := 0; end;
function TW7.dep_0078EB78(B: TW7): Boolean; begin Result := False; end;
function TW3.dep_007C7EAC: Boolean; begin Result := False; end;
procedure TW3.dep_007CA4F8(I: Integer); begin end;
function TW2.dep_007CE3C0: Integer; begin Result := 0; end;
function TW2.dep_007CE3CC(I: Integer): TW3; begin Result := nil; end;
function TW1.dep_00706090(P: TObject): TW2; begin Result := nil; end;
function dep_0078EB78(A, B: TR): Boolean; begin Result := False; end;
function dep_00705944: TW1; begin Result := nil; end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
procedure sub_00650864(P: TObject; Kind: Integer; const S: AnsiString); stdcall;
var Idx: Integer; B, A: TR; O: TW2; I: Integer; It: TW3;
begin
  Idx := -1;
  O := dep_00705944.dep_00706090(P);
  if O <> nil then
  begin
    A := O.FA8;
    for I := O.dep_007CE3C0 - 1 downto 0 do
    begin
      It := O.dep_007CE3CC(I);
      B := It.FA8;
      if It.dep_007C7EAC and (It.F170 = Kind) and ((A.P = B.P) or dep_0078EB78(A, B)) then
      begin
        if dep_0040BE30(It.FC8.F28.F10.dep_00863E74(Idx), S) then
          It.dep_007CA4F8(Idx)
        else
        begin
          Idx := It.FC8.F28.F10.dep_00863C3C(S);
          It.dep_007CA4F8(Idx);
        end;
      end;
    end;
  end;
end;
end.
