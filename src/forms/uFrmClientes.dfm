object frmClientesRegistrar: TfrmClientesRegistrar
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Clientes'
  ClientHeight = 369
  ClientWidth = 476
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
  object pnPrincipal: TPanel
    Left = 0
    Top = 56
    Width = 476
    Height = 313
    Align = alClient
    Color = clBlack
    Enabled = False
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 470
    ExplicitHeight = 304
    DesignSize = (
      476
      313)
    object lblName: TLabel
      Left = 14
      Top = 14
      Width = 41
      Height = 17
      Caption = 'Nome:'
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
    object lblEmail: TLabel
      Left = 14
      Top = 59
      Width = 38
      Height = 17
      Caption = 'Email:'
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
    object lblSenha: TLabel
      Left = 14
      Top = 104
      Width = 41
      Height = 17
      Caption = 'Senha:'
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
    object Label1: TLabel
      Left = 14
      Top = 147
      Width = 57
      Height = 17
      Caption = 'Telefone:'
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
    object Label2: TLabel
      Left = 14
      Top = 203
      Width = 60
      Height = 17
      Caption = 'Endere'#231'o:'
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
    object lblLatitude: TLabel
      Left = 14
      Top = 251
      Width = 55
      Height = 17
      Caption = 'Latitude:'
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
    object Label3: TLabel
      Left = 169
      Top = 251
      Width = 67
      Height = 17
      Caption = 'Longitude:'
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
    object edtNome: TEdit
      Left = 14
      Top = 33
      Width = 365
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtValue2'
      MaxLength = 150
      ParentFont = False
      TabOrder = 0
      ExplicitWidth = 359
    end
    object edtEmail: TEdit
      Left = 14
      Top = 78
      Width = 365
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtValue2'
      MaxLength = 150
      ParentFont = False
      TabOrder = 1
      ExplicitWidth = 359
    end
    object edtSenha: TEdit
      Left = 14
      Top = 123
      Width = 142
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtValue2'
      MaxLength = 150
      ParentFont = False
      PasswordChar = '*'
      TabOrder = 2
      ExplicitWidth = 136
    end
    object edtTelefone: TEdit
      Left = 14
      Top = 166
      Width = 142
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtTelefone'
      MaxLength = 11
      NumbersOnly = True
      ParentFont = False
      TabOrder = 3
      OnExit = edtTelefoneExit
      ExplicitWidth = 136
    end
    object cbxMostrarSenha: TCheckBox
      Left = 176
      Top = 126
      Width = 97
      Height = 17
      Caption = 'Mostrar Senha'
      TabOrder = 4
      OnClick = cbxMostrarSenhaClick
    end
    object edtEndereco: TEdit
      Left = 14
      Top = 222
      Width = 365
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtTelefone'
      MaxLength = 11
      NumbersOnly = True
      ParentFont = False
      TabOrder = 5
      ExplicitWidth = 359
    end
    object btnLocalizar: TButton
      Left = 392
      Top = 222
      Width = 65
      Height = 24
      Anchors = [akTop, akRight]
      Caption = 'Localizar'
      TabOrder = 6
      OnClick = btnLocalizarClick
      ExplicitLeft = 386
    end
    object edtLatitude: TEdit
      Left = 14
      Top = 273
      Width = 142
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtTelefone'
      MaxLength = 11
      NumbersOnly = True
      ParentFont = False
      ReadOnly = True
      TabOrder = 7
      ExplicitWidth = 136
    end
    object edtLongitude: TEdit
      Left = 169
      Top = 273
      Width = 154
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtTelefone'
      MaxLength = 11
      NumbersOnly = True
      ParentFont = False
      ReadOnly = True
      TabOrder = 8
      ExplicitWidth = 148
    end
  end
  object tbCategorias: TToolBar
    Left = 0
    Top = 0
    Width = 476
    Height = 56
    ButtonHeight = 62
    ButtonWidth = 67
    Caption = 'tbCategorias'
    Color = 6765239
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 6765239
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    Images = dmConexao.VirtualImageList1
    ParentColor = False
    ParentFont = False
    TabOrder = 1
    ExplicitWidth = 470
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
    object btnCancelar: TToolButton
      Left = 67
      Top = 0
      Hint = 'Cancelar'
      Caption = 'cancel 72'
      Enabled = False
      ImageIndex = 20
      ImageName = 'cancel 72'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCancelarClick
    end
    object btnDeletar: TToolButton
      Left = 134
      Top = 0
      Hint = 'Deletar'
      Caption = 'recycle'
      ImageIndex = 10
      ImageName = 'recycle'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnDeletarClick
    end
    object btnAtualizar: TToolButton
      Left = 201
      Top = 0
      Hint = 'Editar'
      Caption = 'btnAtualizar'
      ImageIndex = 22
      ImageName = 'asterisk 72'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnAtualizarClick
    end
    object btnInserir: TToolButton
      Left = 268
      Top = 0
      Hint = 'Inserir'
      Caption = 'btnInserir'
      ImageIndex = 19
      ImageName = 'plus 72'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnInserirClick
    end
    object btnPesquisar: TToolButton
      Left = 335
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
      Left = 402
      Top = 0
      Hint = 'Confirmar'
      Caption = 'btnConfirmar'
      Enabled = False
      ImageIndex = 11
      ImageName = 'checkmark 72'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnConfirmarClick
    end
  end
end
