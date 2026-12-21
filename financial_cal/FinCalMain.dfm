object Form20: TForm20
  Left = 0
  Top = 0
  AutoSize = True
  Caption = 'Form20'
  ClientHeight = 914
  ClientWidth = 1392
  Color = clBrown
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu
  Position = poDesktopCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 15
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 1386
    Height = 897
    ActivePage = TabSheet4
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -20
    Font.Name = 'Courier New'
    Font.Style = [fsItalic]
    ParentFont = False
    Style = tsButtons
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = 'Deposit | Invest'
      object Label1: TLabel
        Left = 16
        Top = 19
        Width = 210
        Height = 27
        Caption = 'Amount of money'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label2: TLabel
        Left = 16
        Top = 84
        Width = 98
        Height = 27
        Caption = 'Percent'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label3: TLabel
        Left = 16
        Top = 155
        Width = 238
        Height = 27
        Caption = 'Payment frequency'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label4: TLabel
        Left = 575
        Top = 27
        Width = 42
        Height = 27
        Caption = 'EUR'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label5: TLabel
        Left = 585
        Top = 84
        Width = 14
        Height = 27
        Caption = '%'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label6: TLabel
        Left = 328
        Top = 155
        Width = 98
        Height = 27
        Caption = 'Periods'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Image_Deposit: TImage
        Left = 640
        Top = 336
        Width = 735
        Height = 473
        AutoSize = True
        Proportional = True
        Stretch = True
      end
      object Label22: TLabel
        Left = 16
        Top = 303
        Width = 70
        Height = 27
        Caption = 'Count'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label23: TLabel
        Left = 16
        Top = 439
        Width = 98
        Height = 27
        Caption = 'History'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsItalic]
        ParentFont = False
      end
      object amountDeposit_Edit: TEdit
        Left = 240
        Top = 24
        Width = 329
        Height = 35
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object percentEdit_Deposit: TEdit
        Left = 240
        Top = 84
        Width = 329
        Height = 35
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
      object evryday_choose_point: TRadioButton
        Left = 16
        Top = 177
        Width = 457
        Height = 69
        Caption = 'day'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
      end
      object everymonth_choose_point: TRadioButton
        Left = 16
        Top = 227
        Width = 345
        Height = 47
        Caption = 'month'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
      end
      object everyyer_choose_point: TRadioButton
        Left = 16
        Top = 264
        Width = 417
        Height = 33
        Caption = 'year'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 4
      end
      object Memo_Deposit: TMemo
        Left = 16
        Top = 336
        Width = 583
        Height = 81
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 5
      end
      object ButtonDeposit: TButton
        Left = 326
        Top = 255
        Width = 273
        Height = 42
        Caption = 'OK'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 6
        OnClick = ButtonDepositClick
      end
      object Edit_Time: TEdit
        Left = 328
        Top = 186
        Width = 201
        Height = 35
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 7
      end
      object Memo_Deposit_History: TMemo
        Left = 16
        Top = 472
        Width = 583
        Height = 337
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsItalic]
        Lines.Strings = (
          '')
        ParentFont = False
        TabOrder = 8
      end
      object Button_Clear_History_Deposit: TButton
        Left = 16
        Top = 815
        Width = 225
        Height = 32
        Caption = 'Clear History'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 9
        OnClick = Button_Clear_History_DepositClick
      end
      object Panel1: TPanel
        Left = -4
        Top = -16
        Width = 1389
        Height = 873
        Caption = 'Panel1'
        TabOrder = 10
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Credit'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -24
      Font.Name = 'Courier New'
      Font.Style = [fsBold]
      ImageIndex = 1
      ParentFont = False
      object Label7: TLabel
        Left = 16
        Top = 20
        Width = 224
        Height = 27
        Caption = 'Amount of credit'
      end
      object Label8: TLabel
        Left = 16
        Top = 65
        Width = 98
        Height = 27
        Caption = 'Percent'
      end
      object Label9: TLabel
        Left = 16
        Top = 102
        Width = 224
        Height = 27
        Caption = 'How often paying'
      end
      object Label10: TLabel
        Left = 16
        Top = 224
        Width = 56
        Height = 27
        Caption = 'Time'
      end
      object Image_Credit: TImage
        Left = 640
        Top = 352
        Width = 736
        Height = 473
      end
      object Label24: TLabel
        Left = 16
        Top = 319
        Width = 70
        Height = 27
        Caption = 'Count'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label25: TLabel
        Left = 16
        Top = 463
        Width = 98
        Height = 27
        Caption = 'History'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsItalic]
        ParentFont = False
      end
      object ButtonCredit: TButton
        Left = 16
        Top = 269
        Width = 251
        Height = 44
        Caption = 'OK'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = ButtonCreditClick
      end
      object EditAmountCredit: TEdit
        Left = 256
        Top = 21
        Width = 305
        Height = 35
        TabOrder = 1
      end
      object percentEdit_Credit: TEdit
        Left = 256
        Top = 62
        Width = 305
        Height = 35
        TabOrder = 2
      end
      object evryday_choose_point_Credit: TRadioButton
        Left = 16
        Top = 144
        Width = 113
        Height = 17
        Caption = 'day'
        TabOrder = 3
      end
      object everymonth_choose_point_Credit: TRadioButton
        Left = 16
        Top = 167
        Width = 113
        Height = 17
        Caption = 'Months'
        TabOrder = 4
      end
      object everyyer_choose_point_Credit: TRadioButton
        Left = 16
        Top = 190
        Width = 113
        Height = 17
        Caption = 'Year'
        TabOrder = 5
      end
      object Edit_Time_Credit: TEdit
        Left = 88
        Top = 221
        Width = 297
        Height = 35
        TabOrder = 6
      end
      object Memo_Credit: TMemo
        Left = 16
        Top = 352
        Width = 569
        Height = 81
        TabOrder = 7
      end
      object Memo_Credit_History: TMemo
        Left = 16
        Top = 496
        Width = 569
        Height = 329
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsItalic]
        Lines.Strings = (
          '')
        ParentFont = False
        TabOrder = 8
      end
      object Button_Clear_History_Credit: TButton
        Left = 16
        Top = 831
        Width = 225
        Height = 32
        Caption = 'Clear History'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 9
        OnClick = Button_Clear_History_CreditClick
      end
    end
    object TabSheet3: TTabSheet
      Caption = 'Bonds'
      ImageIndex = 2
      object Label11: TLabel
        Left = 23
        Top = 59
        Width = 84
        Height = 27
        Caption = 'Coupon'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label13: TLabel
        Left = 23
        Top = 116
        Width = 182
        Height = 27
        Caption = 'Nominal price'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label14: TLabel
        Left = 23
        Top = 172
        Width = 140
        Height = 27
        Caption = 'Real price'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Image_Bonds: TImage
        Left = 640
        Top = 352
        Width = 736
        Height = 473
      end
      object Label15: TLabel
        Left = 371
        Top = 59
        Width = 238
        Height = 27
        Caption = 'Payment frequency'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label20: TLabel
        Left = 23
        Top = 225
        Width = 168
        Height = 54
        Caption = 'Years before'#13#10'paying'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label12: TLabel
        Left = 23
        Top = 327
        Width = 70
        Height = 27
        Caption = 'Count'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label21: TLabel
        Left = 25
        Top = 456
        Width = 98
        Height = 27
        Caption = 'History'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsItalic]
        ParentFont = False
      end
      object Coupon_Bonds_Edit: TEdit
        Left = 224
        Top = 56
        Width = 121
        Height = 35
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object N_Price_Edit: TEdit
        Left = 223
        Top = 113
        Width = 121
        Height = 35
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
      object R_Price_Edit: TEdit
        Left = 223
        Top = 169
        Width = 121
        Height = 35
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
      end
      object RadioButton_Year: TRadioButton
        Left = 371
        Top = 108
        Width = 305
        Height = 17
        Caption = 'Year'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
      end
      object RadioButton_Month: TRadioButton
        Left = 371
        Top = 131
        Width = 217
        Height = 17
        Caption = 'Month'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 4
      end
      object RadioButton_Quarter: TRadioButton
        Left = 371
        Top = 154
        Width = 217
        Height = 17
        Caption = 'Quarter'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 5
      end
      object RadioButton_HY: TRadioButton
        Left = 371
        Top = 177
        Width = 238
        Height = 17
        Caption = 'Half-year'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 6
      end
      object Memo_Bonds: TMemo
        Left = 25
        Top = 360
        Width = 563
        Height = 81
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 7
      end
      object Button_Bonds: TButton
        Left = 371
        Top = 219
        Width = 194
        Height = 41
        Caption = 'OK'
        Font.Charset = RUSSIAN_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 8
        OnClick = Button_BondsClick
      end
      object YBP_bonds_Edit: TEdit
        Left = 223
        Top = 230
        Width = 121
        Height = 35
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 9
      end
      object Memo_Bonds_History: TMemo
        Left = 25
        Top = 489
        Width = 563
        Height = 336
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsItalic]
        Lines.Strings = (
          '')
        ParentFont = False
        TabOrder = 10
      end
      object Button_Clear_History_Bonds: TButton
        Left = 25
        Top = 831
        Width = 225
        Height = 32
        Caption = 'Clear History'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 11
        OnClick = Button_Clear_History_BondsClick
      end
    end
    object TabSheet4: TTabSheet
      Caption = 'NPV'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -20
      Font.Name = 'Courier New'
      Font.Style = [fsItalic]
      ImageIndex = 3
      ParentFont = False
      object Label16: TLabel
        Left = 16
        Top = 40
        Width = 224
        Height = 27
        Caption = 'First investment'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label17: TLabel
        Left = 16
        Top = 96
        Width = 224
        Height = 54
        Caption = 'Amount of period'#13#10'(Year)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label18: TLabel
        Left = 16
        Top = 151
        Width = 238
        Height = 54
        Caption = 'Income for period'#13#10'(Year)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label19: TLabel
        Left = 16
        Top = 211
        Width = 252
        Height = 27
        Caption = 'Level of inflation'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Image_NPV: TImage
        Left = 640
        Top = 352
        Width = 736
        Height = 473
      end
      object Label26: TLabel
        Left = 16
        Top = 319
        Width = 70
        Height = 27
        Caption = 'Count'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label27: TLabel
        Left = 16
        Top = 439
        Width = 98
        Height = 27
        Caption = 'History'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsItalic]
        ParentFont = False
      end
      object Button_NPV: TButton
        Left = 408
        Top = 261
        Width = 193
        Height = 41
        Caption = 'OK'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = Button_NPVClick
      end
      object Edit_FI_NPV: TEdit
        Left = 288
        Top = 32
        Width = 313
        Height = 35
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
      object Edit_AOP_NPV: TEdit
        Left = 288
        Top = 88
        Width = 313
        Height = 35
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
      end
      object Edit_IFP_NPV: TEdit
        Left = 288
        Top = 152
        Width = 313
        Height = 35
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
      end
      object Edit_LOI_NPV: TEdit
        Left = 288
        Top = 208
        Width = 313
        Height = 35
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 4
      end
      object Memo_NPV: TMemo
        Left = 16
        Top = 352
        Width = 585
        Height = 81
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 5
      end
      object Memo_NPV_History: TMemo
        Left = 16
        Top = 480
        Width = 585
        Height = 345
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsItalic]
        Lines.Strings = (
          '')
        ParentFont = False
        TabOrder = 6
      end
      object Button_Clear_History_NPV: TButton
        Left = 16
        Top = 831
        Width = 225
        Height = 32
        Caption = 'Clear History'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 7
        OnClick = Button_Clear_History_NPVClick
      end
    end
  end
  object Chart1: TChart
    Left = 648
    Top = 37
    Width = 736
    Height = 319
    Foot.Font.Name = 'Courier New'
    Legend.Alignment = laLeft
    Legend.Font.Name = 'Courier New'
    Legend.Symbol.Pen.Color = -503348993
    Legend.Symbol.Pen.Width = 0
    Legend.TextSymbolGap = 8
    Legend.Title.Font.Color = clLime
    Legend.Title.Font.Name = 'Courier New'
    SubFoot.Font.Name = 'Courier New'
    SubTitle.Font.Color = 8437952
    SubTitle.Font.Name = 'Courier New'
    SubTitle.Text.Strings = (
      'Delphi drawing')
    Title.Font.Color = clLime
    Title.Font.Name = 'Courier New'
    Title.Text.Strings = (
      'TChart')
    BottomAxis.LabelsFormat.Font.Color = clWhite
    BottomAxis.LabelsFormat.Font.Name = 'Courier New'
    BottomAxis.Title.Caption = 'Time'
    BottomAxis.Title.Font.Name = 'Courier New'
    DepthAxis.LabelsFormat.Font.Color = 16744703
    DepthAxis.LabelsFormat.Font.Name = 'Courier New'
    DepthAxis.Title.Font.Name = 'Courier New'
    DepthTopAxis.LabelsFormat.Font.Name = 'Courier New'
    DepthTopAxis.Title.Font.Name = 'Courier New'
    Emboss.Color = clWhite
    LeftAxis.Axis.Color = clFuchsia
    LeftAxis.LabelsFormat.Font.Color = clWhite
    LeftAxis.LabelsFormat.Font.Name = 'Courier New'
    LeftAxis.Title.Caption = 'EUR'
    LeftAxis.Title.Font.Color = 8437952
    LeftAxis.Title.Font.Name = 'Courier New'
    RightAxis.LabelsFormat.Font.Color = clLime
    RightAxis.LabelsFormat.Font.Name = 'Courier New'
    RightAxis.Title.Font.Name = 'Courier New'
    Shadow.Color = clWhite
    TopAxis.LabelsFormat.Font.Color = clLime
    TopAxis.LabelsFormat.Font.Name = 'Courier New'
    TopAxis.Title.Font.Name = 'Courier New'
    View3D = False
    View3DOptions.Orthogonal = False
    Zoom.KeepAspectRatio = True
    Color = 12615808
    TabOrder = 1
    DefaultCanvas = 'TGDIPlusCanvas'
    ColorPaletteIndex = 22
    object Series1: TLineSeries
      Marks.Font.Color = clLime
      Marks.Font.Name = 'Courier New'
      Brush.BackColor = clDefault
      Dark3D = False
      DrawStyle = dsCurve
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      Stairs = True
      XValues.Name = 'X'
      XValues.Order = loNone
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
  end
  object MainMenu: TMainMenu
    Left = 764
    Top = 330
    object File1: TMenuItem
      Caption = 'File'
      object File2: TMenuItem
        Caption = 'Save'
        OnClick = File2Click
      end
    end
  end
  object SaveDialog1: TSaveDialog
    Left = 844
    Top = 330
  end
  object Timer1: TTimer
    Interval = 600000
    OnTimer = Timer1Timer
    Left = 1220
    Top = 893
  end
end
