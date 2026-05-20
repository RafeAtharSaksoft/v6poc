object CustomerDetailForm: TCustomerDetailForm
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Customer'
  ClientHeight = 485
  ClientWidth = 520
  Color = 15921906
  DoubleBuffered = True
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object lblCustomerID: TLabel
    Left = 16
    Top = 16
    Width = 96
    Height = 13
    Caption = 'Customer ID: (New)'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = $002C5282
    Font.Height = -13
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 444
    Width = 520
    Height = 41
    Align = alBottom
    BevelOuter = bvNone
    Color = 16316664
    ParentBackground = False
    TabOrder = 0
    object btnOK: TButton
      Left = 352
      Top = 8
      Width = 75
      Height = 25
      Caption = 'OK'
      Default = True
      TabOrder = 0
      OnClick = btnOKClick
    end
    object btnCancel: TButton
      Left = 433
      Top = 8
      Width = 75
      Height = 25
      Cancel = True
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
    end
  end
  object GroupBox1: TGroupBox
    Left = 16
    Top = 40
    Width = 488
    Height = 265
    Caption = ' Contact information '
    Color = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 1
    object Label1: TLabel
      Left = 16
      Top = 28
      Width = 31
      Height = 13
      Caption = 'Name:'
    end
    object Label2: TLabel
      Left = 16
      Top = 55
      Width = 28
      Height = 13
      Caption = 'Email:'
    end
    object Label3: TLabel
      Left = 16
      Top = 82
      Width = 34
      Height = 13
      Caption = 'Phone:'
    end
    object Label4: TLabel
      Left = 16
      Top = 109
      Width = 42
      Height = 13
      Caption = 'Address:'
    end
    object Label5: TLabel
      Left = 16
      Top = 181
      Width = 23
      Height = 13
      Caption = 'City:'
    end
    object Label6: TLabel
      Left = 16
      Top = 208
      Width = 62
      Height = 13
      Caption = 'Postal Code:'
    end
    object Label7: TLabel
      Left = 16
      Top = 235
      Width = 43
      Height = 13
      Caption = 'Country:'
    end
    object edtName: TEdit
      Left = 96
      Top = 25
      Width = 369
      Height = 21
      TabOrder = 0
    end
    object edtEmail: TEdit
      Left = 96
      Top = 52
      Width = 369
      Height = 21
      TabOrder = 1
    end
    object edtPhone: TEdit
      Left = 96
      Top = 79
      Width = 200
      Height = 21
      TabOrder = 2
    end
    object memoAddress: TMemo
      Left = 96
      Top = 106
      Width = 369
      Height = 62
      TabOrder = 3
    end
    object edtCity: TEdit
      Left = 96
      Top = 178
      Width = 200
      Height = 21
      TabOrder = 4
    end
    object edtPostalCode: TEdit
      Left = 96
      Top = 205
      Width = 120
      Height = 21
      TabOrder = 5
    end
    object cmbCountry: TComboBox
      Left = 96
      Top = 232
      Width = 200
      Height = 21
      Style = csDropDownList
      TabOrder = 6
    end
  end
  object GroupBox2: TGroupBox
    Left = 16
    Top = 311
    Width = 488
    Height = 120
    Caption = ' Business information '
    Color = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 2
    object Label8: TLabel
      Left = 16
      Top = 28
      Width = 48
      Height = 13
      Caption = 'Company:'
    end
    object Label9: TLabel
      Left = 16
      Top = 55
      Width = 37
      Height = 13
      Caption = 'Tax ID:'
    end
    object edtCompany: TEdit
      Left = 96
      Top = 25
      Width = 369
      Height = 21
      TabOrder = 0
    end
    object edtTaxID: TEdit
      Left = 96
      Top = 52
      Width = 200
      Height = 21
      TabOrder = 1
    end
    object chkPreferredCustomer: TCheckBox
      Left = 96
      Top = 78
      Width = 150
      Height = 17
      Caption = 'Preferred Customer'
      TabOrder = 2
    end
    object chkTaxExempt: TCheckBox
      Left = 280
      Top = 78
      Width = 120
      Height = 17
      Caption = 'Tax exempt'
      TabOrder = 3
    end
  end
end
