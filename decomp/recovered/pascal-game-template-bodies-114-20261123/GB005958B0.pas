unit GB005958B0;
interface
type
TV3 = record X, Y, Z: Single; end;
TQ = record X, Y, Z, W: Single; end;
TM = array[0..15] of Single;
TO74 = class(TObject)
  Pad0: array[0..$3] of Byte;
  F8: Integer;
  function dep_004A9D98(J: Integer): TV3;
end;
TItem = class(TObject)
  Pad0: array[0..$B] of Byte;
  F10: Integer;
  F14: Single;
  F18: Single;
  F1C: Single;
  F20: Boolean;
  F21: Boolean;
  F22: Boolean;
  Pad1: array[0..$4] of Byte;
  F28: Single;
  Pad2: array[0..$3] of Byte;
  F30: Single;
  F34: Single;
  Pad3: array[0..$17] of Byte;
  F50: TV3;
  F5C: Byte;
  Pad4: array[0..$0] of Byte;
  F5E: Word;
  F60: Word;
  F62: Word;
  F64: Word;
  Pad5: array[0..$D] of Byte;
  F74: TO74;
end;
TOB8 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0059569C(I: Integer): TItem;
end;
TO24 = class(TObject)
  procedure dep_004F00DC(P: TObject);
  procedure dep_004F025C(const P);
end;
TO18 = class(TObject)
  function dep_00870B20(I: Integer): TO24;
end;
TOF4 = class(TObject)
  Pad0: array[0..$7] of Byte;
  FC: Word;
end;
TOBC = class(TObject)
  F4: TOF4;
  Pad0: array[0..$F] of Byte;
  F18: TO18;
end;
TO44 = class(TObject)
  function dep_00890D28: TV3;
end;
TS8 = set of 0..7;
TO64 = object
  Pad0: array[0..$8B] of Byte;
  F8C: TS8;
  Pad1: array[0..$86] of Byte;
  F114: Boolean;
  procedure dep_0088EFE8(A: Byte);
  procedure dep_0088FAF8(B: Boolean);
  procedure dep_0088EF90(A: Byte);
  procedure dep_0088F0E0(A: Byte; B: Boolean);
end;
PO64 = ^TO64;
TP = class(TObject)
  Pad0: array[0..$3] of Byte;
  F8: Single;
  FC: Single;
  F10: Single;
  Pad1: array[0..$4F] of Byte;
  F64: PO64;
end;
TCE4 = class(TObject)
  function dep_00872DBC: Single;
  function dep_00872EC8: Word;
end;
TV005958B0 = class(TObject)
  Pad0: array[0..$3F] of Byte;
  F44: TO44;
  Pad1: array[0..$1B] of Byte;
  F64: Boolean;
  Pad2: array[0..$42] of Byte;
  FA8: Single;
  Pad3: array[0..$3] of Byte;
  FB0: Single;
  FB4: Boolean;
  Pad4: array[0..$2] of Byte;
  FB8: TOB8;
  FBC: TOBC;
  Pad5: array[0..$7] of Byte;
  FC8: Double;
  FD0: Single;
  FD4: Single;
  FD8: Single;
  FDC: Single;
  FE0: Single;
  FE4: Single;
  procedure dep_004CBF58(const P; C: Byte; A8: Byte);
  procedure sub_005958B0(P: TP; C: Byte; A8: Byte);
end;
function dep_00872CE4: TCE4;
function dep_004A2188(X, Y, Z: Single): TV3;
function dep_004A3308(const V: TV3): TV3;
function dep_004A2A60(const A, B: TV3): TV3;
function dep_004A368C(const V: TV3; S: Single): TV3;
function dep_004A6B7C(A, B: Single): Single;
function dep_004A22F4(X, Y, Z: Single): TV3;
procedure dep_004A328C(var V: TV3);
procedure dep_004A227C(var Q: TQ; const V: TV3; W: Single);
function dep_004A64E4(X: Single): Single;
procedure dep_004A3A48(var Q: TQ; const V: TV3; A: Single);
procedure dep_004A21A0(var V: TV3; const Q: TQ);
function dep_004A3C30(const V: TV3; A: Single): TV3;
function dep_004A2338(const A, B: TV3): TV3;
procedure dep_004AFBBC(N: Cardinal; P: Pointer); stdcall;
procedure dep_004AFD74(M: Cardinal); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFDBC; stdcall;
procedure dep_004AFE74(X, Y, Z: Single); stdcall;
procedure dep_004AFC6C(A: Cardinal); stdcall;
procedure dep_004AFC9C(R, G, B, A: Single); stdcall;
procedure dep_004AFDFC(S, T: Single); stdcall;
procedure dep_004AFE8C(X, Y, Z: Double); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
implementation
function TO74.dep_004A9D98(J: Integer): TV3; begin end;
function TOB8.dep_00425DDC: Integer; begin Result := 0; end;
function TOB8.dep_0059569C(I: Integer): TItem; begin Result := nil; end;
procedure TO24.dep_004F00DC(P: TObject); begin end;
procedure TO24.dep_004F025C(const P); begin end;
function TO18.dep_00870B20(I: Integer): TO24; begin Result := nil; end;
function TO44.dep_00890D28: TV3; begin end;
procedure TO64.dep_0088EFE8(A: Byte); begin end;
procedure TO64.dep_0088FAF8(B: Boolean); begin end;
procedure TO64.dep_0088EF90(A: Byte); begin end;
procedure TO64.dep_0088F0E0(A: Byte; B: Boolean); begin end;
function TCE4.dep_00872DBC: Single; begin Result := 0; end;
function TCE4.dep_00872EC8: Word; begin Result := 0; end;
procedure TV005958B0.dep_004CBF58(const P; C: Byte; A8: Byte); begin end;
function dep_00872CE4: TCE4; begin Result := nil; end;
function dep_004A2188(X, Y, Z: Single): TV3; begin end;
function dep_004A3308(const V: TV3): TV3; begin end;
function dep_004A2A60(const A, B: TV3): TV3; begin end;
function dep_004A368C(const V: TV3; S: Single): TV3; begin end;
function dep_004A6B7C(A, B: Single): Single; begin Result := 0; end;
function dep_004A22F4(X, Y, Z: Single): TV3; begin end;
procedure dep_004A328C(var V: TV3); begin end;
procedure dep_004A227C(var Q: TQ; const V: TV3; W: Single); begin end;
function dep_004A64E4(X: Single): Single; begin Result := 0; end;
procedure dep_004A3A48(var Q: TQ; const V: TV3; A: Single); begin end;
procedure dep_004A21A0(var V: TV3; const Q: TQ); begin end;
function dep_004A3C30(const V: TV3; A: Single): TV3; begin end;
function dep_004A2338(const A, B: TV3): TV3; begin end;
procedure dep_004AFBBC(N: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004AFD74(M: Cardinal); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFE74(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFC6C(A: Cardinal); stdcall; begin end;
procedure dep_004AFC9C(R, G, B, A: Single); stdcall; begin end;
procedure dep_004AFDFC(S, T: Single); stdcall; begin end;
procedure dep_004AFE8C(X, Y, Z: Double); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure TV005958B0.sub_005958B0(P: TP; C: Byte; A8: Byte);
var T0C, T10, T14, T18: Single; B19, B1A: Boolean; S20: Single; O24: TO24; B25, B26, B27: Boolean;
  Q40: TQ; M80: TM; V8C, V98, VA4, VB0, VBC, VC8, VD4, VE0: TV3; VF0: TQ;
  I, J: Integer;
begin
  if F64 then begin
    if dep_00872CE4 <> nil then S20 := dep_00872CE4.dep_00872DBC else S20 := 1;
    B25 := 4 in P.F64^.F8C;
    case Integer(P) of 0: ; end;
    B26 := P.F64^.F114;
    B27 := 2 in P.F64^.F8C;
    dep_004AFBBC($B00, @VF0);
    P.F64^.dep_0088EFE8(4);
    dep_004AFD74($1700);
    dep_004AFDCC;
    if FB4 then begin
      dep_004AFE74(P.F8, P.FC, P.F10);
      FD0 := FDC;
      FD4 := FE0;
      FD8 := FE4;
      FDC := P.F8;
      FE0 := P.FC;
      FE4 := P.F10;
    end else dep_004AFE74(F44.dep_00890D28.X, F44.dep_00890D28.Y, F44.dep_00890D28.Z);
    dep_004AFBBC($BA6, @M80);
    V98 := dep_004A2188(M80[0], M80[4], M80[8]);
    VA4 := dep_004A2188(M80[1], M80[5], M80[9]);
    V98 := dep_004A3308(V98);
    VA4 := dep_004A3308(VA4);
    VB0 := dep_004A2A60(V98, VA4);
    if FB4 then begin
      VBC := dep_004A368C(VB0, -dep_004A6B7C(FB0, FA8) / 2);
      dep_004AFE74(VBC.X, VBC.Y, VBC.Z);
    end;
    for I := 0 to FB8.dep_00425DDC - 1 do begin
      B19 := False;
      if FBC.F4 = nil then B19 := True
      else if (FB8.dep_0059569C(I).F5E <= FBC.F4.FC) and (FB8.dep_0059569C(I).F60 >= FBC.F4.FC) then B19 := True;
      B1A := False;
      if dep_00872CE4 = nil then B1A := True
      else if FB8.dep_0059569C(I).F5E <= FB8.dep_0059569C(I).F64 then begin
        if (FB8.dep_0059569C(I).F62 <= dep_00872CE4.dep_00872EC8) and (FB8.dep_0059569C(I).F64 >= dep_00872CE4.dep_00872EC8) then B1A := True;
      end else if (FB8.dep_0059569C(I).F62 <= dep_00872CE4.dep_00872EC8) or (FB8.dep_0059569C(I).F64 >= dep_00872CE4.dep_00872EC8) then B1A := True;
      if B1A and B19 then begin
        case FB8.dep_0059569C(I).F5C of
          0: begin
            VC8 := dep_004A22F4(1, 0, 0);
            dep_004A328C(VC8);
            VD4 := dep_004A3308(FB8.dep_0059569C(I).F50);
          end;
          1: begin
            VC8 := V98;
            VD4 := VA4;
          end;
          2: begin
            VC8 := V98;
            VD4 := dep_004A3308(FB8.dep_0059569C(I).F50);
          end;
        end;
        VC8 := dep_004A368C(VC8, FB8.dep_0059569C(I).F14);
        VD4 := dep_004A368C(VD4, FB8.dep_0059569C(I).F18);
        VBC := dep_004A2A60(VC8, VD4);
        dep_004A227C(Q40, VC8, 0);
        dep_004A3A48(Q40, VBC, dep_004A64E4(FB8.dep_0059569C(I).F28));
        dep_004A21A0(VC8, Q40);
        dep_004A227C(Q40, VD4, 0);
        dep_004A3A48(Q40, VBC, dep_004A64E4(FB8.dep_0059569C(I).F28));
        dep_004A21A0(VD4, Q40);
        if FB8.dep_0059569C(I).F21 then begin T14 := 0; T18 := 1; end else begin T14 := 1; T18 := 0; end;
        if FB8.dep_0059569C(I).F22 then begin T0C := 0; T10 := 1; end else begin T0C := 1; T10 := 0; end;
        O24 := FBC.F18.dep_00870B20(FB8.dep_0059569C(I).F10);
        if O24 <> nil then O24.dep_004F00DC(P);
        P.F64^.dep_0088FAF8(not FB8.dep_0059569C(I).F20);
        P.F64^.dep_0088EF90(2);
        dep_004AFC6C(7);
        dep_004AFC9C(1, 1, 1, FB8.dep_0059569C(I).F1C);
        VBC := dep_004A22F4(1, 0, 0);
        for J := 0 to FB8.dep_0059569C(I).F74.F8 - 1 do begin
          if FB8.dep_0059569C(I).F5C = 0 then
            VC8 := dep_004A3C30(VC8, J / (FB8.dep_0059569C(I).F74.F8 - 1) * Pi / 2);
          VE0 := dep_004A3C30(VBC, dep_004A64E4(FB8.dep_0059569C(I).F34) * (J + FC8) * S20);
          VE0 := dep_004A368C(VE0, FB8.dep_0059569C(I).F30);
          V8C := dep_004A2338(FB8.dep_0059569C(I).F74.dep_004A9D98(J), VE0);
          dep_004AFDFC(T10, T18);
          dep_004AFE8C(V8C.X - VC8.X - VD4.X, V8C.Y - VC8.Y - VD4.Y, V8C.Z - VC8.Z - VD4.Z);
          dep_004AFDFC(T0C, T18);
          dep_004AFE8C(V8C.X + VC8.X - VD4.X, V8C.Y + VC8.Y - VD4.Y, V8C.Z + VC8.Z - VD4.Z);
          dep_004AFDFC(T0C, T14);
          dep_004AFE8C(V8C.X + VC8.X + VD4.X, V8C.Y + VC8.Y + VD4.Y, V8C.Z + VC8.Z + VD4.Z);
          dep_004AFDFC(T10, T14);
          dep_004AFE8C(V8C.X - VC8.X + VD4.X, V8C.Y - VC8.Y + VD4.Y, V8C.Z - VC8.Z + VD4.Z);
        end;
        dep_004AFCD4;
        P.F64^.dep_0088FAF8(B26);
        O24.dep_004F025C(Pointer(P)^);
      end;
    end;
    dep_004CBF58(Pointer(P)^, C, A8);
    dep_004AFD74($1700);
    dep_004AFDBC;
    dep_004AFCA4(@VF0);
    P.F64^.dep_0088F0E0(2, B27);
    P.F64^.dep_0088F0E0(4, B25);
  end;
end;
end.
