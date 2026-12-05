unit XLanManager;

{ Classes of the native unit XLanManager declared by the thirtieth class witness route (class-metadata-witness-30, META18).
  The LAN manager's client record of the native unit XLanManager (IDR segment _Unit321; unit name from the segment's
  TypeInfo records, Q-META12-1): two descriptive byte fields after the manager's installed routines.
  Only the layout is described: the methods stay native. }

interface

uses XLan;

type
  TXLanClientInfo = class(TXLanClientInfoBase)
  private
    FIsServer: Boolean;                          { 1C }
    FStartStage: Byte;                           { 1D }
  end;

implementation

end.
