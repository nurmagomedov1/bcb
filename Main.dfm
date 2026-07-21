object FormMain: TFormMain
  Left = 192
  Top = 125
  Width = 1098
  Height = 540
  Caption = #1058#1077#1083#1077#1092#1086#1085#1099
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 185
    Top = 0
    Width = 24
    Height = 501
    Cursor = crHSplit
  end
  object Splitter2: TSplitter
    Left = 489
    Top = 0
    Width = 28
    Height = 501
    Cursor = crHSplit
  end
  object PanelSP: TPanel
    Left = 0
    Top = 0
    Width = 185
    Height = 501
    Align = alLeft
    TabOrder = 0
    object DBGridSP: TDBGrid
      Left = 1
      Top = 26
      Width = 183
      Height = 474
      Align = alClient
      DataSource = DSSP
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
    Width = 280
    Height = 501
    Align = alLeft
    Caption = 'PanelRab'
    TabOrder = 1
    object DBNRab: TDBNavigator
      Left = 1
      Top = 1
      Width = 278
      Height = 25
      DataSource = DSRab
      Align = alTop
      TabOrder = 0
    end
    object DBGridRab: TDBGrid
      Left = 1
      Top = 26
      Width = 278
      Height = 474
      Align = alClient
      DataSource = DSRab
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
  end
  object Panel1: TPanel
    Left = 517
    Top = 0
    Width = 436
    Height = 501
    Align = alLeft
    TabOrder = 2
    object Splitter3: TSplitter
      Left = 1
      Top = 201
      Width = 434
      Height = 24
      Cursor = crVSplit
      Align = alTop
    end
    object PanelPhones: TPanel
      Left = 1
      Top = 1
      Width = 434
      Height = 200
      Align = alTop
      TabOrder = 0
      object DBNPhones: TDBNavigator
        Left = 1
        Top = 1
        Width = 432
        Height = 25
        DataSource = DSPhones
        Align = alTop
        TabOrder = 0
      end
      object DBGridPhones: TDBGrid
        Left = 1
        Top = 26
        Width = 432
        Height = 173
        Align = alClient
        DataSource = DSPhones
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
            Width = 132
            Visible = True
          end
          item
            Expanded = False
            FieldName = #1048#1085#1074#1077#1085#1090#1072#1088#1085#1099#1081
            Width = 119
            Visible = True
          end
          item
            Expanded = False
            FieldName = #1057#1077#1088#1080#1081#1085#1099#1081
            Width = 100
            Visible = True
          end>
      end
    end
    object PanelModel: TPanel
      Left = 1
      Top = 225
      Width = 434
      Height = 152
      Align = alTop
      Caption = 'PanelModel'
      TabOrder = 1
      object DBGridModels: TDBGrid
        Left = 1
        Top = 26
        Width = 432
        Height = 125
        Align = alClient
        DataSource = DSModels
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
            Width = 200
            Visible = True
          end>
      end
      object DBNModels: TDBNavigator
        Left = 1
        Top = 1
        Width = 432
        Height = 25
        DataSource = DSModels
        Align = alTop
        TabOrder = 1
      end
    end
    object BtnPrint: TButton
      Left = 0
      Top = 384
      Width = 75
      Height = 25
      Caption = #1055#1077#1095#1072#1090#1100
      TabOrder = 2
      OnClick = BtnPrintClick
    end
  end
  object ADOConnection1: TADOConnection
    Connected = True
    ConnectionString = 
      'Provider=Microsoft.Jet.OLEDB.4.0;User ID=Admin;Data Source=C:\OB' +
      '\ob.mdb;Mode=Share Deny None;Persist Security Info=False;Jet OLE' +
      'DB:System database="";Jet OLEDB:Registry Path="";Jet OLEDB:Datab' +
      'ase Password="";Jet OLEDB:Engine Type=5;Jet OLEDB:Database Locki' +
      'ng Mode=1;Jet OLEDB:Global Partial Bulk Ops=2;Jet OLEDB:Global B' +
      'ulk Transactions=1;Jet OLEDB:New Database Password="";Jet OLEDB:' +
      'Create System Database=False;Jet OLEDB:Encrypt Database=False;Je' +
      't OLEDB:Don'#39't Copy Locale on Compact=False;Jet OLEDB:Compact Wit' +
      'hout Replica Repair=False;Jet OLEDB:SFP=False'
    LoginPrompt = False
    Mode = cmShareDenyNone
    Provider = 'Microsoft.Jet.OLEDB.4.0'
    Left = 80
    Top = 80
  end
  object QuerySP: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    BeforeDelete = QuerySPBeforeDelete
    AfterScroll = QuerySPAfterScroll
    Parameters = <>
    SQL.Strings = (
      'select '#1057#1055' from '#1057#1055' order by '#1057#1055)
    Left = 136
    Top = 88
  end
  object DSSP: TDataSource
    DataSet = QuerySP
    Left = 176
    Top = 72
  end
  object QueryRab: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    BeforePost = QueryRabBeforePost
    BeforeDelete = QueryRabBeforeDelete
    AfterScroll = QueryRabAfterScroll
    Parameters = <
      item
        Name = 'sp'
        Attributes = [paNullable]
        DataType = ftFixedChar
        NumericScale = 255
        Precision = 255
        Size = 510
        Value = Null
      end>
    SQL.Strings = (
      'select * from '#1056#1072#1073#1086#1090#1085#1080#1082#1080' where '#1057#1055' like :sp order by '#1060#1048#1054)
    Left = 376
    Top = 96
    object QueryRabDSDesigner: TWideStringField
      FieldName = #1060#1048#1054
      Size = 255
    end
    object QueryRabDSDesigner2: TWideStringField
      FieldName = #1057#1055
      Size = 255
    end
    object QueryRabDSDesigner3: TAutoIncField
      FieldName = #1050#1086#1076
      ReadOnly = True
    end
    object QueryRabDSDesigner4: TWideStringField
      FieldName = #1044#1077#1087#1072#1088#1090#1072#1084#1077#1085#1090
      Size = 255
    end
    object QueryRabDSDesigner5: TWideStringField
      FieldName = #1076#1086#1083#1078#1085#1086#1089#1090#1100
      Size = 255
    end
    object QueryRabDSDesigner6: TWideStringField
      FieldName = #1089#1083#1091#1078#1077#1073#1085#1099#1081' '#1090#1077#1083#1077#1092#1086#1085
      Size = 255
    end
    object QueryRabDSDesigner7: TWideStringField
      FieldName = #1084#1077#1089#1090#1086#1087#1086#1083#1086#1078#1077#1085#1080#1077
      Size = 255
    end
  end
  object DSRab: TDataSource
    DataSet = QueryRab
    Left = 328
    Top = 104
  end
  object QueryPhones: TADOQuery
    Connection = ADOConnection1
    BeforePost = QueryPhonesBeforePost
    Parameters = <
      item
        Name = 'sp'
        Attributes = [paNullable]
        DataType = ftFixedChar
        NumericScale = 255
        Precision = 255
        Size = 510
        Value = Null
      end
      item
        Name = 'fio'
        Attributes = [paNullable]
        DataType = ftFixedChar
        NumericScale = 255
        Precision = 255
        Size = 510
        Value = Null
      end>
    SQL.Strings = (
      
        'select '#1057#1055', '#1060#1048#1054', '#1052#1086#1076#1077#1083#1100', '#1048#1085#1074#1077#1085#1090#1072#1088#1085#1099#1081', '#1057#1077#1088#1080#1081#1085#1099#1081' from '#1058#1077#1083#1077#1092#1086#1085#1099' wher' +
        'e '#1057#1055' like :sp and '#1060#1048#1054' like :fio order by '#1052#1086#1076#1077#1083#1100)
    Left = 728
    Top = 24
    object QueryPhonesDSDesigner: TWideStringField
      FieldName = #1057#1055
      Size = 255
    end
    object QueryPhonesDSDesigner2: TWideStringField
      FieldName = #1060#1048#1054
      Size = 255
    end
    object QueryPhonesDSDesigner3: TWideStringField
      FieldName = #1052#1086#1076#1077#1083#1100
      Size = 255
    end
    object QueryPhonesDSDesigner4: TWideStringField
      FieldName = #1048#1085#1074#1077#1085#1090#1072#1088#1085#1099#1081
      Size = 255
    end
    object QueryPhonesDSDesigner5: TWideStringField
      FieldName = #1057#1077#1088#1080#1081#1085#1099#1081
      Size = 255
    end
    object QueryPhonesModelLookup: TStringField
      FieldKind = fkLookup
      FieldName = 'ModelLookup'
      LookupDataSet = QueryModels
      LookupKeyFields = #1052#1086#1076#1077#1083#1100
      LookupResultField = #1052#1086#1076#1077#1083#1100
      KeyFields = #1052#1086#1076#1077#1083#1100
      Size = 100
      Lookup = True
    end
  end
  object DSPhones: TDataSource
    DataSet = QueryPhones
    Left = 688
    Top = 24
  end
  object QueryModels: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'select '#1052#1086#1076#1077#1083#1100' from '#1052#1086#1076#1077#1083#1080' order by '#1052#1086#1076#1077#1083#1100)
    Left = 688
    Top = 304
    object QueryModelsDSDesigner: TWideStringField
      FieldName = #1052#1086#1076#1077#1083#1100
      Size = 255
    end
  end
  object DSModels: TDataSource
    DataSet = QueryModels
    Left = 728
    Top = 296
  end
  object QueryCountPhones: TADOQuery
    Connection = ADOConnection1
    Parameters = <
      item
        Name = 'sp'
        Attributes = [paNullable]
        DataType = ftFixedChar
        NumericScale = 255
        Precision = 255
        Size = 510
        Value = Null
      end
      item
        Name = 'fio'
        Attributes = [paNullable]
        DataType = ftFixedChar
        NumericScale = 255
        Precision = 255
        Size = 510
        Value = Null
      end>
    SQL.Strings = (
      
        'select count(*)  as cc from '#1058#1077#1083#1077#1092#1086#1085#1099' where '#1057#1055' like :sp and '#1060#1048#1054' l' +
        'ike :fio')
    Left = 672
    Top = 112
    object QueryCountPhonescc: TIntegerField
      FieldName = 'cc'
    end
  end
  object QueryCountRab: TADOQuery
    Connection = ADOConnection1
    Parameters = <
      item
        Name = 'sp'
        Attributes = [paNullable]
        DataType = ftFixedChar
        NumericScale = 255
        Precision = 255
        Size = 510
        Value = Null
      end>
    SQL.Strings = (
      'select count(*) as cc from '#1056#1072#1073#1086#1090#1085#1080#1082#1080' where '#1057#1055' like :sp')
    Left = 144
    Top = 192
  end
end
