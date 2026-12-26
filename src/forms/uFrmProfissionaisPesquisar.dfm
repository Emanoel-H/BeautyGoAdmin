object frmProfissionaisPesquisar: TfrmProfissionaisPesquisar
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Pesquisar Profissionais'
  ClientHeight = 634
  ClientWidth = 835
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object dbgProfissionais: TDBGrid
    Left = 0
    Top = 129
    Width = 835
    Height = 455
    Align = alClient
    Color = clBlack
    DataSource = dsProfissionais
    FixedColor = clBlack
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    Font.Quality = fqClearType
    Options = [dgTitles, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
    ParentFont = False
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    OnDrawColumnCell = dbgProfissionaisDrawColumnCell
    OnDblClick = dbgProfissionaisDblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'codigo'
        Title.Caption = 'C'#243'digo'
        Title.Color = clWhite
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = 'Segoe UI'
        Title.Font.Style = [fsBold]
        Title.Font.Quality = fqClearType
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'id'
        Title.Color = clWhite
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'nome'
        Title.Caption = 'Profissional'
        Title.Color = clWhite
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = 'Segoe UI'
        Title.Font.Style = [fsBold]
        Title.Font.Quality = fqClearType
        Width = 239
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'bio'
        Title.Caption = 'Bio'
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = 'Segoe UI'
        Title.Font.Style = [fsBold]
        Title.Font.Quality = fqClearType
        Width = 204
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'email'
        Title.Caption = 'Email'
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = 'Segoe UI'
        Title.Font.Style = [fsBold]
        Title.Font.Quality = fqClearType
        Width = 199
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'telefone'
        Title.Caption = 'Telefone'
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = 'Segoe UI'
        Title.Font.Style = [fsBold]
        Title.Font.Quality = fqClearType
        Width = 108
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'latitude'
        Title.Caption = 'Latitude'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'longitude'
        Title.Caption = 'Longitude'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'raio'
        Title.Caption = 'Raio'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'endereco_id'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'logradouro'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'bairro'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'complemento'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'referencia'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'cidade'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'codigo_ibge'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'estado'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'cep'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'atendimento'
        Visible = False
      end>
  end
  object pnMenu: TPanel
    Left = 0
    Top = 56
    Width = 835
    Height = 73
    Align = alTop
    Color = clBlack
    ParentBackground = False
    TabOrder = 1
    ExplicitWidth = 829
    object lblCodigo: TLabel
      Left = 6
      Top = 2
      Width = 48
      Height = 17
      Caption = 'C'#243'digo:'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Font.Quality = fqClearType
      ParentColor = False
      ParentFont = False
    end
    object lblNome: TLabel
      Left = 88
      Top = 2
      Width = 77
      Height = 17
      Caption = 'Profissional:'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Font.Quality = fqClearType
      ParentColor = False
      ParentFont = False
    end
    object lblTipoAtendimento: TLabel
      Left = 464
      Top = 2
      Width = 117
      Height = 17
      Caption = 'Tipo Atendimento:'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Font.Quality = fqClearType
      ParentColor = False
      ParentFont = False
    end
    object edtCodigo: TEdit
      Left = 6
      Top = 25
      Width = 60
      Height = 23
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      Font.Quality = fqClearType
      ImeName = 'edtValue1'
      MaxLength = 10
      NumbersOnly = True
      ParentFont = False
      TabOrder = 0
      OnKeyPress = edtCodigoKeyPress
    end
    object edtNome: TEdit
      Left = 88
      Top = 25
      Width = 353
      Height = 23
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      Font.Quality = fqClearType
      ImeName = 'edtValue2'
      MaxLength = 150
      ParentFont = False
      TabOrder = 1
      OnKeyPress = edtNomeKeyPress
    end
    object cbTipoAtendimento: TComboBox
      Left = 464
      Top = 26
      Width = 145
      Height = 23
      Style = csDropDownList
      DropDownCount = 3
      ItemIndex = 0
      TabOrder = 2
      Text = 'No Local'
      Items.Strings = (
        'No Local'
        'A Domic'#237'lio'
        'Ambos')
    end
  end
  object pnRodape: TPanel
    Left = 0
    Top = 584
    Width = 835
    Height = 50
    Align = alBottom
    Color = clBlack
    ParentBackground = False
    TabOrder = 2
    ExplicitTop = 575
    ExplicitWidth = 829
    object pnRegistros: TPanel
      Left = 1
      Top = 1
      Width = 63
      Height = 48
      Align = alLeft
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      object lblRegistros: TLabel
        Left = 4
        Top = 5
        Width = 57
        Height = 17
        Alignment = taCenter
        Caption = 'Registros'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        Font.Quality = fqClearType
        ParentFont = False
      end
      object lblQtdeRegistros: TLabel
        Left = 30
        Top = 22
        Width = 7
        Height = 17
        Alignment = taCenter
        Caption = '0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        Font.Quality = fqClearType
        ParentFont = False
      end
    end
  end
  object tbPesquisar: TToolBar
    Left = 0
    Top = 0
    Width = 835
    Height = 56
    ButtonHeight = 62
    ButtonWidth = 75
    Caption = 'tbPesquisar'
    Color = 6765239
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 6765239
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    Images = dmConexao.VirtualImageList1
    ParentColor = False
    ParentFont = False
    TabOrder = 3
    ExplicitWidth = 829
    object btnVoltar: TToolButton
      Left = 0
      Top = 0
      Hint = 'Voltar'
      Caption = 'btnVoltar'
      ImageIndex = 6
      ImageName = 'back'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnVoltarClick
    end
    object btnPesquisar: TToolButton
      Left = 75
      Top = 0
      Hint = 'Pesquisar'
      Caption = 'btnPesquisar'
      ImageIndex = 24
      ImageName = 'search 72'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPesquisarClick
    end
    object btnConfirmar: TToolButton
      Left = 150
      Top = 0
      Hint = 'Confirmar'
      Caption = 'btnConfirmar'
      ImageIndex = 11
      ImageName = 'checkmark 72'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnConfirmarClick
    end
  end
  object fdqProfissionais: TFDQuery
    Connection = dmConexao.FDConnection
    Left = 240
  end
  object dsProfissionais: TDataSource
    DataSet = fdqProfissionais
    Left = 328
  end
end
