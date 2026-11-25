unit GB005D3FB8;
interface
type
TR16 = record A, B, C, D: Integer; end;
TL6C = class(TObject)
  function dep_004F20B4(const S: AnsiString): TObject;
end;
TW4 = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: Integer;
end;
TW8 = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TR16;
  F60, F64, F68, F6C: Integer;
end;
TWC = class(TObject)
  Pad0: array[0..$1DC-5] of Byte;
  F1DC, F1E0: Integer;
  F1E4: TR16;
  F1F4, F1F8, F1FC, F200: Integer;
  F204, F208, F20C, F210, F214, F218, F21C, F220, F224, F228: Integer;
  F22C: Integer;
  F230: TObject;
  F234, F238, F23C, F240, F244, F248, F24C, F250, F254: Integer;
end;
TTarget = class(TObject)
  F4: TW4;
  F8: TW8;
  FC: TWC;
  Pad0: array[0..$40-$10-1] of Byte;
  F40: Byte;
  Pad1: array[0..$5C-$41-1] of Byte;
  F5C, F60: Integer;
  Pad2: array[0..$6C-$64-1] of Byte;
  F6C: TL6C;
  procedure dep_005D319C(B: Byte);
  procedure dep_005D31B4(B: Byte);
end;
TV005D3FB8 = class(TObject)
  F4: Integer;
  F8: Byte;
  FC, F10, F14: Integer;
  F18, F1C, F20, F24, F28, F2C, F30, F34, F38, F3C: Integer;
  F40, F44: Integer;
  F48: TR16;
  F58, F5C, F60, F64, F68: Integer;
  F6C: TR16;
  F7C, F80, F84, F88: Integer;
  F8C: Byte;
  F90: Integer;
  F94: Byte;
  F98: Integer;
  F9C: AnsiString;
  FA0: TObject;
  FA4: Integer;
  FA8, FAC, FB0, FB4, FB8, FBC, FC0, FC4, FC8: Integer;
  procedure Apply(P: TTarget; B: Boolean);
end;
implementation
function TL6C.dep_004F20B4(const S: AnsiString): TObject; begin Result := nil; end;
procedure TTarget.dep_005D319C(B: Byte); begin end;
procedure TTarget.dep_005D31B4(B: Byte); begin end;
procedure TV005D3FB8.Apply(P: TTarget; B: Boolean);
begin
  if P <> nil then begin
    P.F40 := F8;
    P.FC.F1DC := F40;
    P.FC.F1E0 := F44;
    P.FC.F1E4 := F48;
    P.FC.F1F4 := F58;
    if B then begin
      P.FC.F1F8 := F60;
      P.FC.F1FC := F64;
      P.FC.F200 := F68;
      P.FC.F234 := FA8;
      P.FC.F238 := FAC;
      P.FC.F23C := FB0;
      P.FC.F240 := FB4;
      P.FC.F244 := FB8;
      P.FC.F248 := FBC;
      P.FC.F24C := FC0;
      P.FC.F250 := FC4;
      P.FC.F254 := FC8;
    end;
    P.FC.F204 := F18;
    P.FC.F208 := F1C;
    P.FC.F20C := F20;
    P.FC.F210 := F24;
    P.FC.F214 := F28;
    P.FC.F218 := F2C;
    P.FC.F21C := F30;
    P.FC.F220 := F34;
    P.FC.F224 := F38;
    P.FC.F228 := F3C;
    P.dep_005D319C(F8C);
    P.F4.F50 := FC;
    P.F5C := F10;
    P.F60 := F14;
    P.F8.F50 := F6C;
    P.F8.F60 := F7C;
    P.F8.F64 := F80;
    P.F8.F68 := F84;
    P.F8.F6C := F88;
    P.dep_005D31B4(F94);
    P.FC.F22C := F98;
    if (F9C <> '') and (FA0 = nil) then begin
      FA0 := P.F6C.dep_004F20B4(F9C);
      if FA0 = nil then F9C := '';
    end;
    P.FC.F230 := FA0;
  end;
end;
end.
