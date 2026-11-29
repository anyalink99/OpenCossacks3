unit GB00571B10v1;
{$G+}
interface
uses GC00571B10;
type
TB = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TSnd = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TB;
  F10: Integer;
  F14: Integer;
  Pad0: array[0..$328-$18-1] of Byte;
  F328: Boolean;
  Pad1: array[0..2] of Byte;
  F32C: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  constructor Create(A: TObject); virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6(const S: AnsiString); virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  function V12: Integer; virtual;
  function V13: Integer; virtual;
  function V14: Integer; virtual;
  function V15: Integer; virtual;
  procedure dep_00571FC4(const S: AnsiString);
  procedure dep_00572184(B: Boolean);
end;
TSndC = class of TSnd;
TSnd2 = class(TSnd) end;
TM = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  function V23: Boolean; virtual;
  function V24: Boolean; virtual;
  function V25: Integer; virtual;
end;
TF4 = class(TObject)
  F4: Integer;
  F8: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(V: TObject); virtual;
end;
TMg = class(TObject)
  function dep_005137FC(const S: AnsiString): TSndC;
end;
TX = class(TObject)
  F4: TF4;
  F8: Integer;
  FC: TSnd;
  procedure dep_00571AE0;
  function sub_00571B10(S: AnsiString): Boolean;
end;
function dep_0040D1F8(const S: AnsiString): AnsiString;
function dep_00512F84: TMg;
function dep_00514920: TM;
procedure dep_0057222C;
procedure dep_00570C78;
function dep_005710D0(B: TB): Integer;
var dep_005709E8, dep_00512DF8: TSndC;
implementation
procedure TM.V0; begin end;
procedure TM.V1; begin end;
procedure TM.V2; begin end;
procedure TM.V3; begin end;
procedure TM.V4; begin end;
procedure TM.V5; begin end;
procedure TM.V6; begin end;
procedure TM.V7; begin end;
procedure TM.V8; begin end;
procedure TM.V9; begin end;
procedure TM.V10; begin end;
procedure TM.V11; begin end;
procedure TM.V12; begin end;
procedure TM.V13; begin end;
procedure TM.V14; begin end;
procedure TM.V15; begin end;
procedure TM.V16; begin end;
procedure TM.V17; begin end;
procedure TM.V18; begin end;
procedure TM.V19; begin end;
procedure TM.V20; begin end;
procedure TM.V21; begin end;
procedure TM.V22; begin end;
function TM.V23: Boolean; begin Result := False; end;
function TM.V24: Boolean; begin Result := False; end;
function TM.V25: Integer; begin Result := 0; end;
procedure TF4.V0; begin end;
procedure TF4.V1; begin end;
procedure TF4.V2(V: TObject); begin end;
procedure TSnd.V0; begin end;
procedure TSnd.V1; begin end;
procedure TSnd.V2; begin end;
procedure TSnd.V4; begin end;
procedure TSnd.V5; begin end;
procedure TSnd.V6(const S: AnsiString); begin end;
procedure TSnd.V7; begin end;
procedure TSnd.V8; begin end;
procedure TSnd.V9; begin end;
procedure TSnd.V10; begin end;
procedure TSnd.V11; begin end;
function TSnd.V12: Integer; begin Result := 0; end;
function TSnd.V13: Integer; begin Result := 0; end;
function TSnd.V14: Integer; begin Result := 0; end;
function TSnd.V15: Integer; begin Result := 0; end;

constructor TSnd.Create(A: TObject); begin end;
procedure TSnd.dep_00571FC4(const S: AnsiString); begin end;
procedure TSnd.dep_00572184(B: Boolean); begin end;
function TMg.dep_005137FC(const S: AnsiString): TSndC; begin Result := nil; end;
procedure TX.dep_00571AE0; begin end;
function dep_0040D1F8(const S: AnsiString): AnsiString; begin Result := ''; end;
function dep_00512F84: TMg; begin Result := nil; end;
function dep_00514920: TM; begin Result := nil; end;
procedure dep_0057222C; begin end;
procedure dep_00570C78; begin end;
function dep_005710D0(B: TB): Integer; begin Result := 0; end;
function TX.sub_00571B10(S: AnsiString): Boolean;
var C: TSndC; O: TSnd;
begin
  try
    Result := False;
    dep_00571AE0;
    C := dep_00512F84.dep_005137FC(dep_0040D1F8(S));
    if C = nil then Exit;
    if (C = dep_00512DF8) and dep_00514920.V24 then begin
      C := dep_005709E8;
      O := C.Create(nil);
      O.dep_00571FC4(S);
      if (dep_00514920.V25 > 0) and (O.V15 > dep_00514920.V25) then begin
        FC := O;
        F4.V2(FC.FC);
        FC.F328 := True;
        dep_0057222C;
      end else if O.V15 > 0 then begin
        F4.V2(O.FC);
        with TSnd2(O) do begin
          dep_00572184(False);
          dep_00903538(1, @Self.F8);
          dep_00570C78;
          dep_00903544(Self.F8, F14, O.V14, O.V15, Self.F4.F8);
        end;
        dep_00570C78;
        O.Free;
      end else
        O.Free;
      Result := (F8 <> 0) or ((FC <> nil) and (FC.F32C <> 0));
    end else begin
      O := C.Create(nil);
      O.V6(S);
      if O.V13 > 0 then begin
        F4.V2(O.FC);
        dep_00903538(1, @F8);
        dep_00570C78;
        if C = dep_00512DF8 then begin
          if dep_00514920.V23 then
            dep_00903544(F8, $10003, O.V12, O.V13, O.FC.F8);
        end else
          dep_00903544(F8, dep_005710D0(O.FC), O.V14, O.V15, O.FC.F8);
        dep_00570C78;
      end;
      Result := F8 <> 0;
      O.Free;
    end;
  except
  end;
end;
end.
