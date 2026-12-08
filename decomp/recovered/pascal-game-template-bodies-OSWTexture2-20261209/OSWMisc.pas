unit OSWMisc;

{ OSWTexture revision companion: the OSW fork of GLScene's GLMisc (RTTI unit name OSWMisc), only the update-able
  object base class of the texture images. TOSWUpdateAbleObject (VMT 0x890110, size 0x18, parent TPersistent) as
  GLScene's TGLUpdateAbleObject (owner decision B3; the accepted svn-2003-12-31-GLScene layer installs its constructor
  0x890780 and NotifyChange 0x8907BC, the VMT's slots 3 and 4): FOwner 04, FUpdating 08, FOnNotifyChange 10. The
  methods are declared for the VMT shape only; this layer does not call them. }

interface

uses
  Classes;

type
  TOSWUpdateAbleObject = class(TPersistent)
  private
    FOwner: TPersistent;
    FUpdating: Integer;
    FOnNotifyChange: TNotifyEvent;
  public
    constructor Create(AOwner: TPersistent); virtual;
    procedure NotifyChange(Sender: TObject); virtual;
  end;

implementation

constructor TOSWUpdateAbleObject.Create(AOwner: TPersistent);
begin
end;

procedure TOSWUpdateAbleObject.NotifyChange(Sender: TObject);
begin
end;

end.
