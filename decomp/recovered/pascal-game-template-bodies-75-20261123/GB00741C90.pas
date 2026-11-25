unit GB00741C90;
interface
type
TEv = procedure(Sender: TObject) of object;
TV16 = class(TObject)
  procedure V0; virtual; procedure V1; virtual;
  procedure V2(O: TObject); virtual;
  procedure V3; virtual; procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual; procedure V12; virtual;
  procedure V13; virtual;
  procedure V14(B: Boolean); virtual;
  procedure V15; virtual; procedure V16; virtual; procedure V17; virtual;
  procedure V18; virtual;
end;
TQ = class(TObject)
  procedure dep_004CFEDC;
  procedure dep_004CFEE0;
end;
T4 = class(TObject)
  function dep_00710070: TQ;
end;
TC0057D4EC = class(TV16)
  Pad0: array[0..$C-5] of Byte;
  FC: TObject;
  Pad1: array[0..$174-$10-1] of Byte;
  F174: AnsiString;
end;
T2B8 = class(TObject)
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TObject;
end;
TY = class(TObject)
  Pad0: array[0..$19-5] of Byte;
  F19: Boolean;
end;
TZ = class(TV16)
  Pad0: array[0..$C-5] of Byte;
  FC: TY;
  Pad1: array[0..$298-$10-1] of Byte;
  F298: TEv;
end;
TC00848A44 = class(TV16)
  Pad0: array[0..$2B8-5] of Byte;
  F2B8: T2B8;
  constructor dep_0084929C;
  procedure dep_00849518(O: TObject);
  function dep_00425DDC: Integer;
  function dep_00849500(O: TObject): Boolean;
  function dep_00849334(I: Integer): TY;
  procedure dep_00425D38;
  procedure dep_0076FF2C;
  function dep_0076F918(A, B: Integer; C: Integer; D: T2B8): TZ;
  procedure dep_0076F828(Z: TZ; Y: TY);
end;
TF0 = class(TObject)
  function dep_0075E0F4: Integer;
  function dep_0075DF14(I: Integer): TObject;
end;
TC007AF5E8 = class(TObject)
  Pad0: array[0..$CC-5] of Byte;
  FCC: TObject;
end;
TC007C3160 = class(TObject)
  function dep_007C73D0: TObject;
end;
T12C = class(TV16)
  procedure dep_0089E558(O: TObject);
  function dep_0089E560: TZ;
end;
TX = class(TObject)
  F4: T4;
  Pad0: array[0..$F0-8-1] of Byte;
  FF0: TF0;
  FF4: TC00848A44;
  Pad1: array[0..$118-$F8-1] of Byte;
  F118: Boolean;
  F119: Byte;
  Pad2: array[0..$124-$11A-1] of Byte;
  F124: Integer;
  F128: Boolean;
  Pad3: array[0..$12C-$129-1] of Byte;
  F12C: T12C;
  Pad4: array[0..$190-$130-1] of Byte;
  F190: Boolean;
  function dep_007406D0: TC00848A44;
  procedure dep_00742010(Sender: TObject);
  procedure sub_00741C90;
end;
implementation
procedure TV16.V0; begin end; procedure TV16.V1; begin end;
procedure TV16.V2(O: TObject); begin end;
procedure TV16.V3; begin end; procedure TV16.V4; begin end; procedure TV16.V5; begin end; procedure TV16.V6; begin end; procedure TV16.V7; begin end;
procedure TV16.V8; begin end; procedure TV16.V9; begin end; procedure TV16.V10; begin end; procedure TV16.V11; begin end; procedure TV16.V12; begin end;
procedure TV16.V13; begin end;
procedure TV16.V14(B: Boolean); begin end;
procedure TV16.V15; begin end; procedure TV16.V16; begin end; procedure TV16.V17; begin end;
procedure TV16.V18; begin end;
procedure TQ.dep_004CFEDC; begin end;
procedure TQ.dep_004CFEE0; begin end;
function T4.dep_00710070: TQ; begin Result := nil; end;
function T2B8.dep_004C9D90: Integer; begin Result := 0; end;
function T2B8.dep_004C9D70(I: Integer): TObject; begin Result := nil; end;
constructor TC00848A44.dep_0084929C; begin end;
procedure TC00848A44.dep_00849518(O: TObject); begin end;
function TC00848A44.dep_00425DDC: Integer; begin Result := 0; end;
function TC00848A44.dep_00849500(O: TObject): Boolean; begin Result := False; end;
function TC00848A44.dep_00849334(I: Integer): TY; begin Result := nil; end;
procedure TC00848A44.dep_00425D38; begin end;
procedure TC00848A44.dep_0076FF2C; begin end;
function TC00848A44.dep_0076F918(A, B: Integer; C: Integer; D: T2B8): TZ; begin Result := nil; end;
procedure TC00848A44.dep_0076F828(Z: TZ; Y: TY); begin end;
function TF0.dep_0075E0F4: Integer; begin Result := 0; end;
function TF0.dep_0075DF14(I: Integer): TObject; begin Result := nil; end;
function TC007C3160.dep_007C73D0: TObject; begin Result := nil; end;
procedure T12C.dep_0089E558(O: TObject); begin end;
function T12C.dep_0089E560: TZ; begin Result := nil; end;
function TX.dep_007406D0: TC00848A44; begin Result := nil; end;
procedure TX.dep_00742010(Sender: TObject); begin end;
procedure TX.sub_00741C90;
var X: TC007C3160; Z: TZ; Y: TY; Changed: Boolean; V: TC00848A44;
  L: TC00848A44; I: Integer; W: TObject;
begin
  F128 := True;
  if (F4 <> nil) and (F4.dep_00710070 <> nil) and (dep_007406D0 <> nil) and not F118 and
    ((F124 <= 0) or (F119 = 4)) then begin
    F4.dep_00710070.dep_004CFEDC;
    if F190 then begin
      if FF0.dep_0075E0F4 > 0 then begin
        L := TC00848A44.dep_0084929C;
        for I := 0 to FF0.dep_0075E0F4 - 1 do begin
          if FF0.dep_0075DF14(I) is TC007AF5E8 then
            L.dep_00849518(TC007AF5E8(FF0.dep_0075DF14(I)).FCC)
          else if FF0.dep_0075DF14(I) is TC007C3160 then begin
            X := TC007C3160(FF0.dep_0075DF14(I));
            if X.dep_007C73D0 <> nil then L.dep_00849518(X.dep_007C73D0);
          end;
        end;
        Changed := False;
        if L.dep_00425DDC = FF4.dep_00425DDC then begin
          for I := 0 to L.dep_00425DDC - 1 do
            if not L.dep_00849500(FF4.dep_00849334(I)) then begin
              Changed := True;
              Break;
            end;
        end else
          Changed := True;
        if Changed then begin
          V := dep_007406D0;
          FF4.V2(L);
          F12C.V18;
          for I := V.F2B8.dep_004C9D90 - 1 downto 0 do begin
            W := V.F2B8.dep_004C9D70(I);
            if W is TC0057D4EC then begin
              TC0057D4EC(W).V14(False);
              TC0057D4EC(W).FC := nil;
              TC0057D4EC(W).F174 := '';
              F12C.dep_0089E558(W);
            end;
          end;
          for I := 0 to FF4.dep_00425DDC - 1 do begin
            Y := FF4.dep_00849334(I);
            if Y.F19 then begin
              Z := F12C.dep_0089E560;
              if Z = nil then Z := V.dep_0076F918(0, 0, 0, V.F2B8);
              V.dep_0076F828(Z, Y);
              Z.F298 := dep_00742010;
              Z.V14(True);
              Z.FC := Y;
            end;
          end;
        end;
        L.Destroy;
      end else begin
        FF4.dep_00425D38;
        L := dep_007406D0;
        for I := L.F2B8.dep_004C9D90 - 1 downto 0 do begin
          W := L.F2B8.dep_004C9D70(I);
          if W is TC0057D4EC then begin
            TC0057D4EC(W).V14(False);
            TC0057D4EC(W).FC := nil;
            TC0057D4EC(W).F174 := '';
          end;
        end;
      end;
    end;
    if F124 = 0 then begin
      if F128 then dep_007406D0.dep_0076FF2C;
      F128 := False;
    end;
    F4.dep_00710070.dep_004CFEE0;
  end;
end;
end.
