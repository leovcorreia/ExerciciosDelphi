object FRMHome: TFRMHome
  Left = 0
  Top = 0
  Caption = 'FRMHome'
  ClientHeight = 575
  ClientWidth = 969
  Color = clMenuHighlight
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object Shape1: TShape
    Left = 376
    Top = 216
    Width = 17
    Height = 73
    Brush.Color = clDefault
    Visible = False
  end
  object Label1: TLabel
    Left = 376
    Top = 64
    Width = 199
    Height = 47
    Alignment = taCenter
    Caption = 'SG Sistemas'
    Color = clMenuHighlight
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -35
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    Transparent = False
  end
  object Button1: TButton
    Left = 376
    Top = 160
    Width = 209
    Height = 57
    Cursor = crHandPoint
    Caption = 'Cadastros'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -24
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    OnClick = BtnCadastrosClick
  end
  object Panel1: TPanel
    Left = 391
    Top = 280
    Width = 152
    Height = 65
    Cursor = crHandPoint
    Caption = 'Clientes'
    Color = clBisque
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 1
    Visible = False
    OnClick = OpenListPage
  end
  object Button2: TButton
    Left = 719
    Top = 472
    Width = 194
    Height = 65
    Cursor = crHandPoint
    Caption = 'FECHAR PROGRAMA'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    OnClick = Button2Click
  end
end
