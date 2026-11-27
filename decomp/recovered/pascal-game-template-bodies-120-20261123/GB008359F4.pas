unit GB008359F4;
interface
type
TS8 = set of 0..7;
TItem = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TS8;
  Pad1: array[0..$14-$D-1] of Byte;
  F14: Single;
  F18: Single;
  F1C: Integer;
end;
T4 = class(TObject)
  function dep_00710280: Pointer;
end;
T2C = class(TObject)
  F4: T4;
end;
T18 = class(TObject)
  procedure dep_00515390(const S: string);
  procedure dep_00515230(X: Single);
  procedure dep_005153D0(X: Integer);
end;
TC = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: T18;
  Pad1: array[0..$50-$1C-1] of Byte;
  F50: Byte;
  function dep_00516980: Boolean;
  procedure dep_00516B70(A, B, C: Integer);
end;
T8 = class(TObject)
  function dep_00425DDC: Integer;
end;
TX = class(TObject)
  F4: Integer;
  F8: T8;
  FC: TC;
  F10: Boolean;
  Pad0: array[0..1] of Byte;
  F13: Boolean;
  Pad1: array[0..$20-$14-1] of Byte;
  F20: Double;
  F28: TItem;
  F2C: T2C;
  F30: Single;
  F34: Single;
  F38: Boolean;
  F39: Byte;
  Pad2: array[0..$40-$3A-1] of Byte;
  F40: Boolean;
  procedure dep_00835DCC;
  function dep_00835ED0: Integer;
  procedure dep_00835F28(I: Integer);
  procedure dep_008364D0(A, B, C: Integer);
  function dep_00835EE4: string;
  procedure dep_00835D28(B: Boolean);
  procedure sub_008359F4(DT: Double);
end;
function dep_007AEB38(P: Pointer): Single;
function dep_004A2B6C(A, B, T: Single): Single;
function dep_004A698C(X: Single): Byte;
implementation
function T4.dep_00710280: Pointer; begin Result := nil; end;
procedure T18.dep_00515390(const S: string); begin end;
procedure T18.dep_00515230(X: Single); begin end;
procedure T18.dep_005153D0(X: Integer); begin end;
function TC.dep_00516980: Boolean; begin Result := False; end;
procedure TC.dep_00516B70(A, B, C: Integer); begin end;
function T8.dep_00425DDC: Integer; begin Result := 0; end;
procedure TX.dep_00835DCC; begin end;
function TX.dep_00835ED0: Integer; begin Result := 0; end;
procedure TX.dep_00835F28(I: Integer); begin end;
procedure TX.dep_008364D0(A, B, C: Integer); begin end;
function TX.dep_00835EE4: string; begin Result := ''; end;
procedure TX.dep_00835D28(B: Boolean); begin end;
function dep_007AEB38(P: Pointer): Single; begin Result := 0; end;
function dep_004A2B6C(A, B, T: Single): Single; begin Result := 0; end;
function dep_004A698C(X: Single): Byte; begin Result := 0; end;
procedure TX.sub_008359F4(DT: Double);
var V: Single; I: Integer;
begin
  if F10 then begin
    if F28 <> nil then
      if F20 > 0 then begin
        F20 := F20 - DT;
        if F20 <= 0 then begin
          F20 := -1;
          dep_00835DCC;
        end;
      end else begin
        if F38 and (F2C.F4 <> nil) then begin
          V := dep_007AEB38(F2C.F4.dep_00710280);
          if V <= F30 then V := 0
          else if V >= F34 then V := 0
          else begin
            V := (Exp(Sqr((2 * V - F30 - F34) * 3 / (F34 - F30)) * -0.5) - Exp(-4.5)) / (1 - Exp(-4.5));
            if V < 0 then V := 0
            else if V > 1 then V := 1;
          end;
          V := dep_004A2B6C(F39, V * 255, DT);
          F39 := dep_004A698C(V);
        end;
        if FC <> nil then
          if not FC.dep_00516980 then begin
            F20 := 1;
            if F13 and not F40 then begin
              I := dep_00835ED0 + 1;
              if I >= F8.dep_00425DDC then I := 0;
              F28 := nil;
              dep_00835F28(I);
              if (F28 <> nil) and (F28.F14 > 0) then F20 := F28.F14 else F20 := -1;
            end else
              dep_008364D0(0, 0, 0);
            dep_00835DCC;
          end else begin
            if F28.FC <> [] then begin
              if 1 in F28.FC then begin
                FC.dep_00516B70(0, 0, 0);
                FC.F18.dep_00515390(dep_00835EE4);
                dep_00835DCC;
              end else begin
                FC.F18.dep_00515230(F28.F18);
                FC.F18.dep_005153D0(F28.F1C);
              end;
              F28.FC := [];
              dep_00835D28(F13);
            end;
            FC.F50 := F39;
          end;
      end;
  end else if F40 and ((FC = nil) or not FC.dep_00516980) then Free;
end;
end.
