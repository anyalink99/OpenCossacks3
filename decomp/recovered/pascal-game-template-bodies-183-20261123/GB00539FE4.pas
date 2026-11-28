unit GB00539FE4;
interface
type
TK = (k0, k1, k2, k3, k4, k5, k6, k7, k8, k9, k10, k11, k12, k13, k14, k15, k16, k17, k18, k19, k20, k21, k22, k23, k24, k25, k26, k27);
TTok = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  Text: AnsiString;
  Value: Integer;
  FValue: Single;
  Pad1: array[0..$20-$14-1] of Byte;
  Kind: Byte;
end;
TLex = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  FToken: TTok;
  function dep_00517DF0: TK;
  function dep_00517DB4(K: Byte): Boolean;
end;
TCtx = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Pointer;
  function dep_00533830(P: Pointer): Boolean;
  function dep_00534510(P: Pointer): Boolean;
  function dep_00532B6C(P: Pointer): Boolean;
  function dep_00530E14(const V: Variant; T: Pointer): Pointer;
end;
TX = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TCtx;
  F3C: TLex;
  procedure Error(const Msg: AnsiString; Line, Col: Integer); virtual;
  function dep_00538F84(var R: Pointer): Boolean;
  function dep_0053A2E4(A: Integer; var R: Pointer): Boolean;
  function sub_00539FE4(var R: Pointer): Boolean;
end;
function dep_0051F270(P: Pointer): Boolean;
function dep_0051F238(P: Pointer): Boolean;
function dep_0051F560: Pointer;
function dep_0051F580: Pointer;
function dep_0051F570: Pointer;
function dep_0051F578: Pointer;
implementation
function TLex.dep_00517DF0: TK; begin Result := k0; end;
function TLex.dep_00517DB4(K: Byte): Boolean; begin Result := False; end;
function TCtx.dep_00533830(P: Pointer): Boolean; begin Result := False; end;
function TCtx.dep_00534510(P: Pointer): Boolean; begin Result := False; end;
function TCtx.dep_00532B6C(P: Pointer): Boolean; begin Result := False; end;
function TCtx.dep_00530E14(const V: Variant; T: Pointer): Pointer; begin Result := nil; end;
procedure TX.Error(const Msg: AnsiString; Line, Col: Integer); begin end;
function TX.dep_00538F84(var R: Pointer): Boolean; begin Result := False; end;
function TX.dep_0053A2E4(A: Integer; var R: Pointer): Boolean; begin Result := False; end;
function dep_0051F270(P: Pointer): Boolean; begin Result := False; end;
function dep_0051F238(P: Pointer): Boolean; begin Result := False; end;
function dep_0051F560: Pointer; begin Result := nil; end;
function dep_0051F580: Pointer; begin Result := nil; end;
function dep_0051F570: Pointer; begin Result := nil; end;
function dep_0051F578: Pointer; begin Result := nil; end;
function TX.sub_00539FE4(var R: Pointer): Boolean;
var K: TK;
begin
  Result := False;
  K := F3C.dep_00517DF0;
  case K of
    k25:
      if not sub_00539FE4(R) then Exit;
    k26:
      begin
        if not sub_00539FE4(R) then Exit;
        if not dep_0051F270(R) then Exit;
        if not F38.dep_00533830(R) then Exit;
        R := F38.F28;
      end;
    k14:
      begin
        if not dep_00538F84(R) then Exit;
        if not F3C.dep_00517DB4(15) then
        begin
          Error('Syntax error: Line: %d, Column: %d: '')'' expected', 0, 0);
          Exit;
        end;
      end;
    k5:
      if not dep_0053A2E4(0, R) then Exit;
    k3:
      R := F38.dep_00530E14(F3C.FToken.Value, dep_0051F560);
    k4:
      R := F38.dep_00530E14(F3C.FToken.FValue, dep_0051F580);
    k2:
      R := F38.dep_00530E14(F3C.FToken.Text, dep_0051F570);
    k6:
      case F3C.FToken.Kind of
        32:
          begin
            if not sub_00539FE4(R) then Exit;
            if dep_0051F238(R) then
            begin
              if not F38.dep_00534510(R) then Exit;
              R := F38.F28;
            end;
            if not dep_0051F270(R) then Exit;
            if not F38.dep_00532B6C(R) then Exit;
            R := F38.F28;
          end;
        24..25:
          R := F38.dep_00530E14(F3C.FToken.Kind = 24, dep_0051F578);
        47:
          if not dep_0053A2E4(0, R) then Exit;
      else
        Exit;
      end;
  else
    Exit;
  end;
  Result := True;
end;
end.
