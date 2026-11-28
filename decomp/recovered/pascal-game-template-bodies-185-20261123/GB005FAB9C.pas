unit GB005FAB9C;
interface
type
  TV140 = class(TObject)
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

    procedure V14(B: Integer); virtual;
  end;
  TV14 = class(TV140)
    procedure V14(B: Integer); override;
  end;
  TC00443050 = class(TObject)
    procedure dep_0048BB64(B: Integer);
  end;
  TC004644C8 = class(TObject)
    Pad: array[0..$23B-4] of Byte;
    F23C: TV14;
  end;
  TC004659940 = class(TObject)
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
procedure V23; virtual; 
procedure V24; virtual; 
procedure V25; virtual; 
procedure V26; virtual; 
procedure V27; virtual; 
procedure V28; virtual; 
procedure V29; virtual; 
procedure V30; virtual; 
procedure V31; virtual; 
procedure V32; virtual; 
procedure V33; virtual; 
procedure V34; virtual; 
procedure V35; virtual; 
procedure V36; virtual; 
procedure V37; virtual; 
procedure V38; virtual; 
procedure V39; virtual; 
procedure V40; virtual; 
procedure V41; virtual; 
procedure V42; virtual; 
procedure V43; virtual; 
procedure V44; virtual; 
procedure V45; virtual; 
procedure V46; virtual; 
procedure V47; virtual; 
procedure V48; virtual; 
procedure V49; virtual; 
procedure V50; virtual; 

    procedure V51(S: Integer); virtual;
  end;
  TC00465994 = class(TC004659940)
    procedure V51(S: Integer); override;
  end;
  TA = class(TObject)
    Pad: array[0..$307-4] of Byte;
    F308: TObject;
  end;
function dep_0040CAD0(I: Integer): Integer;
function sub_005FAB9C(A: TA; B: Integer): Integer; stdcall;
implementation
procedure TV140.V0; begin end; 
procedure TV140.V1; begin end; 
procedure TV140.V2; begin end; 
procedure TV140.V3; begin end; 
procedure TV140.V4; begin end; 
procedure TV140.V5; begin end; 
procedure TV140.V6; begin end; 
procedure TV140.V7; begin end; 
procedure TV140.V8; begin end; 
procedure TV140.V9; begin end; 
procedure TV140.V10; begin end; 
procedure TV140.V11; begin end; 
procedure TV140.V12; begin end; 
procedure TV140.V13; begin end; 

procedure TV140.V14(B: Integer); begin end;
procedure TV14.V14(B: Integer); begin end;
procedure TC004659940.V0; begin end; 
procedure TC004659940.V1; begin end; 
procedure TC004659940.V2; begin end; 
procedure TC004659940.V3; begin end; 
procedure TC004659940.V4; begin end; 
procedure TC004659940.V5; begin end; 
procedure TC004659940.V6; begin end; 
procedure TC004659940.V7; begin end; 
procedure TC004659940.V8; begin end; 
procedure TC004659940.V9; begin end; 
procedure TC004659940.V10; begin end; 
procedure TC004659940.V11; begin end; 
procedure TC004659940.V12; begin end; 
procedure TC004659940.V13; begin end; 
procedure TC004659940.V14; begin end; 
procedure TC004659940.V15; begin end; 
procedure TC004659940.V16; begin end; 
procedure TC004659940.V17; begin end; 
procedure TC004659940.V18; begin end; 
procedure TC004659940.V19; begin end; 
procedure TC004659940.V20; begin end; 
procedure TC004659940.V21; begin end; 
procedure TC004659940.V22; begin end; 
procedure TC004659940.V23; begin end; 
procedure TC004659940.V24; begin end; 
procedure TC004659940.V25; begin end; 
procedure TC004659940.V26; begin end; 
procedure TC004659940.V27; begin end; 
procedure TC004659940.V28; begin end; 
procedure TC004659940.V29; begin end; 
procedure TC004659940.V30; begin end; 
procedure TC004659940.V31; begin end; 
procedure TC004659940.V32; begin end; 
procedure TC004659940.V33; begin end; 
procedure TC004659940.V34; begin end; 
procedure TC004659940.V35; begin end; 
procedure TC004659940.V36; begin end; 
procedure TC004659940.V37; begin end; 
procedure TC004659940.V38; begin end; 
procedure TC004659940.V39; begin end; 
procedure TC004659940.V40; begin end; 
procedure TC004659940.V41; begin end; 
procedure TC004659940.V42; begin end; 
procedure TC004659940.V43; begin end; 
procedure TC004659940.V44; begin end; 
procedure TC004659940.V45; begin end; 
procedure TC004659940.V46; begin end; 
procedure TC004659940.V47; begin end; 
procedure TC004659940.V48; begin end; 
procedure TC004659940.V49; begin end; 
procedure TC004659940.V50; begin end; 

procedure TC004659940.V51(S: Integer); begin end;
procedure TC00465994.V51(S: Integer); begin end;
procedure TC00443050.dep_0048BB64(B: Integer); begin end;
function dep_0040CAD0(I: Integer): Integer; begin Result := 0; end;
function sub_005FAB9C(A: TA; B: Integer): Integer; stdcall;
var O: TObject;
begin
  Result := Result;  Result := Result;  Result := Result;  Result := Result;  Result := Result;
  O := A.F308;
  if (O <> nil) and (O is TC00443050) then
    TC00443050(O).dep_0048BB64(B)
  else
  begin
    O := A.F308;
    if (O <> nil) and (O is TC004644C8) then
      TC004644C8(O).F23C.V14(B)
    else
    begin
      O := A.F308;
      if (O <> nil) and (O is TC00465994) then
        TC00465994(O).V51(dep_0040CAD0(B))
      else
        Result := 0;
    end;
  end;
end;
end.
