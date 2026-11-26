unit GB00709460;
interface
type
TE = class(TObject)
  F4: Integer;
  F8: TObject;
  FC: Byte; FD: Byte; FE: Byte; FF: Byte;
  F10: Byte;
  F11: set of 0..7;
end;
TE2 = class(TObject)
  F4: Integer;
  F8: TObject;
  Pad0: array[0..$2C-$C-1] of Byte;
  F2C: Byte;
  F2D: Boolean;
end;
TF94 = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
  procedure V30(E: TE); virtual; abstract;
  function dep_0051F980: Integer;
  function dep_0051F958(I: Integer): TE;
  function dep_0052012C: Integer;
  function dep_00520104(I: Integer): TE2;
  function dep_005200F0: Integer;
  function dep_005200C8(I: Integer): TE;
  function dep_005200B4: Integer;
  function dep_0052008C(I: Integer): TObject;
  procedure dep_00520418(E: TE2);
  procedure dep_00520424(E: TE);
  procedure dep_00520430(E: TObject);
end;
TI = class(TObject)
  procedure dep_008639FC;
end;
TL = class(TObject)
  function dep_0056A934: Integer;
  function dep_0056A8A0(I: Integer): TI;
end;
TAC = class(TObject)
  procedure dep_00864AC4(P: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$94-5] of Byte;
  F94: TF94;
  Pad1: array[0..$AC-$98-1] of Byte;
  FAC: TAC;
  Pad2: array[0..$D4-$B0-1] of Byte;
  FD4, FD8, FDC, FE0, FE4, FE8: Single;
  function dep_00705E7C: TL;
  procedure dep_0051AA34(E: TE);
  function dep_0070A220(E: TE2): Boolean;
  procedure dep_0070A260(E: TE2);
  procedure sub_00709460(B: Boolean);
end;
procedure dep_00412B18(var Obj);
implementation
function TF94.dep_0051F980: Integer; begin Result := 0; end;
function TF94.dep_0051F958(I: Integer): TE; begin Result := nil; end;
function TF94.dep_0052012C: Integer; begin Result := 0; end;
function TF94.dep_00520104(I: Integer): TE2; begin Result := nil; end;
function TF94.dep_005200F0: Integer; begin Result := 0; end;
function TF94.dep_005200C8(I: Integer): TE; begin Result := nil; end;
function TF94.dep_005200B4: Integer; begin Result := 0; end;
function TF94.dep_0052008C(I: Integer): TObject; begin Result := nil; end;
procedure TF94.dep_00520418(E: TE2); begin end;
procedure TF94.dep_00520424(E: TE); begin end;
procedure TF94.dep_00520430(E: TObject); begin end;
procedure TI.dep_008639FC; begin end;
function TL.dep_0056A934: Integer; begin Result := 0; end;
function TL.dep_0056A8A0(I: Integer): TI; begin Result := nil; end;
procedure TAC.dep_00864AC4(P: Integer); begin end;
function TX.dep_00705E7C: TL; begin Result := nil; end;
procedure TX.dep_0051AA34(E: TE); begin end;
function TX.dep_0070A220(E: TE2): Boolean; begin Result := False; end;
procedure TX.dep_0070A260(E: TE2); begin end;
procedure dep_00412B18(var Obj); begin end;
procedure TX.sub_00709460(B: Boolean);
var I: Integer; E: TE; E2: TE2;
begin
  if dep_00705E7C <> nil then
    for I := 0 to dep_00705E7C.dep_0056A934 - 1 do
      dep_00705E7C.dep_0056A8A0(I).dep_008639FC;
  if FAC <> nil then FAC.dep_00864AC4(0);
  if F94 <> nil then
  begin
    for I := F94.dep_0051F980 - 1 downto 0 do
    begin
      E := F94.dep_0051F958(I);
      if not (1 in E.F11) then
        if B then dep_0051AA34(E)
        else
        begin
          F94.V30(E);
          E.F8 := Self;
        end;
    end;
    for I := F94.dep_0052012C - 1 downto 0 do
    begin
      E2 := F94.dep_00520104(I);
      if E2 <> nil then
        if E2.F2D then
        begin
          if B then TF94(Self).dep_00520418(E2)
          else
          begin
            F94.dep_00520418(E2);
            E2.F8 := Self;
          end;
        end
        else if not B and (E2.F2C = 6) and dep_0070A220(E2) then
          dep_0070A260(E2);
    end;
    for I := F94.dep_005200F0 - 1 downto 0 do
    begin
      E := F94.dep_005200C8(I);
      if not (1 in E.F11) then
        if B then TF94(Self).dep_00520424(E)
        else
        begin
          F94.dep_00520424(E);
          E.F8 := Self;
        end;
    end;
    for I := F94.dep_005200B4 - 1 downto 0 do
      TF94(Self).dep_00520430(F94.dep_0052008C(I));
  end;
  dep_00412B18(F94);
  FD4 := 0;
  FD8 := 0;
  FDC := 0;
  FE0 := 0;
  FE4 := 0;
  FE8 := 0;
end;
end.
