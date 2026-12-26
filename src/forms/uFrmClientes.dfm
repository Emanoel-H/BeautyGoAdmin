object frmClientesRegistrar: TfrmClientesRegistrar
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Clientes'
  ClientHeight = 530
  ClientWidth = 479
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
    Width = 479
    Height = 474
    Align = alClient
    Color = clBlack
    Enabled = False
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 473
    ExplicitHeight = 465
    DesignSize = (
      479
      474)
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
    object lblTelefone: TLabel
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
    object lblCep: TLabel
      Left = 14
      Top = 203
      Width = 27
      Height = 17
      Caption = 'CEP:'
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
    object lblCidade: TLabel
      Left = 14
      Top = 258
      Width = 46
      Height = 17
      Caption = 'Cidade:'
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
    object lblEstado: TLabel
      Left = 283
      Top = 259
      Width = 75
      Height = 17
      Caption = 'Estado (UF):'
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
    object lblLogradouro: TLabel
      Left = 14
      Top = 310
      Width = 76
      Height = 17
      Caption = 'Logradouro:'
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
    object lblBairro: TLabel
      Left = 283
      Top = 311
      Width = 41
      Height = 17
      Caption = 'Bairro:'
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
    object lblNumero: TLabel
      Left = 14
      Top = 362
      Width = 54
      Height = 17
      Caption = 'N'#250'mero:'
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
    object lblComplemento: TLabel
      Left = 81
      Top = 362
      Width = 91
      Height = 17
      Caption = 'Complemento:'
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
    object lblReferencia: TLabel
      Left = 190
      Top = 362
      Width = 68
      Height = 17
      Caption = 'Refer'#234'ncia:'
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
      Width = 350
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
      ExplicitWidth = 344
    end
    object edtEmail: TEdit
      Left = 14
      Top = 78
      Width = 350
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
      ExplicitWidth = 344
    end
    object edtSenha: TEdit
      Left = 14
      Top = 123
      Width = 127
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
      ExplicitWidth = 121
    end
    object edtTelefone: TEdit
      Left = 14
      Top = 166
      Width = 127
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
      TabOrder = 4
      OnExit = edtTelefoneExit
      ExplicitWidth = 121
    end
    object cbxMostrarSenha: TCheckBox
      Left = 176
      Top = 126
      Width = 97
      Height = 17
      Caption = 'Mostrar Senha'
      TabOrder = 3
      OnClick = cbxMostrarSenhaClick
    end
    object btnLocalizar: TButton
      Left = 164
      Top = 226
      Width = 65
      Height = 24
      Anchors = [akTop, akRight]
      Caption = 'Localizar'
      TabOrder = 5
      OnClick = btnLocalizarClick
      ExplicitLeft = 158
    end
    object edtCidade: TEdit
      Left = 14
      Top = 281
      Width = 215
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtTelefone'
      MaxLength = 100
      ParentFont = False
      TabOrder = 6
      ExplicitWidth = 209
    end
    object edtEstado: TEdit
      Left = 283
      Top = 281
      Width = 63
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtTelefone'
      MaxLength = 10
      ParentFont = False
      TabOrder = 7
      ExplicitWidth = 57
    end
    object edtLogradouro: TEdit
      Left = 14
      Top = 333
      Width = 239
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtTelefone'
      MaxLength = 100
      ParentFont = False
      TabOrder = 8
      ExplicitWidth = 233
    end
    object edtBairro: TEdit
      Left = 283
      Top = 333
      Width = 81
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtTelefone'
      MaxLength = 100
      ParentFont = False
      TabOrder = 9
      ExplicitWidth = 75
    end
    object edtNumero: TEdit
      Left = 14
      Top = 385
      Width = 42
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtTelefone'
      MaxLength = 5
      ParentFont = False
      TabOrder = 10
      ExplicitWidth = 36
    end
    object edtComplemento: TEdit
      Left = 78
      Top = 385
      Width = 91
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtTelefone'
      MaxLength = 16
      ParentFont = False
      TabOrder = 11
      ExplicitWidth = 85
    end
    object mmReferencia: TMemo
      Left = 187
      Top = 385
      Width = 276
      Height = 60
      Anchors = [akLeft, akTop, akRight]
      TabOrder = 12
      ExplicitWidth = 270
    end
    object edtCEP: TEdit
      Left = 14
      Top = 226
      Width = 127
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtTelefone'
      MaxLength = 9
      NumbersOnly = True
      ParentFont = False
      TabOrder = 13
      OnExit = edtCEPExit
      ExplicitWidth = 121
    end
  end
  object tbCategorias: TToolBar
    Left = 0
    Top = 0
    Width = 479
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
    ExplicitWidth = 473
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
