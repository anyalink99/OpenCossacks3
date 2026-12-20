unit XLanManager;
{$I oc3.inc}

{ LAN manager (native unit XLanManager, VA $736A14..$7371B0): game start handshake on top of TXLan.
  Kinds: 1200 ($4B0) game actions (queued under the critical section, VMT slot 19), $456/$457 first ready
  phase, $460/$461 second ready phase. TXLanManager VMT $736988 (InstanceSize $F0), slots 16..19 added here. }

interface

uses
  Classes, SysUtils, SyncObjs, XLan, XRecordPackage;

type
  { client info with the ready state, InstanceSize $20 }
  TXLanClientInfo = class(TXLanClientInfoBase)
  public
    FField1C: Byte;          { 1C }
    FReadyState: Byte;       { 1D }
    procedure Sub_005B4D28(P: TXPackage); override;                { 0x736A28 }
    procedure Sub_005B4D70(P: TXPackage); override;                { 0x736A58 }
    procedure Sub_005B4DB8; override;                              { 0x736A14 }
  end;

  TXLanManager = class(TXLan)
  public
    FField0329: Byte;               { E8 handshake state: 0 idle, 1 phase 1, 2 phase 2, 3 started }
    FField0327: TCriticalSection;   { EC }
  public
    constructor Create(AOwner: TObject); override;                  { 0x736A88 }
    destructor Destroy; override;                                   { 0x736AD8 }
    procedure Sub_005BA600(AClient: TObject); override;
    procedure Sub_005BA670(AClient: TObject); override;
    procedure Sub_005BA718(AClient: TObject); override;
    procedure Sub_005BA784(AClient: TObject); override;
    procedure Sub_005BA6E4(AClient: TObject; P: TXPackage); override;
    procedure Sub_005BAD70; override;
    function Sub_005BAEE4: TXLanClientInfoBase; override;
    procedure Sub_007370E4; virtual;                                { 16 }
    procedure Sub_007370E8; virtual;                                { 17 }
    procedure Sub_007370EC(AClient: TObject); virtual;              { 18 }
    procedure Sub_00736BE4(P: TObject); virtual;                    { 19 queue a game package }

    { the TXLanManager bodies of the overridden slots (callable as "inherited" by descendants) }
    function Sub_00736B08: TXLanClientInfo;
    procedure Sub_00736B0C(AClient: TObject);
    procedure Sub_00736B14(AClient: TObject);
    procedure Sub_00736BAC(AClient: TObject);
    procedure Sub_00736BB4(AClient: TObject);
    procedure Sub_00736BEC(AClient: TObject; P: TXPackage);
    procedure Sub_00736EE4;
    procedure Sub_00736F54;
    procedure Sub_00736FC4;
    procedure Sub_00737034;
    procedure Sub_007370B0;
    function Sub_007370F0: TXLanClientInfoBase;
    procedure Sub_00737100(P: TXPackage);
    procedure Sub_00737134(P: TXPackage);
  end;

implementation

uses debug;

{ TXLanClientInfo }

procedure TXLanClientInfo.Sub_005B4D28(P: TXPackage);
begin
  inherited Sub_005B4D28(P);
  P.Sub_005B3E84(FField1C, 1);
  P.Sub_005B3E84(FReadyState, 1);
end;

procedure TXLanClientInfo.Sub_005B4D70(P: TXPackage);
begin
  inherited Sub_005B4D70(P);
  P.Sub_005B4620(FField1C, 1);
  P.Sub_005B4620(FReadyState, 1);
end;

procedure TXLanClientInfo.Sub_005B4DB8;
begin
  inherited Sub_005B4DB8;
  FReadyState := 0;
  FField1C := 0;
end;

{ TXLanManager }

constructor TXLanManager.Create(AOwner: TObject);
begin
  FField0327 := TCriticalSection.Create;
  inherited Create(AOwner);
end;

destructor TXLanManager.Destroy;
begin
  inherited Destroy;
  FField0327.Free;
end;

function TXLanManager.Sub_00736B08: TXLanClientInfo;
begin
  Result := TXLanClientInfo(FField0517);
end;

procedure TXLanManager.Sub_00736B0C(AClient: TObject);
begin
  inherited Sub_005BA600(AClient);
end;

procedure TXLanManager.Sub_00736B14(AClient: TObject);
begin
  if AClient <> Sub_00736B08 then
    debug.Sub_008CE8D0('DoLanClientDisconnect need restore player to cmPC');
  inherited Sub_005BA670(AClient);
end;

procedure TXLanManager.Sub_00736BAC(AClient: TObject);
begin
  inherited Sub_005BA718(AClient);
end;

procedure TXLanManager.Sub_00736BB4(AClient: TObject);
begin
  Sub_00736B08.Sub_005B4DB8;
  FServerInfo.Sub_005B4EE0;
  FField0329 := 0;
  inherited Sub_005BA784(AClient);
end;

procedure TXLanManager.Sub_00736BE4(P: TObject);
begin
  XRecordPackage.Sub_005B3D2C(TXPackage(P));
end;

function AllReady(Self: TXLanManager; State: Byte): Boolean;
var
  I: Integer;
begin
  Result := True;
  for I := 0 to Self.Sub_005BAB34 - 1 do
    if TXLanClientInfo(Self.Sub_005BAAE0(I)).FReadyState <> State then
    begin
      Result := False;
      Break;
    end;
end;

procedure SendKind(Self: TXLanManager; Kind: Integer);
var
  M: TXPackageWriter;
begin
  M := nil;
  try
    M := XRecordPackage.Sub_005B3D08;
    M.Sub_005B4544(Kind);
    Self.Sub_005BA5C8(M, nil, True);
  finally
    XRecordPackage.Sub_005B3D2C(M);
  end;
end;

procedure TXLanManager.Sub_00736BEC(AClient: TObject; P: TXPackage);
var
  M: TXPackageWriter;
  A: TXLanClientInfo;
begin
  A := TXLanClientInfo(AClient);
  M := nil;
  if P.Sub_005B3DE8 = $4B0 then
  begin
    if (Sub_00736B08.FID <> A.FID) and (P.Sub_005B3E30 > 0) then
    begin
      FField0327.Acquire;
      try
        M := XRecordPackage.Sub_005B3D08;
        M.Sub_005B48D8(P);
        Sub_00736BE4(M);
      finally
        FField0327.Release;
      end;
    end;
  end
  else if P.Sub_005B3DE8 = $456 then
  begin
    if (FField0329 = 1) and (A.FReadyState in [0..1]) then
    begin
      A.FReadyState := 1;
      if FMode in [2..3] then
        if AllReady(Self, 1) then SendKind(Self, $457);
    end;
  end
  else if P.Sub_005B3DE8 = $457 then
  begin
    if FField0329 = 1 then
    begin
      FField0329 := 2;
      Sub_007370E8;
    end;
  end
  else if P.Sub_005B3DE8 = $460 then
  begin
    if (FField0329 = 2) and (A.FReadyState in [1..2]) then
    begin
      A.FReadyState := 2;
      if FMode in [2..3] then
      begin
        if AllReady(Self, 2) then
          SendKind(Self, $461)
        else if Sub_00736B08.FID <> A.FID then
          Sub_007370EC(A);
      end
      else if Sub_00736B08.FID <> A.FID then
        Sub_007370EC(A);
    end;
  end
  else if P.Sub_005B3DE8 = $461 then
  begin
    if FField0329 = 2 then
    begin
      FField0329 := 3;
      Sub_007370E4;
    end;
  end;
  inherited Sub_005BA6E4(AClient, P);
end;

procedure TXLanManager.Sub_00736EE4;
var
  O: TXPackageWriter;
begin
  if FField0329 = 1 then
  begin
    O := XRecordPackage.Sub_005B3D08;
    try
      Sub_00736B08.FReadyState := 1;
      O.Sub_005B4544($456);
      Sub_005BA5C8(O, nil, True);
    finally
      XRecordPackage.Sub_005B3D2C(O);
    end;
  end;
end;

procedure TXLanManager.Sub_00736F54;
var
  O: TXPackageWriter;
begin
  if FField0329 = 2 then
  begin
    O := XRecordPackage.Sub_005B3D08;
    try
      Sub_00736B08.FReadyState := 2;
      O.Sub_005B4544($460);
      Sub_005BA5C8(O, nil, True);
    finally
      XRecordPackage.Sub_005B3D2C(O);
    end;
  end;
end;

procedure TXLanManager.Sub_00736FC4;
var
  O: TXPackageWriter;
begin
  if FField0329 = 2 then
  begin
    O := XRecordPackage.Sub_005B3D08;
    try
      Sub_00736B08.FReadyState := 2;
      O.Sub_005B4544($461);
      Sub_005BA5C8(O, nil, True);
    finally
      XRecordPackage.Sub_005B3D2C(O);
    end;
  end;
end;

procedure TXLanManager.Sub_00737034;
var
  O: TXPackageWriter;
begin
  if (FField0329 = 1) or (FField0329 = 2) then
  begin
    O := XRecordPackage.Sub_005B3D08;
    try
      FField0329 := 2;
      Sub_00736B08.FReadyState := 2;
      O.Sub_005B4544($461);
      Sub_005BA5C8(O, nil, True);
    finally
      XRecordPackage.Sub_005B3D2C(O);
    end;
  end;
end;

procedure TXLanManager.Sub_007370B0;
begin
  inherited Sub_005BAD70;
  FField0329 := 1;
  Sub_00736B08.Sub_005B4DB8;
  if FMode in [2, 3] then Sub_00736B08.FField1C := 1;
end;

function TXLanManager.Sub_007370F0: TXLanClientInfoBase;
begin
  Result := TXLanClientInfo.Create;
end;

procedure TXLanManager.Sub_00737100(P: TXPackage);
begin
  if P.Sub_005B3E30 <= 0 then Exit;
  if FMode = 1 then
    Sub_005BADD0(P)
  else
    Sub_005BA5C8(P, nil, False);
end;

procedure TXLanManager.Sub_00737134(P: TXPackage);
begin
  if P.Sub_005B3E30 <= 0 then Exit;
  if FMode = 1 then
    Sub_005BADFC(P)
  else
    Sub_005BA5E4(P, nil, False);
end;

procedure TXLanManager.Sub_007370E4;
begin
end;

procedure TXLanManager.Sub_007370E8;
begin
end;

procedure TXLanManager.Sub_007370EC(AClient: TObject);
begin
end;

{ slot overrides }

procedure TXLanManager.Sub_005BA600(AClient: TObject); begin Sub_00736B0C(AClient); end;
procedure TXLanManager.Sub_005BA670(AClient: TObject); begin Sub_00736B14(AClient); end;
procedure TXLanManager.Sub_005BA718(AClient: TObject); begin Sub_00736BAC(AClient); end;
procedure TXLanManager.Sub_005BA784(AClient: TObject); begin Sub_00736BB4(AClient); end;
procedure TXLanManager.Sub_005BA6E4(AClient: TObject; P: TXPackage); begin Sub_00736BEC(AClient, P); end;
procedure TXLanManager.Sub_005BAD70; begin Sub_007370B0; end;
function TXLanManager.Sub_005BAEE4: TXLanClientInfoBase; begin Result := Sub_007370F0; end;

end.
