unit NativeCallbacks;
{$O+}{$R-}{$Q-}{$B-}
interface
type
  TTextureNeededEvent = procedure(Sender: TObject; var Name: AnsiString) of object;
  TPictureNotifyEvent = procedure(Sender: TObject) of object;
  { Borrowed ABI views only. Never allocate/free/copy native owners with these. }
  TTextureView = class
  private
    FPadding: array[0..$43] of Byte;
  public
    OnTextureNeeded: TTextureNeededEvent; { Code +$48, Data +$4C }
    procedure DoOnTextureNeeded(Sender: TObject; var Name: AnsiString);
  end;
  TPictureView = class
  protected
    procedure Slot00; virtual; abstract;
    procedure Slot04; virtual; abstract;
    procedure Slot08; virtual; abstract;
    procedure Slot0C; virtual; abstract;
    procedure Slot10; virtual; abstract;
    procedure Slot14; virtual; abstract;
    procedure Slot18; virtual; abstract;
    procedure Slot1C; virtual; abstract;
    procedure Slot20; virtual; abstract;
    procedure Slot24; virtual; abstract;
    procedure Slot28; virtual; abstract;
    procedure Slot2C; virtual; abstract;
    procedure Slot30; virtual; abstract;
  public
    procedure Invalidate; virtual; abstract; { native VMT +$34, not dynamic }
    procedure PictureChanged(Sender: TObject);
  end;
function KeepTextureCallback: Pointer;
function KeepPictureCallback: Pointer;
implementation
procedure TTextureView.DoOnTextureNeeded(Sender: TObject; var Name: AnsiString);
begin
  if Assigned(OnTextureNeeded) then OnTextureNeeded(Sender, Name);
end;
procedure TPictureView.PictureChanged(Sender: TObject);
begin
  Invalidate;
end;
function KeepTextureCallback: Pointer;
var View: TTextureView; Callback: TTextureNeededEvent;
begin View:=nil; Callback:=View.DoOnTextureNeeded; Result:=TMethod(Callback).Code; end;
function KeepPictureCallback: Pointer;
var View: TPictureView; Callback: TPictureNotifyEvent;
begin View:=nil; Callback:=View.PictureChanged; Result:=TMethod(Callback).Code; end;
end.
