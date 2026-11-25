unit GB005F7D54;
interface
type
TRect = record Left, Top, Right, Bottom: Integer; end;
TPR = record A, B: Integer; end;
TG = class(TObject)
  Pad0: array[0..$23-5] of Byte;
  F23: Boolean;
end;
TE = class(TObject)
  procedure dep_004EF810(const P: TPR);
  function dep_004EFD50: TG;
  function dep_004EFD68: Integer;
  function dep_004EFDA4: Integer;
  procedure dep_004EFAFC(const P: TPR);
end;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: Integer;
  FA4: Integer;
  Pad1: array[0..$188-$A8-1] of Byte;
  F188: TE;
  F18C: TE;
  F190: TE;
  F194: TE;
  F198: TE;
  F19C: TE;
  F1A0: TE;
  F1A4: TE;
  F1A8: TE;
  F1AC: Integer;
  F1B0: Integer;
  F1B4: Single;
  F1B8: Single;
  F1BC: Single;
  F1C0: Single;
  F1C4: Single;
  F1C8: Single;
  procedure dep_005F81FC(const P: TPR; R: TRect; O: TE; A, B: Single);
  procedure sub_005F7D54(const P: TPR);
end;
implementation
procedure TE.dep_004EF810(const P: TPR); begin end;
function TE.dep_004EFD50: TG; begin Result := nil; end;
function TE.dep_004EFD68: Integer; begin Result := 0; end;
function TE.dep_004EFDA4: Integer; begin Result := 0; end;
procedure TE.dep_004EFAFC(const P: TPR); begin end;
procedure TX.dep_005F81FC(const P: TPR; R: TRect; O: TE; A, B: Single); begin end;
procedure TX.sub_005F7D54(const P: TPR);
var R: TRect; W, H: Integer; O: TG;
begin
  if (FA0 <> 0) and (FA4 <> 0) then begin
    F1A8.dep_004EF810(P);
    O := F1A8.dep_004EFD50;
    if (O <> nil) and not O.F23 then begin
      F1A8.dep_004EFD68;
      F1A8.dep_004EFDA4;
    end;
    R.Left := 0;
    R.Top := 0;
    R.Right := R.Left + FA0;
    R.Bottom := R.Top + FA4;
    dep_005F81FC(P, R, F1A8, F1C4, F1C8);
    F1A8.dep_004EFAFC(P);

    F188.dep_004EF810(P);
    O := F188.dep_004EFD50;
    if (O = nil) or O.F23 then W := 1 else W := F188.dep_004EFD68;
    R.Left := -F1AC;
    R.Top := 0;
    R.Right := W + R.Left;
    R.Bottom := FA4;
    dep_005F81FC(P, R, F188, 0, F1B4);
    F188.dep_004EFAFC(P);

    F18C.dep_004EF810(P);
    O := F18C.dep_004EFD50;
    if (O = nil) or O.F23 then W := 1 else W := F18C.dep_004EFD68;
    R.Left := FA0 - W + F1AC;
    R.Top := 0;
    R.Right := W + R.Left;
    R.Bottom := FA4;
    dep_005F81FC(P, R, F18C, 0, F1B8);
    F18C.dep_004EFAFC(P);

    F190.dep_004EF810(P);
    O := F190.dep_004EFD50;
    if (O = nil) or O.F23 then H := 1 else H := F190.dep_004EFDA4;
    R.Left := 0;
    R.Top := -F1AC;
    R.Right := FA0;
    R.Bottom := H + R.Top;
    dep_005F81FC(P, R, F190, F1BC, 0);
    F190.dep_004EFAFC(P);

    F194.dep_004EF810(P);
    O := F194.dep_004EFD50;
    if (O = nil) or O.F23 then H := 1 else H := F194.dep_004EFDA4;
    R.Left := 0;
    R.Top := FA4 - H + F1AC;
    R.Right := FA0;
    R.Bottom := H + R.Top;
    dep_005F81FC(P, R, F194, F1C0, 0);
    F194.dep_004EFAFC(P);

    O := F198.dep_004EFD50;
    if (O <> nil) and not O.F23 then begin
      F198.dep_004EF810(P);
      W := F198.dep_004EFD68;
      H := F198.dep_004EFDA4;
      R.Left := -F1B0;
      R.Top := -F1B0;
      R.Right := W + R.Left;
      R.Bottom := H + R.Top;
      dep_005F81FC(P, R, F198, 0, 0);
      F198.dep_004EFAFC(P);
    end;

    O := F19C.dep_004EFD50;
    if (O <> nil) and not O.F23 then begin
      F19C.dep_004EF810(P);
      W := F19C.dep_004EFD68;
      H := F19C.dep_004EFDA4;
      R.Left := FA0 - W + F1B0;
      R.Top := -F1B0;
      R.Right := W + R.Left;
      R.Bottom := H + R.Top;
      dep_005F81FC(P, R, F19C, 0, 0);
      F19C.dep_004EFAFC(P);
    end;

    O := F1A4.dep_004EFD50;
    if (O <> nil) and not O.F23 then begin
      F1A4.dep_004EF810(P);
      W := F1A4.dep_004EFD68;
      H := F1A4.dep_004EFDA4;
      R.Left := FA0 - W + F1B0;
      R.Top := FA4 - H + F1B0;
      R.Right := W + R.Left;
      R.Bottom := H + R.Top;
      dep_005F81FC(P, R, F1A4, 0, 0);
      F1A4.dep_004EF810(P);
    end;

    O := F1A0.dep_004EFD50;
    if (O <> nil) and not O.F23 then begin
      F1A0.dep_004EF810(P);
      W := F1A0.dep_004EFD68;
      H := F1A0.dep_004EFDA4;
      R.Left := -F1B0;
      R.Top := FA4 - H + F1B0;
      R.Right := W + R.Left;
      R.Bottom := H + R.Top;
      dep_005F81FC(P, R, F1A0, 0, 0);
      F1A0.dep_004EF810(P);
    end;
  end;
end;
end.
