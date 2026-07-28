object FormMain: TFormMain
  Left = 86
  Top = 175
  Width = 1401
  Height = 650
  Caption = #1058#1077#1083#1077#1092#1086#1085#1099
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 185
    Top = 0
    Width = 24
    Height = 611
    Cursor = crHSplit
  end
  object Splitter2: TSplitter
    Left = 609
    Top = 0
    Width = 28
    Height = 611
    Cursor = crHSplit
  end
  object PanelSP: TPanel
    Left = 0
    Top = 0
    Width = 185
    Height = 611
    Align = alLeft
    TabOrder = 0
    object DBGridSP: TDBGrid
      Left = 1
      Top = 26
      Width = 183
      Height = 584
      Align = alClient
      DataSource = DSSP
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
    end
    object DBNSP: TDBNavigator
      Left = 1
      Top = 1
      Width = 183
      Height = 25
      DataSource = DSSP
      VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbEdit, nbPost, nbCancel]
      Align = alTop
      TabOrder = 1
    end
  end
  object PanelRab: TPanel
    Left = 209
    Top = 0
    Width = 400
    Height = 611
    Align = alLeft
    Caption = 'PanelRab'
    TabOrder = 1
    object DBNRab: TDBNavigator
      Left = 1
      Top = 1
      Width = 398
      Height = 25
      DataSource = DSRab
      Align = alTop
      TabOrder = 0
    end
    object DBGridRab: TDBGrid
      Left = 1
      Top = 65
      Width = 398
      Height = 545
      Align = alClient
      DataSource = DSRab
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      OnDblClick = DBGridRabDblClick
      Columns = <
        item
          Expanded = False
          FieldName = #1060#1048#1054
          Visible = True
        end>
    end
    object Panel2: TPanel
      Left = 1
      Top = 26
      Width = 398
      Height = 39
      Align = alTop
      TabOrder = 2
      object BtnPrint: TButton
        Left = 8
        Top = 6
        Width = 75
        Height = 25
        Caption = #1055#1077#1095#1072#1090#1100
        TabOrder = 0
        OnClick = BtnPrintClick
      end
      object Button1: TButton
        Left = 96
        Top = 8
        Width = 89
        Height = 25
        Caption = #1055#1077#1095#1072#1090#1072#1090#1100' '#1074#1089#1077
        TabOrder = 1
        OnClick = Button1Click
      end
    end
  end
  object Panel1: TPanel
    Left = 637
    Top = 0
    Width = 716
    Height = 611
    Align = alLeft
    TabOrder = 2
    object Splitter3: TSplitter
      Left = 1
      Top = 265
      Width = 714
      Height = 24
      Cursor = crVSplit
      Align = alTop
    end
    object PanelPhones: TPanel
      Left = 1
      Top = 1
      Width = 714
      Height = 264
      Align = alTop
      TabOrder = 0
      object DBNPhones: TDBNavigator
        Left = 1
        Top = 1
        Width = 712
        Height = 25
        DataSource = DSPhones
        Align = alTop
        TabOrder = 0
      end
      object DBGridPhones: TDBGrid
        Left = 1
        Top = 26
        Width = 712
        Height = 237
        Align = alClient
        DataSource = DSPhones
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -19
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        OnColEnter = DBGridPhonesColEnter
        Columns = <
          item
            Expanded = False
            FieldName = #1052#1086#1076#1077#1083#1100
            Width = 351
            Visible = True
          end
          item
            Expanded = False
            FieldName = #1048#1085#1074#1077#1085#1090#1072#1088#1085#1099#1081
            Width = 145
            Visible = True
          end
          item
            Expanded = False
            FieldName = #1057#1077#1088#1080#1081#1085#1099#1081
            Width = 143
            Visible = True
          end>
      end
    end
    object PanelModel: TPanel
      Left = 1
      Top = 289
      Width = 714
      Height = 321
      Align = alClient
      Caption = 'PanelModel'
      TabOrder = 1
      object DBGridModels: TDBGrid
        Left = 1
        Top = 26
        Width = 712
        Height = 294
        Align = alClient
        DataSource = DSModels
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -19
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = #1052#1086#1076#1077#1083#1100
            Width = 356
            Visible = True
          end>
      end
      object DBNModels: TDBNavigator
        Left = 1
        Top = 1
        Width = 712
        Height = 25
        DataSource = DSModels
        Align = alTop
        TabOrder = 1
      end
    end
  end
  object DSSP: TDataSource
    DataSet = DM.QuerySP
    Left = 88
    Top = 88
  end
  object DSRab: TDataSource
    DataSet = DM.QueryRab
    Left = 328
    Top = 104
  end
  object DSPhones: TDataSource
    DataSet = DM.QueryPhones
    Left = 688
    Top = 24
  end
  object DSModels: TDataSource
    DataSet = DM.QueryModels
    Left = 728
    Top = 296
  end
end
