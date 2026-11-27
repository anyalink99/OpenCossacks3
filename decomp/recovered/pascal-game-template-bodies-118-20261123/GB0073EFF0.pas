unit GB0073EFF0;
interface
type
TV3 = record X, Y, Z: Single; end;
TQuad = array[0..3] of TV3;
T57 = class(TObject)
  function dep_004D1BE8(const V: TV3): TV3;
  function dep_004D1868: Integer;
end;
T54 = class(TObject)
  function dep_0057C968: T57;
end;
TF4 = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: T54;
  function dep_00716420(X, Y: Integer): TV3;
end;
T700 = class(TObject)
  Pad0: array[0..$B0-5] of Byte;
  FB0: Single;
  FB4: Single;
  FB8: Single;
  FBC: Single;
  FC0: Single;
  FC4: Single;
  FC8: Single;
  FCC: Single;
  procedure dep_00511610(A, B, C, D: Single);
end;
T140 = class(TObject)
  function dep_0082AB74(A, B, C: Single): Boolean;
end;
T748 = class(TObject)
  Pad0: array[0..$140-5] of Byte;
  F140: T140;
end;
TFF0 = class(TObject)
  procedure dep_0075E43C(X1, Y1, X2, Y2: Integer; B: Boolean; P: Integer);
  procedure dep_0075E3C0(Q: TQuad; B: Boolean; P: Integer);
end;
TX = class(TObject)
  F4: TF4;
  Pad0: array[0..$C-9] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: TV3;
  F28: TV3;
  Pad1: array[0..$F0-$34-1] of Byte;
  FF0: TFF0;
  Pad2: array[0..$108-$F4-1] of Byte;
  F108: Integer;
  Pad3: array[0..$118-$10C-1] of Byte;
  F118: Boolean;
  F119: Boolean;
  F11A: Boolean;
  F11B: Boolean;
  F11C: Boolean;
  Pad4: array[0..$135-$11D-1] of Byte;
  F135: Boolean;
  function dep_00740700: T700;
  function dep_00740748: T748;
  procedure dep_00741C90;
  procedure sub_0073EFF0;
end;
function dep_004A2144(X, Y, Z: Single): TV3;
function dep_004A6A5C(S: Single): Integer;
implementation
function T57.dep_004D1BE8(const V: TV3): TV3; begin end;
function T57.dep_004D1868: Integer; begin Result := 0; end;
function T54.dep_0057C968: T57; begin Result := nil; end;
function TF4.dep_00716420(X, Y: Integer): TV3; begin end;
procedure T700.dep_00511610(A, B, C, D: Single); begin end;
function T140.dep_0082AB74(A, B, C: Single): Boolean; begin Result := False; end;
procedure TFF0.dep_0075E43C(X1, Y1, X2, Y2: Integer; B: Boolean; P: Integer); begin end;
procedure TFF0.dep_0075E3C0(Q: TQuad; B: Boolean; P: Integer); begin end;
function TX.dep_00740700: T700; begin Result := nil; end;
function TX.dep_00740748: T748; begin Result := nil; end;
procedure TX.dep_00741C90; begin end;
function dep_004A2144(X, Y, Z: Single): TV3; begin end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
procedure TX.sub_0073EFF0;
var X2, Y2: Integer; Q: TQuad; V: TV3; X1, Y1: Integer;
begin
  if dep_00740700 = nil then Exit;
  F118 := True;
  X1 := FC;
  Y1 := F10;
  X2 := F14;

  Y2 := F18;
  if X1 = X2 then Dec(X1);
  if Y1 = Y2 then Dec(Y1);
  if F11B then
  begin
    Q[0] := F4.dep_00716420(X1, Y1);
    Q[1] := F4.dep_00716420(X2, Y1);
    Q[2] := F4.dep_00716420(X2, Y2);
    Q[3] := F4.dep_00716420(X1, Y2);
  end
  else
  begin
    Q[0] := dep_004A2144(dep_00740700.FB0, 0, dep_00740700.FB4);
    Q[1] := dep_004A2144(dep_00740700.FC0, 0, dep_00740700.FC4);
    Q[2] := dep_004A2144(dep_00740700.FC8, 0, dep_00740700.FCC);
    Q[3] := dep_004A2144(dep_00740700.FB8, 0, dep_00740700.FBC);
  end;
  Q[0].Z := -Q[0].Z;
  Q[1].Z := -Q[1].Z;
  Q[2].Z := -Q[2].Z;
  Q[3].Z := -Q[3].Z;
  if F11B and (F4 <> nil) and (F4.F54 <> nil) and (F4.F54.dep_0057C968 <> nil) then
    F11C := F11A
  else
  begin
    if dep_00740748.F140.dep_0082AB74(F1C.X, F1C.Y, -F1C.Z) and dep_00740748.F140.dep_0082AB74(F28.X, F28.Y, -F28.Z) then
    begin
      F11C := True;
      V := F1C;
      V.Z := -V.Z;
      V := F4.F54.dep_0057C968.dep_004D1BE8(V);
      X1 := dep_004A6A5C(V.X);
      Y1 := dep_004A6A5C(F4.F54.dep_0057C968.dep_004D1868 - V.Y);
      V := F28;
      V.Z := -V.Z;
      V := F4.F54.dep_0057C968.dep_004D1BE8(V);
      X2 := dep_004A6A5C(V.X);
      Y2 := dep_004A6A5C(F4.F54.dep_0057C968.dep_004D1868 - V.Y);
      dep_00740700.dep_00511610(X1, Y1, X2, Y2);
    end
    else
      F11C := False;
  end;
  F135 := False;
  if F11C then
    FF0.dep_0075E43C(X1, Y1, X2, Y2, F119, F108)
  else
    FF0.dep_0075E3C0(Q, F119, F108);
  F118 := False;
  dep_00741C90;
end;
end.
