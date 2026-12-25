unit TntStdCtrls;

interface

uses
  Classes, Controls, StdCtrls, TntClasses;

type
  TTntCustomEdit = class(TCustomEdit)
  private
    FPad20C: array[0..3] of Byte;
  end;

  TTntEdit = class(TTntCustomEdit)
  private
    function GetText: WideString; // @00754950
    procedure SetText(const Value: WideString); // @00754964
  public
    property Font;
    property Text: WideString read GetText write SetText;
    property OnChange;
  published
    property OnKeyPress;
  end;

  TTntCustomComboBox = class(TCustomComboBox)
  private
    FPad298: array[0..23] of Byte; // +298
  protected
    procedure VirtualSlot71; virtual; // @00756020
    procedure VirtualSlot72; virtual; // @00756184
  public
    constructor Create(AOwner: TComponent); override; // @00755DCC
    procedure AddItem(const Item: WideString; AObject: TObject); reintroduce; virtual; // @00756204
  end;

  TTntComboBox = class(TTntCustomComboBox)
  private
    function GetItems: TTntStrings; // @0075617C
    function GetText: WideString; // @00756194
    procedure SetText(const Value: WideString); // @007561A8
  public
    property Font;
    property Items: TTntStrings read GetItems;
    property Style;
    property Text: WideString read GetText write SetText;
    property OnChange;
  end;

  TTntCustomListBox = class(TCustomListBox)
  private
    FItems: TTntStrings; // +280
    FPad284: array[0..23] of Byte; // +284
  public
    property Items: TTntStrings read FItems;
  end;

  TTntListBox = class(TTntCustomListBox)
  published
    property OnClick;
    property OnDblClick;
  end;

  TTntCustomLabel = class(TCustomLabel)
  end;

  TTntLabel = class(TTntCustomLabel)
  private
    procedure SetCaption(const Value: WideString); // @0075738C
  public
    property Alignment;
    property AutoSize;
    property Caption: WideString write SetCaption;
    property Font;
  end;

  TTntButton = class(TButton)
  private
    procedure SetCaption(const Value: WideString); // @00757594
  public
    property Caption: WideString write SetCaption;
  end;

implementation

function TTntEdit.GetText: WideString; {@00754950}
begin
end;

procedure TTntEdit.SetText(const Value: WideString); {@00754964}
begin
end;

procedure TTntCustomComboBox.VirtualSlot71; {@00756020}
begin
end;

procedure TTntCustomComboBox.VirtualSlot72; {@00756184}
begin
end;

constructor TTntCustomComboBox.Create(AOwner: TComponent); {@00755DCC}
begin
end;

procedure TTntCustomComboBox.AddItem(const Item: WideString; AObject: TObject); {@00756204}
begin
end;

function TTntComboBox.GetItems: TTntStrings; {@0075617C}
begin
end;

function TTntComboBox.GetText: WideString; {@00756194}
begin
end;

procedure TTntComboBox.SetText(const Value: WideString); {@007561A8}
begin
end;

procedure TTntLabel.SetCaption(const Value: WideString); {@0075738C}
begin
end;

procedure TTntButton.SetCaption(const Value: WideString); {@00757594}
begin
end;

end.
