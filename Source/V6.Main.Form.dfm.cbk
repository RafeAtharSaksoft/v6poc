object MainForm: TMainForm
  Left = 0
  Top = 0
  Caption = 'V6 POC - Window and Door Management'
  ClientHeight = 700
  ClientWidth = 1100
  Color = clAppWorkSpace
  Constraints.MinHeight = 480
  Constraints.MinWidth = 780
  DoubleBuffered = True
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnResize = FormResize
  TextHeight = 15
  object pnlNavBar: TPanel
    Left = 0
    Top = 0
    Width = 180
    Height = 677
    Align = alLeft
    BevelOuter = bvNone
    Color = 2899536
    ParentBackground = False
    TabOrder = 0
    object pnlNavHeader: TPanel
      Left = 0
      Top = 0
      Width = 180
      Height = 60
      Align = alTop
      BevelOuter = bvNone
      Color = 1713455
      ParentBackground = False
      TabOrder = 0
      object lblNavTitle: TLabel
        Left = 12
        Top = 6
        Width = 26
        Height = 30
        Caption = 'V6'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -21
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblNavVersion: TLabel
        Left = 12
        Top = 34
        Width = 69
        Height = 13
        Caption = 'POC v6.32.0.0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGray
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object btnCollapseNav: TButton
        Left = 148
        Top = 14
        Width = 26
        Height = 26
        Caption = '<'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = btnCollapseNavClick
      end
    end
    object pnlNavButtons: TPanel
      Left = 0
      Top = 60
      Width = 180
      Height = 617
      Align = alClient
      BevelOuter = bvNone
      Color = 2899536
      ParentBackground = False
      TabOrder = 1
      object lblNavSection1: TLabel
        Left = 12
        Top = 4
        Width = 56
        Height = 12
        Caption = 'WORKSPACE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 6320256
        Font.Height = -10
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object lblNavSection2: TLabel
        Left = 12
        Top = 168
        Width = 22
        Height = 12
        Caption = 'DATA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 6320256
        Font.Height = -10
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object lblNavSection3: TLabel
        Left = 12
        Top = 336
        Width = 31
        Height = 12
        Caption = 'TOOLS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 6320256
        Font.Height = -10
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object btnNavCustomers: TButton
        Left = 4
        Top = 184
        Width = 172
        Height = 34
        Caption = '  Customers'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = btnNavCustomersClick
      end
      object btnNavQuotes: TButton
        Left = 4
        Top = 58
        Width = 172
        Height = 34
        Caption = '  Quotes'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = btnNavQuotesClick
      end
      object btnNavOrders: TButton
        Left = 4
        Top = 96
        Width = 172
        Height = 34
        Caption = '  Orders'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = btnNavOrdersClick
      end
      object btnNavProducts: TButton
        Left = 4
        Top = 134
        Width = 172
        Height = 34
        Caption = '  Products'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        OnClick = btnNavProductsClick
      end
      object btnNavReports: TButton
        Left = 4
        Top = 222
        Width = 172
        Height = 34
        Caption = '  Reports'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 4
        OnClick = btnNavReportsClick
      end
      object btnNavActivity: TButton
        Left = 4
        Top = 260
        Width = 172
        Height = 34
        Caption = '  Activity Log'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 6
        OnClick = btnNavActivityClick
      end
      object btnNavSettings: TButton
        Left = 4
        Top = 352
        Width = 172
        Height = 34
        Caption = '  Settings'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 5
        OnClick = btnNavSettingsClick
      end
    end
  end
  object pnlWorkArea: TPanel
    Left = 180
    Top = 0
    Width = 920
    Height = 677
    Align = alClient
    BevelOuter = bvNone
    Color = 15790320
    ParentBackground = False
    TabOrder = 1
    object PageControl1: TPageControl
      Left = 0
      Top = 0
      Width = 920
      Height = 677
      ActivePage = tsQuotes
      Align = alClient
      Style = tsFlatButtons
      TabOrder = 0
      object tsQuotes: TTabSheet
        Caption = 'Quotes'
        ImageIndex = 1
        TabVisible = False
      end
      object tsOrders: TTabSheet
        Caption = 'Orders'
        ImageIndex = 2
        TabVisible = False
      end
      object tsProducts: TTabSheet
        Caption = 'Products'
        ImageIndex = 3
        TabVisible = False
      end
      object tsCustomers: TTabSheet
        Caption = 'Customers'
        ImageIndex = 4
        TabVisible = False
      end
      object tsReports: TTabSheet
        Caption = 'Reports'
        ImageIndex = 5
        TabVisible = False
      end
      object tsActivity: TTabSheet
        Caption = 'Activity'
        ImageIndex = 6
        TabVisible = False
      end
      object tsSettings: TTabSheet
        Caption = 'Settings'
        ImageIndex = 7
        TabVisible = False
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 677
    Width = 1100
    Height = 23
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Segoe UI'
    Font.Style = []
    Panels = <
      item
        Text = 'Ready'
        Width = 400
      end
      item
        Width = 200
      end
      item
        Width = 200
      end
      item
        Width = 120
      end>
    UseSystemFont = False
  end
  object MainMenu1: TMainMenu
    Left = 32
    Top = 72
    object File1: TMenuItem
      Caption = '&File'
      object N1: TMenuItem
        Caption = '-'
      end
      object Exit1: TMenuItem
        Caption = 'E&xit'
        OnClick = Exit1Click
      end
    end
    object ViewGoTo1: TMenuItem
      Caption = '&View'
      object mnuViewQuotes: TMenuItem
        Caption = '&Quotes'
        OnClick = mnuViewQuotesClick
      end
      object mnuViewOrders: TMenuItem
        Caption = '&Orders'
        OnClick = mnuViewOrdersClick
      end
      object mnuViewProducts: TMenuItem
        Caption = '&Products'
        OnClick = mnuViewProductsClick
      end
      object mnuViewCustomers: TMenuItem
        Caption = '&Customers'
        OnClick = mnuViewCustomersClick
      end
    end
    object Help1: TMenuItem
      Caption = '&Help'
      object About1: TMenuItem
        Caption = '&About'
        OnClick = About1Click
      end
    end
  end
end
