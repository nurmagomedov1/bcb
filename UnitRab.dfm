object FormRab: TFormRab
  Left = 435
  Top = 193
  BorderStyle = bsDialog
  Caption = #1056#1077#1076#1072#1082#1090#1080#1088#1086#1074#1072#1085#1080#1077' '#1088#1072#1073#1086#1090#1085#1080#1082#1072
  ClientHeight = 321
  ClientWidth = 498
  Color = clBtnFace
  DefaultMonitor = dmMainForm
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 16
    Top = 4
    Width = 27
    Height = 13
    Caption = #1060#1048#1054
  end
  object Label2: TLabel
    Left = 16
    Top = 48
    Width = 69
    Height = 13
    Caption = #1044#1077#1087#1072#1088#1090#1072#1084#1077#1085#1090
  end
  object Label3: TLabel
    Left = 16
    Top = 148
    Width = 45
    Height = 13
    Caption = #1058#1077#1083#1077#1092#1086#1085
  end
  object Label4: TLabel
    Left = 16
    Top = 97
    Width = 58
    Height = 13
    Caption = #1044#1086#1083#1078#1085#1086#1089#1090#1100
  end
  object Label5: TLabel
    Left = 16
    Top = 197
    Width = 88
    Height = 13
    Caption = #1052#1077#1089#1090#1086#1087#1086#1083#1086#1078#1077#1085#1080#1077
  end
  object DBEditFio: TDBEdit
    Left = 16
    Top = 16
    Width = 361
    Height = 32
    DataField = #1060#1048#1054
    DataSource = FormMain.DSRab
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object DBEditDep: TDBEdit
    Left = 16
    Top = 64
    Width = 361
    Height = 32
    DataField = #1044#1077#1087#1072#1088#1090#1072#1084#1077#1085#1090
    DataSource = FormMain.DSRab
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
  end
  object DBEditTel: TDBEdit
    Left = 16
    Top = 164
    Width = 361
    Height = 32
    DataField = #1089#1083#1091#1078#1077#1073#1085#1099#1081' '#1090#1077#1083#1077#1092#1086#1085
    DataSource = FormMain.DSRab
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
  end
  object Button1: TButton
    Left = 392
    Top = 8
    Width = 75
    Height = 25
    Caption = #1057#1086#1093#1088#1072#1085#1080#1090#1100
    TabOrder = 3
    OnClick = Button1Click
  end
  object DBEditDolj: TDBEdit
    Left = 16
    Top = 113
    Width = 361
    Height = 32
    DataField = #1076#1086#1083#1078#1085#1086#1089#1090#1100
    DataSource = FormMain.DSRab
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
  end
  object DBMemoPlace: TDBMemo
    Left = 16
    Top = 213
    Width = 361
    Height = 97
    DataField = #1084#1077#1089#1090#1086#1087#1086#1083#1086#1078#1077#1085#1080#1077
    DataSource = FormMain.DSRab
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 5
  end
  object Button2: TButton
    Left = 395
    Top = 48
    Width = 75
    Height = 25
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 6
    OnClick = Button2Click
  end
end
