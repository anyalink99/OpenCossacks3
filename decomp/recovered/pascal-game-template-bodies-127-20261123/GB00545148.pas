unit GB00545148;
interface
type
TSL = class(TObject)
  procedure v0; virtual;
  procedure v4; virtual;
  procedure v8; virtual;
  function Get(I: Integer): AnsiString; virtual;
  procedure v10; virtual;
  function GetCount: Integer; virtual;
  procedure dep_004270C4(const S: AnsiString);
end;
TSLC = class of TSL;
TI = record V: Integer; end;
TP1 = procedure(A: Integer); stdcall;
var
  dep_004229D8: TSLC;
  dep_008FC87C: ^Integer;
  dep_008FC88C: ^Boolean;
function dep_0040C138(const S: AnsiString): AnsiString;
function dep_0040BD3C(const S: AnsiString): AnsiString;
function dep_00544B84(const S: AnsiString): AnsiString;
function dep_0040C9B4(const S: AnsiString; Def: Integer): Integer;
procedure dep_00544B68(B: Boolean; const S: AnsiString);
procedure dep_00544BE8(const S: AnsiString; A, B: Integer; const D: AnsiString);
procedure dep_004AFE44(A, B, C: Integer); stdcall;
procedure dep_004B0304;
procedure sub_00545148(const Command: AnsiString);
implementation
procedure TSL.v0; begin end;
procedure TSL.v4; begin end;
procedure TSL.v8; begin end;
function TSL.Get(I: Integer): AnsiString; begin end;
procedure TSL.v10; begin end;
function TSL.GetCount: Integer; begin Result := 0; end;
procedure TSL.dep_004270C4(const S: AnsiString); begin end;
function dep_0040C138(const S: AnsiString): AnsiString; begin end;
function dep_0040BD3C(const S: AnsiString): AnsiString; begin end;
function dep_00544B84(const S: AnsiString): AnsiString; begin end;
function dep_0040C9B4(const S: AnsiString; Def: Integer): Integer; begin Result := 0; end;
procedure dep_00544B68(B: Boolean; const S: AnsiString); begin end;
procedure dep_00544BE8(const S: AnsiString; A, B: Integer; const D: AnsiString); begin end;
procedure dep_004AFE44(A, B, C: Integer); stdcall; begin end;
procedure dep_004B0304; begin end;
procedure sub_00545148(const Command: AnsiString);
var Cmd, Dest, A0, A1, A2, Fn: AnsiString; CT, Mode, SrcB, OpB: TI; SL: TSL; I: Integer;
begin
  Cmd := dep_0040BD3C(dep_00544B84(dep_0040C138(Command)));
  if (Copy(Cmd, 1, 2) <> '//') and (Cmd <> '') then begin
    if Cmd[Length(Cmd)] = ';' then begin
      Cmd := dep_0040C138(Copy(Cmd, 1, Length(Cmd) - 1));
      if Cmd = '' then Exit;
    end;
    I := Pos(':=', Cmd);
    Dest := Copy(Cmd, 1, I - 1);
    Cmd := Copy(Cmd, I + 2, MaxInt);
    I := Pos('.', Dest);
    CT.V := $8571;
    SrcB.V := $8580;
    OpB.V := $8590;
    if I > 0 then begin
      if Copy(Dest, I + 1, 1) = 'a' then begin
        CT.V := $8572;
        SrcB.V := $8588;
        OpB.V := $8598;
      end;
      Dest := Copy(Dest, 1, I - 1);
    end;
    if Copy(Dest, 1, 3) = 'tex' then begin
      I := dep_0040C9B4(Copy(Dest, 4, MaxInt), -1);
      dep_00544B68(I >= 0, 'Invalid destination texture unit "' + Dest + '"');
      TP1(dep_008FC87C^ + 0)(I + $84C0);
    end else
      dep_00544B68(False, 'Invalid destination "' + Dest + '"');
    dep_004AFE44($2300, $2200, $8570);
    dep_004B0304;
    Mode.V := 0;
    A0 := '';
    A1 := '';
    A2 := '';
    I := Pos('+', Cmd);
    if I > 0 then begin
      if Copy(Cmd, Length(Cmd) - 3, 4) = '-0.5' then begin
        Mode.V := $8574;
        SetLength(Cmd, Length(Cmd) - 4);
      end else
        Mode.V := $104;
      A0 := Copy(Cmd, 1, I - 1);
      A1 := Copy(Cmd, I + 1, MaxInt);
    end;
    I := Pos('*', Cmd);
    if I > 0 then begin
      Mode.V := $2100;
      A0 := Copy(Cmd, 1, I - 1);
      A1 := Copy(Cmd, I + 1, MaxInt);
      Cmd := '';
    end;
    I := Pos('(', Cmd);
    if I > 0 then begin
      SL := dep_004229D8.Create;
      try
        Fn := Copy(Cmd, 1, I - 1);
        I := Pos('(', Cmd);
        Cmd := Copy(Cmd, I + 1, MaxInt);
        I := Pos(')', Cmd);
        SL.dep_004270C4(Copy(Cmd, 1, I - 1));
        if Fn = 'interpolate' then begin
          dep_00544B68(SL.GetCount = 3, 'Invalid parameter count');
          Mode.V := $8575;
          A0 := SL.Get(0);
          A1 := SL.Get(1);
          A2 := SL.Get(2);
        end else if Fn = 'dot3' then begin
          dep_00544B68(SL.GetCount = 2, 'Invalid parameter count');
          dep_00544B68(dep_008FC88C^, 'Requires GL_ARB_texture_env_dot3');
          Mode.V := $86AE;
          A0 := SL.Get(0);
          A1 := SL.Get(1);
        end else
          dep_00544B68(False, 'Invalid function "' + Fn + '"');
      finally
        SL.Free;
      end;
      Cmd := '';
    end;
    I := Pos('-', Cmd);
    if I > 0 then begin
      Mode.V := $84E7;
      A0 := Copy(Cmd, 1, I - 1);
      A1 := Copy(Cmd, I + 1, MaxInt);
      Cmd := '';
    end;
    if Mode.V = 0 then begin
      Mode.V := $1E01;
      A0 := Cmd;
    end;
    dep_004AFE44($2300, CT.V, Mode.V);
    dep_004B0304;
    if A0 <> '' then dep_00544BE8(A0, SrcB.V, OpB.V, Dest);
    if A1 <> '' then dep_00544BE8(A1, SrcB.V + 1, OpB.V + 1, Dest);
    if A2 <> '' then dep_00544BE8(A2, SrcB.V + 2, OpB.V + 2, Dest);
    TP1(dep_008FC87C^ + 0)($84C0);
  end;
end;
end.
