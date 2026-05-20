object QuoteDetailForm: TQuoteDetailForm
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMaximize]
  BorderStyle = bsSizeable
  Caption = 'Quote editor'
  ClientHeight = 640
  ClientWidth = 860
  Color = 15921906
  Constraints.MinHeight = 500
  Constraints.MinWidth = 700
  DoubleBuffered = True
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnResize = FormResize
  PixelsPerInch = 96
  TextHeight = 15
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 860
    Height = 370
    Align = alTop
    BevelOuter = bvNone
    ParentBackground = False
    Color = 15921906
    TabOrder = 0
    object GroupHeader: TGroupBox
      Left = 8
      Top = 4
      Width = 844
      Height = 196
      Anchors = [akLeft, akTop, akRight]
      Caption = ' Quote, site and tax '
      Color = clWhite
      ParentBackground = False
      ParentFont = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      TabOrder = 0
      object lblQuoteId: TLabel
        Left = 16
        Top = 22
        Width = 55
        Height = 15
        Caption = 'Quote ID:'
      end
      object lblCustomerCap: TLabel
        Left = 16
        Top = 46
        Width = 58
        Height = 15
        Caption = 'Customer:'
      end
      object cmbCustomer: TComboBox
        Left = 88
        Top = 42
        Width = 209
        Height = 23
        Style = csDropDownList
        TabOrder = 8
      end
      object lblReferenceCap: TLabel
        Left = 16
        Top = 68
        Width = 60
        Height = 15
        Caption = 'Reference:'
      end
      object lblStatusCap: TLabel
        Left = 16
        Top = 96
        Width = 39
        Height = 15
        Caption = 'Status:'
      end
      object lblTaxCap: TLabel
        Left = 16
        Top = 124
        Width = 63
        Height = 15
        Caption = 'Tax rate %:'
      end
      object lblValidCap: TLabel
        Left = 240
        Top = 124
        Width = 57
        Height = 15
        Caption = 'Valid until:'
      end
      object lblSiteNameCap: TLabel
        Left = 16
        Top = 156
        Width = 52
        Height = 15
        Caption = 'Site / job:'
      end
      object lblNotesCap: TLabel
        Left = 416
        Top = 22
        Width = 37
        Height = 15
        Caption = 'Notes:'
      end
      object lblSiteAddrCap: TLabel
        Left = 416
        Top = 156
        Width = 50
        Height = 15
        Caption = 'Address:'
      end
      object edtReference: TEdit
        Left = 88
        Top = 65
        Width = 209
        Height = 23
        TabOrder = 0
      end
      object cmbStatus: TComboBox
        Left = 88
        Top = 93
        Width = 209
        Height = 23
        Style = csDropDownList
        ItemIndex = 0
        TabOrder = 1
        Text = 'Pending'
        Items.Strings = (
          'Pending'
          'Approved'
          'Rejected'
          'Completed')
      end
      object edtTaxRate: TEdit
        Left = 88
        Top = 121
        Width = 73
        Height = 23
        TabOrder = 2
        Text = '15'
      end
      object chkTaxExempt: TCheckBox
        Left = 172
        Top = 123
        Width = 97
        Height = 17
        Caption = 'Tax exempt'
        TabOrder = 3
      end
      object dtpValidUntil: TDateTimePicker
        Left = 304
        Top = 121
        Width = 100
        Height = 23
        Date = 45292.000000000000000000
        Time = 0.500000000000000000
        TabOrder = 4
        Kind = dtkDate
      end
      object edtSiteName: TEdit
        Left = 88
        Top = 153
        Width = 305
        Height = 23
        TabOrder = 5
      end
      object memoNotes: TMemo
        Left = 456
        Top = 19
        Width = 376
        Height = 128
        Anchors = [akLeft, akTop, akRight]
        ScrollBars = ssVertical
        TabOrder = 6
      end
      object memoSiteAddress: TMemo
        Left = 476
        Top = 153
        Width = 356
        Height = 33
        Anchors = [akLeft, akTop, akRight]
        ScrollBars = ssVertical
        TabOrder = 7
      end
    end
    object pnlProductRow: TPanel
      Left = 8
      Top = 204
      Width = 844
      Height = 32
      Anchors = [akLeft, akTop, akRight]
      BevelOuter = bvNone
      Color = 15921906
      ParentBackground = False
      TabOrder = 1
      object lblProductCap: TLabel
        Left = 0
        Top = 6
        Width = 49
        Height = 15
        Caption = 'Product:'
      end
      object lblQtyCap: TLabel
        Left = 400
        Top = 6
        Width = 22
        Height = 15
        Anchors = [akTop, akRight]
        Caption = 'Qty:'
      end
      object cmbProduct: TComboBox
        Left = 60
        Top = 2
        Width = 330
        Height = 23
        Style = csDropDownList
        Anchors = [akLeft, akTop, akRight]
        TabOrder = 0
      end
      object edtQty: TEdit
        Left = 430
        Top = 2
        Width = 49
        Height = 23
        Anchors = [akTop, akRight]
        TabOrder = 1
        Text = '1'
      end
      object btnAddFromProduct: TButton
        Left = 490
        Top = 0
        Width = 120
        Height = 26
        Anchors = [akTop, akRight]
        Caption = 'Add from product'
        TabOrder = 2
        OnClick = btnAddFromProductClick
      end
    end
    object pnlDiscRow: TPanel
      Left = 8
      Top = 240
      Width = 844
      Height = 32
      Anchors = [akLeft, akTop, akRight]
      BevelOuter = bvNone
      Color = 15921906
      ParentBackground = False
      TabOrder = 2
      object lblLineDiscCap: TLabel
        Left = 0
        Top = 6
        Width = 99
        Height = 15
        Caption = 'Line discount %:'
      end
      object edtLineDiscPct: TEdit
        Left = 108
        Top = 2
        Width = 49
        Height = 23
        TabOrder = 0
        Text = '0'
      end
      object btnApplyLineDisc: TButton
        Left = 168
        Top = 0
        Width = 120
        Height = 26
        Caption = 'Apply to selected'
        TabOrder = 1
        OnClick = btnApplyLineDiscClick
      end
    end
    object grpManual: TGroupBox
      Left = 8
      Top = 276
      Width = 844
      Height = 86
      Anchors = [akLeft, akTop, akRight]
      Caption = ' Add manual line '
      Color = clWhite
      ParentBackground = False
      ParentFont = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      TabOrder = 3
      object lblManType: TLabel
        Left = 16
        Top = 28
        Width = 32
        Height = 15
        Caption = 'Type:'
      end
      object lblManDesc: TLabel
        Left = 168
        Top = 28
        Width = 67
        Height = 15
        Caption = 'Description:'
      end
      object lblManQty: TLabel
        Left = 432
        Top = 28
        Width = 22
        Height = 15
        Caption = 'Qty:'
      end
      object lblManPrice: TLabel
        Left = 520
        Top = 28
        Width = 31
        Height = 15
        Caption = 'Price:'
      end
      object cmbManualKind: TComboBox
        Left = 56
        Top = 24
        Width = 97
        Height = 23
        Style = csDropDownList
        ItemIndex = 0
        TabOrder = 0
        Text = 'Product'
        Items.Strings = (
          'Product'
          'Service'
          'Freight'
          'Discount')
      end
      object edtManualDesc: TEdit
        Left = 240
        Top = 24
        Width = 180
        Height = 23
        TabOrder = 1
      end
      object edtManualQty: TEdit
        Left = 462
        Top = 24
        Width = 45
        Height = 23
        TabOrder = 2
        Text = '1'
      end
      object edtManualPrice: TEdit
        Left = 558
        Top = 24
        Width = 81
        Height = 23
        TabOrder = 3
        Text = '0'
      end
      object chkManualTaxable: TCheckBox
        Left = 652
        Top = 26
        Width = 70
        Height = 17
        Caption = 'Taxable'
        Checked = True
        State = cbChecked
        TabOrder = 4
      end
      object btnAddManualLine: TButton
        Left = 652
        Top = 52
        Width = 92
        Height = 26
        Caption = 'Add line'
        TabOrder = 5
        OnClick = btnAddManualLineClick
      end
    end
  end
  object lvLines: TListView
    Left = 0
    Top = 370
    Width = 860
    Height = 206
    Align = alClient
    BorderStyle = bsSingle
    Color = clWhite
    Columns = <
      item
        Caption = 'Type'
        Width = 70
      end
      item
        Caption = 'Description'
        Width = 200
      end
      item
        Caption = 'Qty'
        Width = 40
      end
      item
        Caption = 'Unit'
        Width = 75
      end
      item
        Caption = 'Disc %'
        Width = 50
      end
      item
        Caption = 'Tax'
        Width = 40
      end
      item
        Caption = 'Opening'
        Width = 100
      end
      item
        Caption = 'Line total'
        Width = 100
      end>
    DoubleBuffered = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    GridLines = True
    HideSelection = False
    ReadOnly = True
    RowSelect = True
    TabOrder = 1
    ViewStyle = vsReport
  end
  object PanelBottom: TPanel
    Left = 0
    Top = 576
    Width = 860
    Height = 64
    Align = alBottom
    BevelOuter = bvNone
    Color = 16316664
    ParentBackground = False
    TabOrder = 2
    object lblSubCap: TLabel
      Left = 8
      Top = 6
      Width = 52
      Height = 15
      Caption = 'Subtotal:'
    end
    object lblSubVal: TLabel
      Left = 72
      Top = 6
      Width = 4
      Height = 15
    end
    object lblTaxAmtCap: TLabel
      Left = 200
      Top = 6
      Width = 25
      Height = 15
      Caption = 'Tax:'
    end
    object lblTaxVal: TLabel
      Left = 240
      Top = 6
      Width = 4
      Height = 15
    end
    object lblGrandCap: TLabel
      Left = 360
      Top = 6
      Width = 71
      Height = 15
      Caption = 'Grand total:'
    end
    object lblGrandTotal: TLabel
      Left = 440
      Top = 6
      Width = 4
      Height = 15
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object btnRemoveLine: TButton
      Left = 8
      Top = 32
      Width = 120
      Height = 26
      Caption = 'Remove line'
      TabOrder = 0
      OnClick = btnRemoveLineClick
    end
    object btnOK: TButton
      Left = 672
      Top = 32
      Width = 80
      Height = 26
      Anchors = [akTop, akRight]
      Caption = 'OK'
      Default = True
      ModalResult = 1
      TabOrder = 1
      OnClick = btnOKClick
    end
    object btnCancel: TButton
      Left = 760
      Top = 32
      Width = 80
      Height = 26
      Anchors = [akTop, akRight]
      Cancel = True
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 2
      OnClick = btnCancelClick
    end
  end
end
