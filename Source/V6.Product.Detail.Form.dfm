object ProductDetailForm: TProductDetailForm
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Product Detail'
  ClientHeight = 520
  ClientWidth = 560
  Color = 15921906
  DoubleBuffered = True
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 15
  object lblProductID: TLabel
    Left = 16
    Top = 12
    Width = 100
    Height = 15
    Caption = 'Product ID: (New)'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = $002C5282
    Font.Height = -13
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object grpBasic: TGroupBox
    Left = 16
    Top = 36
    Width = 528
    Height = 180
    Caption = ' Product information '
    Color = clWhite
    ParentBackground = False
    TabOrder = 0
    object lblCode: TLabel
      Left = 16
      Top = 24
      Width = 70
      Height = 15
      Caption = 'Product code:'
    end
    object lblDesc: TLabel
      Left = 16
      Top = 52
      Width = 66
      Height = 15
      Caption = 'Description:'
    end
    object lblType: TLabel
      Left = 16
      Top = 80
      Width = 72
      Height = 15
      Caption = 'Product type:'
    end
    object lblPrice: TLabel
      Left = 16
      Top = 108
      Width = 57
      Height = 15
      Caption = 'Base price:'
    end
    object lblMaterial: TLabel
      Left = 280
      Top = 80
      Width = 50
      Height = 15
      Caption = 'Material:'
    end
    object lblColor: TLabel
      Left = 280
      Top = 108
      Width = 35
      Height = 15
      Caption = 'Color:'
    end
    object lblGlass: TLabel
      Left = 16
      Top = 140
      Width = 58
      Height = 15
      Caption = 'Glass type:'
    end
    object lblWeight: TLabel
      Left = 280
      Top = 140
      Width = 55
      Height = 15
      Caption = 'Weight kg:'
    end
    object edtCode: TEdit
      Left = 100
      Top = 21
      Width = 160
      Height = 23
      TabOrder = 0
    end
    object edtDescription: TEdit
      Left = 100
      Top = 49
      Width = 412
      Height = 23
      TabOrder = 1
    end
    object cmbType: TComboBox
      Left = 100
      Top = 77
      Width = 160
      Height = 23
      Style = csDropDownList
      ItemIndex = 0
      TabOrder = 2
      Text = 'Window'
      Items.Strings = (
        'Window'
        'Door'
        'Accessory')
    end
    object edtPrice: TEdit
      Left = 100
      Top = 105
      Width = 120
      Height = 23
      TabOrder = 3
    end
    object cmbMaterial: TComboBox
      Left = 340
      Top = 77
      Width = 172
      Height = 23
      Style = csDropDownList
      ItemIndex = 0
      TabOrder = 4
      Text = 'Aluminium'
      Items.Strings = (
        'Aluminium'
        'Timber'
        'uPVC'
        'Composite'
        'Steel')
    end
    object edtColor: TEdit
      Left = 340
      Top = 105
      Width = 172
      Height = 23
      TabOrder = 5
      Text = 'White'
    end
    object cmbGlass: TComboBox
      Left = 100
      Top = 137
      Width = 160
      Height = 23
      Style = csDropDownList
      ItemIndex = 1
      TabOrder = 6
      Text = 'Double glazed'
      Items.Strings = (
        'Single glazed'
        'Double glazed'
        'Triple glazed'
        'Laminated'
        'Toughened'
        'None')
    end
    object edtWeight: TEdit
      Left = 340
      Top = 137
      Width = 80
      Height = 23
      TabOrder = 7
      Text = '0'
    end
  end
  object grpDimensions: TGroupBox
    Left = 16
    Top = 224
    Width = 260
    Height = 100
    Caption = ' Dimensions (mm) '
    Color = clWhite
    ParentBackground = False
    TabOrder = 1
    object lblWidth: TLabel
      Left = 16
      Top = 28
      Width = 37
      Height = 15
      Caption = 'Width:'
    end
    object lblHeight: TLabel
      Left = 16
      Top = 60
      Width = 40
      Height = 15
      Caption = 'Height:'
    end
    object lblAreaVal: TLabel
      Left = 180
      Top = 28
      Width = 4
      Height = 15
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 5592405
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object edtWidth: TEdit
      Left = 72
      Top = 25
      Width = 90
      Height = 23
      TabOrder = 0
    end
    object edtHeight: TEdit
      Left = 72
      Top = 57
      Width = 90
      Height = 23
      TabOrder = 1
    end
  end
  object grpStock: TGroupBox
    Left = 284
    Top = 224
    Width = 260
    Height = 100
    Caption = ' Stock and supply '
    Color = clWhite
    ParentBackground = False
    TabOrder = 2
    object lblStock: TLabel
      Left = 16
      Top = 28
      Width = 52
      Height = 15
      Caption = 'In stock:'
    end
    object lblMinOrd: TLabel
      Left = 16
      Top = 60
      Width = 55
      Height = 15
      Caption = 'Min order:'
    end
    object lblLead: TLabel
      Left = 140
      Top = 28
      Width = 55
      Height = 15
      Caption = 'Lead days:'
    end
    object edtStock: TEdit
      Left = 76
      Top = 25
      Width = 50
      Height = 23
      TabOrder = 0
    end
    object edtMinOrder: TEdit
      Left = 76
      Top = 57
      Width = 50
      Height = 23
      TabOrder = 1
    end
    object edtLeadDays: TEdit
      Left = 200
      Top = 25
      Width = 50
      Height = 23
      TabOrder = 2
    end
    object chkActive: TCheckBox
      Left = 140
      Top = 59
      Width = 80
      Height = 17
      Caption = 'Active'
      Checked = True
      State = cbChecked
      TabOrder = 3
    end
  end
  object grpSupplier: TGroupBox
    Left = 16
    Top = 332
    Width = 528
    Height = 100
    Caption = ' Supplier and notes '
    Color = clWhite
    ParentBackground = False
    TabOrder = 3
    object lblSupplier: TLabel
      Left = 16
      Top = 28
      Width = 49
      Height = 15
      Caption = 'Supplier:'
    end
    object lblNotes: TLabel
      Left = 16
      Top = 60
      Width = 37
      Height = 15
      Caption = 'Notes:'
    end
    object edtSupplier: TEdit
      Left = 76
      Top = 25
      Width = 436
      Height = 23
      TabOrder = 0
    end
    object edtNotes: TEdit
      Left = 76
      Top = 57
      Width = 436
      Height = 23
      TabOrder = 1
    end
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 479
    Width = 560
    Height = 41
    Align = alBottom
    BevelOuter = bvNone
    Color = 16316664
    ParentBackground = False
    TabOrder = 4
    object lblStockStatus: TLabel
      Left = 16
      Top = 12
      Width = 4
      Height = 15
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 5592405
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsItalic]
      ParentFont = False
    end
    object btnOK: TButton
      Left = 392
      Top = 8
      Width = 75
      Height = 26
      Caption = 'OK'
      Default = True
      TabOrder = 0
      OnClick = btnOKClick
    end
    object btnCancel: TButton
      Left = 473
      Top = 8
      Width = 75
      Height = 26
      Cancel = True
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
    end
  end
end
