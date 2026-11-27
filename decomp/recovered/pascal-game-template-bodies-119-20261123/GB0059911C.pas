unit GB0059911C;
interface
type
TVec4 = record X, Y, Z: Single; end;
TQ = class(TObject)
  procedure dep_00890D00(const V: TVec4);
end;
TR = class(TObject)
  Pad0: array[4..$43] of Byte;
  F44: TQ;
end;
TC3 = class(TObject)
  Pad0: array[4..$B3] of Byte;
  FB4: TR;
end;
TO8 = class(TObject)
  Pad0: array[4..$3B] of Byte;
  F3C: TC3;
end;
TM = class(TObject)
  function dep_00890D28: TVec4;
end;
TS = class(TObject)
  Pad0: array[4..7] of Byte;
  F8: Byte;
  Pad1: array[9..$F] of Byte;
  F10: TM;
end;
TV = class(TObject)
  Pad0: array[4..7] of Byte;
  F8: TO8;
  Pad1: array[$C..$F] of Byte;
  F10: Byte;
  Pad2: array[$11..$1F] of Byte;
  F20: Boolean;
  Pad3: array[$21..$4F] of Byte;
  F50, F54, F58, F5C: Single;
  Pad4: array[$60..$9F] of Byte;
  FA0, FA8, FB0, FB8: Double;
  procedure sub_0059911C(A, B: Single);
  function dep_00597F88: Boolean;
  procedure dep_005989A8(A, B: Single);
  procedure dep_00598D7C(A, B: Single);
  procedure dep_00597F8C(K: Byte);
  procedure dep_00598138;
  function dep_00597FBC: Integer;
  procedure dep_00597FCC;
  function dep_00597F14: TS;
  function dep_00597E0C: Integer;
  function dep_00597F44: Integer;
  function dep_00597F2C: Integer;
  function dep_00597E10: Integer;
  procedure dep_00597F54(V: Integer);
end;
implementation
procedure TQ.dep_00890D00(const V: TVec4); begin end;
function TM.dep_00890D28: TVec4; begin end;
function TV.dep_00597F88: Boolean; begin Result := False; end;
procedure TV.dep_005989A8(A, B: Single); begin end;
procedure TV.dep_00598D7C(A, B: Single); begin end;
procedure TV.dep_00597F8C(K: Byte); begin end;
procedure TV.dep_00598138; begin end;
function TV.dep_00597FBC: Integer; begin Result := 0; end;
procedure TV.dep_00597FCC; begin end;
function TV.dep_00597F14: TS; begin Result := nil; end;
function TV.dep_00597E0C: Integer; begin Result := 0; end;
function TV.dep_00597F44: Integer; begin Result := 0; end;
function TV.dep_00597F2C: Integer; begin Result := 0; end;
function TV.dep_00597E10: Integer; begin Result := 0; end;
procedure TV.dep_00597F54(V: Integer); begin end;
procedure TV.sub_0059911C(A, B: Single);
var B2: Boolean; V: TVec4; P, Q, B1: Boolean; S: TS; X: TR;
begin
  if F20 then begin
    if not dep_00597F88 then Exit;
    dep_005989A8(A, B);
    dep_00598D7C(A, B);
    P := False;
    Q := False;
    if F50 = 0 then P := True
    else if (F58 / F50 < 0) or (F58 / F50 > 1) then P := True;
    if F54 = 0 then Q := True
    else if (F5C / F54 < 0) or (F5C / F54 > 1) then Q := True;
    if P then if Q then begin
      case F10 of
        1: dep_00597F8C(0);
        3: dep_00597F8C(4);
        4: dep_00597F8C(3);
      end;
      dep_00598138;
    end;
  end else if (dep_00597FBC > 0) and dep_00597F88 then begin
    dep_00597FCC;
    B1 := True;
    B2 := True;
    S := dep_00597F14;
    if S <> nil then
      case S.F8 of
        0: if FB0 < FA0 then begin
             dep_005989A8(A, B);
             B1 := False;
           end;
        1: begin
             if FB8 < FA8 then begin
               dep_00598D7C(A, B);
               B2 := False;
             end;
             if FB0 < FA0 then if B2 then begin
               dep_005989A8(A, B);
               B1 := False;
             end;
           end;
        2: begin
             if FB0 < FA0 then begin
               dep_005989A8(A, B);
               B1 := False;
             end else begin
               if F8 <> nil then begin
                 if F8.F3C <> nil then begin
                   X := F8.F3C.FB4;
                   if X <> nil then begin
                     V := dep_00597F14.F10.dep_00890D28;
                     X.F44.dep_00890D00(V);
                   end;
                 end;
               end;
             end;
             if FB8 < FA8 then if B1 then begin
               dep_00598D7C(A, B);
               B2 := False;
             end;
           end;
        3: begin
             if FB0 < FA0 then begin
               dep_005989A8(A, B);
               B1 := False;
             end else begin
               if F8 <> nil then begin
                 if F8.F3C <> nil then begin
                   X := F8.F3C.FB4;
                   if X <> nil then begin
                     V := dep_00597F14.F10.dep_00890D28;
                     X.F44.dep_00890D00(V);
                   end;
                 end;
               end;
             end;
             if FB8 < FA8 then begin
               dep_00598D7C(A, B);
               B2 := False;
             end;
           end;
      end;
    if B1 then if B2 then begin
      case F10 of
        1: if dep_00597E0C = dep_00597F44 then dep_00597F8C(0);
        3: if dep_00597E0C = dep_00597F44 then dep_00597F8C(4);
        4: if dep_00597E0C = dep_00597F2C then dep_00597F8C(3);
      end;
      dep_00597F54(dep_00597E10);
      dep_00598138;
    end;
  end;
end;
end.
