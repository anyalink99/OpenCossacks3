unit GB005BA80C;
interface
type
TP = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: AnsiString;
end;
TX = class(TObject)
  procedure dep_005B48B4;
  function dep_005B4368(C: Integer): Boolean;
  procedure dep_005B3D2C;
  function dep_005B3DE8: Integer;
  procedure dep_005B4544(A: Integer);
  procedure dep_005B426C(A: Integer; B: Pointer; C: TObject);
  function dep_005B3DF8: Integer;
end;
TO1 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Integer;
  procedure V0(X: TX); virtual;
end;
TW24 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Integer;
  procedure V0; virtual;
  procedure V1(X: TX); virtual;
end;
TW10 = class(TObject)
  Pad0: array[0..$74-5] of Byte;
  F74: AnsiString;
  procedure dep_005B27CC(B: Boolean);
end;
TW14 = class(TObject)
  procedure dep_0089DD90(O: TO1);
  procedure dep_0089E150(O: TO1);
end;
TV005BA80C = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TW10;
  F14: TW14;
  Pad1: array[0..$1C-$18-1] of Byte;
  F1C: Byte;
  Pad2: array[0..$24-$1D-1] of Byte;
  F24: TW24;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure VB0; virtual;
  procedure VB1; virtual;
  procedure VB2; virtual;
  procedure VB3; virtual;
  procedure VB4; virtual;
  function V12: TO1; virtual;
  function dep_005B72C0: Boolean;
  function dep_005BAF04: Integer;
  function dep_005BAAB0(A: Integer): TO1;
  procedure sub_005BA80C(A: Integer; C: Integer; P: TP);
end;
function dep_005B3D08: TX;
procedure dep_008CE250(A: Pointer; const S: AnsiString);
function dep_005B4CB0(const S: AnsiString): Integer;
implementation
procedure TX.dep_005B48B4; begin end;
function TX.dep_005B4368(C: Integer): Boolean; begin Result := False; end;
procedure TX.dep_005B3D2C; begin end;
function TX.dep_005B3DE8: Integer; begin Result := 0; end;
procedure TX.dep_005B4544(A: Integer); begin end;
procedure TX.dep_005B426C(A: Integer; B: Pointer; C: TObject); begin end;
function TX.dep_005B3DF8: Integer; begin Result := 0; end;
procedure TO1.V0(X: TX); begin end;
procedure TW24.V0; begin end;
procedure TW24.V1(X: TX); begin end;
procedure TW10.dep_005B27CC(B: Boolean); begin end;
procedure TW14.dep_0089DD90(O: TO1); begin end;
procedure TW14.dep_0089E150(O: TO1); begin end;
procedure TV005BA80C.V0; begin end;
procedure TV005BA80C.V1; begin end;
procedure TV005BA80C.V2; begin end;
procedure TV005BA80C.V3; begin end;
procedure TV005BA80C.V4; begin end;
procedure TV005BA80C.V5; begin end;
procedure TV005BA80C.V6; begin end;
procedure TV005BA80C.VB0; begin end;
procedure TV005BA80C.VB1; begin end;
procedure TV005BA80C.VB2; begin end;
procedure TV005BA80C.VB3; begin end;
procedure TV005BA80C.VB4; begin end;
function TV005BA80C.V12: TO1; begin Result := nil; end;
function TV005BA80C.dep_005B72C0: Boolean; begin Result := False; end;
function TV005BA80C.dep_005BAF04: Integer; begin Result := 0; end;
function TV005BA80C.dep_005BAAB0(A: Integer): TO1; begin Result := nil; end;
function dep_005B3D08: TX; begin Result := nil; end;
procedure dep_008CE250(A: Pointer; const S: AnsiString); begin end;
function dep_005B4CB0(const S: AnsiString): Integer; begin Result := 0; end;
procedure TV005BA80C.sub_005BA80C(A: Integer; C: Integer; P: TP);
var X: TX; I: Integer; O: TO1;
begin
  X := nil;
  try
    X := dep_005B3D08;
    X.dep_005B48B4;
    if not X.dep_005B4368(C) then begin
      X.dep_005B3D2C;
      dep_008CE250(nil, 'UDP Internal error');
      Exit;
    end;
    case X.dep_005B3DE8 of
      1: if (F1C = 2) and not dep_005B72C0 then begin
           X.dep_005B4544(2);
           F24.V1(X);
           F10.F74 := P.F18;
           F10.dep_005B27CC(True);
           X.dep_005B426C(F24.F1C, nil, F10);
         end;
      2, 4: begin
           I := X.dep_005B3DF8;
           if I <> dep_005BAF04 then begin
             O := dep_005BAAB0(dep_005B4CB0(P.F18));
             if O = nil then begin
               O := V12;
               O.F1C := dep_005B4CB0(P.F18);
               F14.dep_0089DD90(O);
             end;
             O.V0(X);
             V6;
           end;
         end;
      3: begin
           I := X.dep_005B3DF8;
           if I <> dep_005BAF04 then begin
             O := dep_005BAAB0(dep_005B4CB0(P.F18));
             if O <> nil then begin
               F14.dep_0089E150(O);
               V6;
             end;
           end;
         end;
    end;
  finally
    X.dep_005B3D2C;
  end;
end;
end.
