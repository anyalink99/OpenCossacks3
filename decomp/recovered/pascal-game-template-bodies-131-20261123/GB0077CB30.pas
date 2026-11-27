unit GB0077CB30;
interface
type
TFlags = set of 0..7;
TC004BF33C = class(TObject)
  Pad4: Integer;
  F8: Integer;
  constructor dep_004C05A4;
  procedure dep_004C06C0;
  procedure dep_004C0710;
end;
TV = class(TObject)
  procedure V00; virtual; abstract;
  procedure V04; virtual; abstract;
  procedure V08; virtual; abstract;
  procedure V0C; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V1C; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V2C; virtual; abstract;
  procedure V30; virtual; abstract;
  procedure V34; virtual; abstract;
  procedure V38; virtual; abstract;
  procedure V3C; virtual; abstract;
  procedure V40; virtual; abstract;
  procedure V44; virtual; abstract;
  procedure V48; virtual; abstract;
  procedure V4C; virtual; abstract;
  procedure V50; virtual; abstract;
  procedure V54; virtual; abstract;
  procedure V58; virtual; abstract;
  procedure V5C; virtual; abstract;
  procedure V60; virtual; abstract;
  procedure V64; virtual; abstract;
  procedure V68; virtual; abstract;
  procedure V6C; virtual; abstract;
  procedure V70; virtual; abstract;
  procedure V74; virtual; abstract;
  procedure V78; virtual; abstract;
  procedure V7C; virtual; abstract;
  procedure V80; virtual; abstract;
  procedure V84; virtual; abstract;
  procedure V88; virtual; abstract;
  procedure V8C; virtual; abstract;
  procedure V90(P: Pointer); virtual; abstract;
end;
TA = class(TObject)
  Pad: array[4..$11F] of Byte;
  F120: Boolean;
end;
TX = class(TObject)
  procedure Outer;
end;
procedure dep_004AFD84(A, B: Integer); stdcall;
procedure dep_004AFCDC; stdcall;
procedure dep_004AFC7C(A: Integer); stdcall;
implementation
constructor TC004BF33C.dep_004C05A4; begin end;
procedure TC004BF33C.dep_004C06C0; begin end;
procedure TC004BF33C.dep_004C0710; begin end;
procedure dep_004AFD84(A, B: Integer); stdcall; begin end;
procedure dep_004AFCDC; stdcall; begin end;
procedure dep_004AFC7C(A: Integer); stdcall; begin end;
procedure TX.Outer;
var L4: TA; L8: Pointer; A, B: TC004BF33C; C: TV; F: TFlags;
  function sub_0077CB30(var A, B: TC004BF33C; var C: TV; var Fl: TFlags): Boolean;
  begin
    Result := False;
    if L4.F120 then begin
      if A = nil then A := TC004BF33C.dep_004C05A4;
      if B = nil then B := TC004BF33C.dep_004C05A4;
      if (0 in Fl) or (A.F8 = 0) or (B.F8 = 0) then begin
        if A.F8 = 0 then A.dep_004C06C0;
        if B.F8 = 0 then B.dep_004C06C0;
        dep_004AFD84(A.F8, $1300);
        C.V90(L8);
        dep_004AFCDC;
        Exclude(Fl, 0);
        Result := True;
      end;
      dep_004AFC7C(A.F8);
    end else begin
      if 0 in Fl then begin
        if (A <> nil) and (A.F8 <> 0) then A.dep_004C0710;
        if (B <> nil) and (B.F8 <> 0) then B.dep_004C0710;
        Exclude(Fl, 0);
      end;
      C.V90(L8);
    end;
  end;
begin
  L4 := nil; L8 := nil; A := nil; B := nil; C := nil; F := [];
  sub_0077CB30(A, B, C, F);
end;
end.
