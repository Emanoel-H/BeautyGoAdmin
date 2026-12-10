unit uFrmClientes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.StdCtrls, System.Math,
  Vcl.ExtCtrls, System.RegularExpressions, System.StrUtils, uCliente, uClienteService,
  uDmConexao, Vcl.NumberBox, System.Net.HttpClient, System.JSON, System.NetEncoding, uGeocodingService;

type
  TfrmClientesRegistrar = class(TForm)
    pnPrincipal: TPanel;
    lblName: TLabel;
    lblBio: TLabel;
    lblEmail: TLabel;
    lblSenha: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    lblLatitude: TLabel;
    Label3: TLabel;
    edtNome: TEdit;
    mmBio: TMemo;
    edtEmail: TEdit;
    edtSenha: TEdit;
    edtTelefone: TEdit;
    cbxMostrarSenha: TCheckBox;
    edtEndereco: TEdit;
    btnLocalizar: TButton;
    edtLatitude: TEdit;
    edtLongitude: TEdit;
    tbCategorias: TToolBar;
    btnVoltar: TToolButton;
    btnCancelar: TToolButton;
    btnDeletar: TToolButton;
    btnAtualizar: TToolButton;
    btnInserir: TToolButton;
    btnPesquisar: TToolButton;
    btnConfirmar: TToolButton;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmClientesRegistrar: TfrmClientesRegistrar;

implementation

{$R *.dfm}

end.
