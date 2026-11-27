unit GB0078FFFCm6;
interface
type
TSeekOrigin = (soBeginning, soCurrent, soEnd);
TStr = class(TObject)
  function GetSize: Int64; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function Read(var Buffer; Count: Longint): Longint; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  function Seek(const Offset: Int64; Origin: TSeekOrigin): Int64; virtual;
  function dep_00427C64: Int64;
end;
TQ = class(TObject)
  procedure dep_004CFEF4;
  procedure dep_004CFEF8;
end;
T6C = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Boolean;
end;
T34 = class(TObject)
  Pad0: array[0..$6C-5] of Byte;
  F6C: T6C;
  function dep_00710070: TQ;
end;
TG = class(TObject)
  Pad0: array[0..$194-5] of Byte;
  F194: Integer;
  procedure dep_00828254;
end;
TP = class(TObject)
  procedure dep_0078EF74(S: TStr);
  procedure dep_0078E444(B: Boolean);
  procedure dep_0078EB44(O: TP);
  procedure dep_0078EBA4(O: TP);
end;
TRS = record A, B: Integer; end;
PRS = ^TRS;
T44 = class(TObject)
  procedure dep_007A4D04(S: TStr; B: Boolean);
end;
TX = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: T34;
  F38: Byte;
  F39: Byte;
  Pad1: array[0..1] of Byte;
  F3C: Integer;
  F40: Byte;
  Pad2: array[0..2] of Byte;
  F44: T44;
  procedure dep_0078FFB0;
  function dep_0078F898: TG;
  function dep_0078FE38: TP;
  function dep_0078F8E4(I: Integer): TP;
  procedure dep_00790D10;
  procedure sub_0078FFFC(S: TStr);
end;
function dep_00846C40(S: TStr; const Tag: AnsiString): Boolean;
implementation
function TStr.GetSize: Int64; begin Result := 0; end;
procedure TStr.V1; begin end;
procedure TStr.V2; begin end;
function TStr.Read(var Buffer; Count: Longint): Longint; begin Result := 0; end;
procedure TStr.V4; begin end;
procedure TStr.V5; begin end;
function TStr.Seek(const Offset: Int64; Origin: TSeekOrigin): Int64; begin Result := 0; end;
function TStr.dep_00427C64: Int64; begin Result := 0; end;
procedure TQ.dep_004CFEF4; begin end;
procedure TQ.dep_004CFEF8; begin end;
function T34.dep_00710070: TQ; begin Result := nil; end;
procedure TG.dep_00828254; begin end;
procedure TP.dep_0078EF74(S: TStr); begin end;
procedure TP.dep_0078E444(B: Boolean); begin end;
procedure TP.dep_0078EB44(O: TP); begin end;
procedure TP.dep_0078EBA4(O: TP); begin end;
procedure T44.dep_007A4D04(S: TStr; B: Boolean); begin end;
procedure TX.dep_0078FFB0; begin end;
function TX.dep_0078F898: TG; begin Result := nil; end;
function TX.dep_0078FE38: TP; begin Result := nil; end;
function TX.dep_0078F8E4(I: Integer): TP; begin Result := nil; end;
procedure TX.dep_00790D10; begin end;
function dep_00846C40(S: TStr; const Tag: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_0078FFFC(S: TStr);
label Done;
var I, N, M, J: Integer; K: Integer;
begin
  try
    if S <> nil then begin
      dep_0078FFB0;
      if (F34 <> nil) and (F34.dep_00710070 <> nil) then F34.dep_00710070.dep_004CFEF4;
      if dep_00846C40(S, 'PlayersBegin') then begin
        S.Read(N, 4);
        S.Read(F38, 1);
        S.Read(F39, 1);
        S.Read(F3C, 4);
        S.Read(F40, 1);
        S.Read(I, 4);
        dep_0078F898.F194 := I;
        S.Seek(4, soCurrent);
        S.Read(N, 4);
        for I := 0 to N - 1 do begin
          K := Integer(dep_0078FE38);
          TP(K).dep_0078EF74(S);
          if F34.F6C.F1C then TP(K).dep_0078E444(False);
        end;
        if S.dep_00427C64 < S.GetSize then begin
          S.Read(N, 4);
          for I := 0 to N - 1 do begin
            S.Read(M, 4);
            for K := 0 to M - 1 do begin
              S.Read(J, 4);
              if (dep_0078F8E4(I) <> nil) and (dep_0078F8E4(J) <> nil) then
                dep_0078F8E4(I).dep_0078EB44(dep_0078F8E4(J));
            end;
          end;
          S.Read(N, 4);
          for I := 0 to N - 1 do begin
            S.Read(M, 4);
            for K := 0 to M - 1 do begin
              S.Read(J, 4);
              if (dep_0078F8E4(I) <> nil) and (dep_0078F8E4(J) <> nil) then
                dep_0078F8E4(I).dep_0078EBA4(dep_0078F8E4(J));
            end;
          end;
        end;
        F44.dep_007A4D04(TStr(Integer(S) * 1), Boolean(F3C * 0));
        dep_00790D10;
      end else begin
        if (F34 <> nil) and (F34.dep_00710070 <> nil) then F34.dep_00710070.dep_004CFEF8;
        goto Done;
      end;
      if (F34 <> nil) and (F34.dep_00710070 <> nil) then F34.dep_00710070.dep_004CFEF8;
      dep_00846C40(S, 'PlayersEnd');
      dep_0078F898.dep_00828254;
    end;
    Done:
  finally
  end;
end;
end.
