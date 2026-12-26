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
    lblEmail: TLabel;
    lblSenha: TLabel;
    lblTelefone: TLabel;
    lblCep: TLabel;
    edtNome: TEdit;
    edtEmail: TEdit;
    edtSenha: TEdit;
    edtTelefone: TEdit;
    cbxMostrarSenha: TCheckBox;
    btnLocalizar: TButton;
    tbCategorias: TToolBar;
    btnVoltar: TToolButton;
    btnCancelar: TToolButton;
    btnDeletar: TToolButton;
    btnAtualizar: TToolButton;
    btnInserir: TToolButton;
    btnPesquisar: TToolButton;
    btnConfirmar: TToolButton;
    lblCidade: TLabel;
    edtCidade: TEdit;
    lblEstado: TLabel;
    edtEstado: TEdit;
    lblLogradouro: TLabel;
    lblBairro: TLabel;
    edtLogradouro: TEdit;
    edtBairro: TEdit;
    edtNumero: TEdit;
    lblNumero: TLabel;
    lblComplemento: TLabel;
    edtComplemento: TEdit;
    lblReferencia: TLabel;
    mmReferencia: TMemo;
    edtCEP: TEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnVoltarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnDeletarClick(Sender: TObject);
    procedure btnAtualizarClick(Sender: TObject);
    procedure btnInserirClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure cbxMostrarSenhaClick(Sender: TObject);
    procedure edtTelefoneExit(Sender: TObject);
    procedure btnLocalizarClick(Sender: TObject);
    procedure btnPesquisarClick(Sender: TObject);
    procedure edtCEPExit(Sender: TObject);
  private
    { Private declarations }
    Cliente: TCliente;
    Service: TClienteService;
    GeocodingService: TGeocodingService;
    EnderecoResponse: TEnderecoResponse;
    function FormatarTelefone(sTelefone: string): string;
    procedure estadoInicial;
    procedure estadoEdicao;
    procedure estadoPesquisar;
    procedure limparCampos;
  public
    { Public declarations }
    procedure recebeCliente(ACliente: TCliente);
  end;

var
  frmClientesRegistrar: TfrmClientesRegistrar;

implementation

uses
  uFrmClientesPesquisar;

{$R *.dfm}

{ TfrmClientesRegistrar }

procedure TfrmClientesRegistrar.btnAtualizarClick(Sender: TObject);
begin
  estadoEdicao;
end;

procedure TfrmClientesRegistrar.btnCancelarClick(Sender: TObject);
begin
  limparCampos;
  estadoInicial;
end;

procedure TfrmClientesRegistrar.btnConfirmarClick(Sender: TObject);
begin
  Cliente.Nome                 := trim(edtNome.Text);
  Cliente.Email                := trim(edtEmail.Text);
  Cliente.Telefone             := TRegEx.Replace(trim(edtTelefone.Text), '\D', '');
  Cliente.Senha                := trim(edtSenha.Text);
  Cliente.Endereco.Cep         := TRegEx.Replace(trim(edtCEP.Text), '\D', '');
  Cliente.Endereco.Logradouro  := trim(edtLogradouro.Text);
  Cliente.Endereco.Bairro      := trim(edtBairro.Text);
  Cliente.Endereco.Estado      := trim(edtEstado.Text);
  Cliente.Endereco.Cidade      := trim(edtCidade.Text);
  Cliente.Endereco.Numero      := trim(edtNumero.Text);
  Cliente.Endereco.Complemento := trim(edtComplemento.Text);
  Cliente.Endereco.Referencia  := trim(mmReferencia.Text);

  try
    Cliente.Id := Service.Salvar(Cliente);
    estadoInicial;
  except
    on E: Exception do
    begin
      Application.MessageBox(PChar(E.Message), 'Atenção!', MB_OK + MB_ICONWARNING)
    end;
  end;
end;

procedure TfrmClientesRegistrar.btnDeletarClick(Sender: TObject);
begin
  if MessageBox(Handle, PChar('Tem certeza que deseja excluir esse Cliente?'), PChar('Atenção!'), MB_YESNO + MB_ICONQUESTION) = IDYES then
  begin
    try
      Service.Excluir(Cliente);
      limparCampos;
      estadoInicial;
    except
      on E: Exception do
      begin
        Application.MessageBox(PChar(E.Message), 'Atenção!', MB_OK + MB_ICONWARNING)
      end;
    end;
  end;
end;

procedure TfrmClientesRegistrar.btnInserirClick(Sender: TObject);
begin
  limparCampos;
  estadoEdicao;
end;

procedure TfrmClientesRegistrar.btnLocalizarClick(Sender: TObject);
begin
  try
    EnderecoResponse            := GeocodingService.Geocodificar(edtCep.Text);

    Cliente.Endereco.Cep        := EnderecoResponse.sCep;
    Cliente.Endereco.Cidade     := EnderecoResponse.sCidade;
    Cliente.Endereco.Estado     := EnderecoResponse.sEstado;
    Cliente.Endereco.Bairro     := EnderecoResponse.sBairro;
    Cliente.Endereco.Logradouro := EnderecoResponse.sLogradouro;
    Cliente.Endereco.Latitude   := EnderecoResponse.dLatitude;
    Cliente.Endereco.Longitude  := EnderecoResponse.dLongitude;
    Cliente.Endereco.CodigoIBGE := EnderecoResponse.iCodigoIBGE;

    edtCidade.Text     := Cliente.Endereco.Cidade;
    edtEstado.Text     := Cliente.Endereco.Estado;
    edtLogradouro.Text := Cliente.Endereco.Logradouro;
    edtBairro.Text     := Cliente.Endereco.Bairro;
  except
    on E: Exception do
    begin
      Application.MessageBox(PChar(E.Message), 'Atenção!', MB_OK + MB_ICONWARNING)
    end;
  end;
end;

procedure TfrmClientesRegistrar.btnPesquisarClick(Sender: TObject);
begin
  if frmClientesPesquisar = nil then
  begin
    frmClientesPesquisar := TFrmClientesPesquisar.Create(Self);
    frmClientesPesquisar.ShowModal;

    if Cliente.Id <> 0 then
      estadoPesquisar;
  end;
end;

procedure TfrmClientesRegistrar.btnVoltarClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmClientesRegistrar.cbxMostrarSenhaClick(Sender: TObject);
begin
  if cbxMostrarSenha.Checked then
    edtSenha.PasswordChar := #0
  else
    edtSenha.PasswordChar := '*';
end;

procedure TfrmClientesRegistrar.edtCEPExit(Sender: TObject);
var
  sCep: string;
begin
  sCep := TRegEx.Replace(edtCep.Text, '/D', '');
  if pnPrincipal.Enabled and (sCep.Length = 8) and (sCep <> Cliente.Endereco.Cep) then
    btnLocalizar.Click;
end;

procedure TfrmClientesRegistrar.edtTelefoneExit(Sender: TObject);
begin
  edtTelefone.Text := FormatarTelefone(edtTelefone.Text);
end;

procedure TfrmClientesRegistrar.estadoEdicao;
begin
  btnAtualizar.Enabled := false;
  btnInserir.Enabled   := false;
  btnDeletar.Enabled   := false;
  btnPesquisar.Enabled := false;
  btnCancelar.Enabled  := true;
  btnConfirmar.Enabled := true;
  pnPrincipal.Enabled  := true;

  edtNome.SetFocus;
end;

procedure TfrmClientesRegistrar.estadoInicial;
begin
  btnAtualizar.Enabled := false;
  btnInserir.Enabled   := true;
  btnDeletar.Enabled   := false;
  btnPesquisar.Enabled := true;
  btnCancelar.Enabled  := false;
  btnConfirmar.Enabled := false;
  pnPrincipal.Enabled  := false;
end;

procedure TfrmClientesRegistrar.estadoPesquisar;
begin
  btnAtualizar.Enabled := true;
  btnInserir.Enabled   := false;
  btnDeletar.Enabled   := true;
  btnPesquisar.Enabled := false;
  btnCancelar.Enabled  := true;
  btnConfirmar.Enabled := false;
  pnPrincipal.Enabled  := false;
end;

function TfrmClientesRegistrar.FormatarTelefone(sTelefone: string): string;
var
  sPattern: string;
begin
  sTelefone := TRegEx.Replace(sTelefone, '\D', '');
  sPattern  := IfThen(sTelefone.Length = 11, '(\d{2})(\d{5})(\d{4})', '(\d{2})(\d{4})(\d{4})');

  Result := TRegEx.Replace(sTelefone, sPattern, '($1) $2-$3');
end;

procedure TfrmClientesRegistrar.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if Parent <> nil then
  begin
    Action := caNone;
    Exit;
  end;

  try
    Cliente.Free;
    Service.Free;
    GeocodingService.Free;
  finally
    Action               := caFree;
    frmClientesRegistrar := nil;
  end;
end;

procedure TfrmClientesRegistrar.FormCreate(Sender: TObject);
begin
  Cliente          := TCliente.Create;
  Service          := TClienteService.Create(dmConexao.FDConnection);
  GeocodingService := TGeocodingService.Create;
end;

procedure TfrmClientesRegistrar.FormShow(Sender: TObject);
begin
  btnVoltar.Visible := Parent = nil;
  estadoInicial;
end;

procedure TfrmClientesRegistrar.limparCampos;
begin
  Cliente.Id                   := 0;
  Cliente.Nome                 := '';
  Cliente.Telefone             := '';
  Cliente.Email                := '';
  Cliente.Senha                := '';
  Cliente.Codigo               := '';
  Cliente.Endereco.Id          := 0;
  Cliente.Endereco.CodigoIBGE  := 0;
  Cliente.Endereco.Latitude    := 0;
  Cliente.Endereco.Longitude   := 0;
  Cliente.Endereco.Complemento := '';
  Cliente.Endereco.Cep         := '';
  Cliente.Endereco.Logradouro  := '';
  Cliente.Endereco.Bairro      := '';
  Cliente.Endereco.Cidade      := '';
  Cliente.Endereco.Estado      := '';
  Cliente.Endereco.Numero      := '';
  Cliente.Endereco.Referencia  := '';

  edtNome.Text                 := '';
  edtEmail.Text                := '';
  edtSenha.Text                := '';
  edtTelefone.Text             := '';
  edtCEP.Text                  := '';
  edtLogradouro.Text           := '';
  edtCidade.Text               := '';
  edtEstado.Text               := '';
  edtNumero.Text               := '';
  edtComplemento.Text          := '';
  edtBairro.Text               := '';

  mmReferencia.Clear;
end;

procedure TfrmClientesRegistrar.recebeCliente(ACliente: TCliente);
begin
  edtSenha.Text := '';

  Cliente.Id                   := ACliente.Id;
  Cliente.Nome                 := ACliente.Nome;
  Cliente.Email                := ACliente.Email;
  Cliente.Telefone             := ACliente.Telefone;
  Cliente.Endereco.Id          := ACliente.Endereco.Id;
  Cliente.Endereco.Complemento := ACliente.Endereco.Complemento;
  Cliente.Endereco.Cep         := ACliente.Endereco.Cep;
  Cliente.Endereco.Latitude    := ACliente.Endereco.Latitude;
  Cliente.Endereco.Longitude   := ACliente.Endereco.Longitude;
  Cliente.Endereco.Logradouro  := ACliente.Endereco.Logradouro;
  Cliente.Endereco.Bairro      := ACliente.Endereco.Bairro;
  Cliente.Endereco.Cidade      := ACliente.Endereco.Cidade;
  Cliente.Endereco.Estado      := ACliente.Endereco.Estado;
  Cliente.Endereco.Numero      := ACliente.Endereco.Numero;
  Cliente.Endereco.CodigoIBGE  := ACliente.Endereco.CodigoIBGE;
  Cliente.Endereco.Referencia  := ACliente.Endereco.Referencia;

  edtNome.Text                 := Cliente.Nome;
  edtEmail.Text                := Cliente.Email;
  edtTelefone.Text             := FormatarTelefone(Cliente.Telefone);
  edtCEP.Text                  := Cliente.Endereco.Cep;
  edtCidade.Text               := Cliente.Endereco.Cidade;
  edtEstado.Text               := Cliente.Endereco.Estado;
  edtLogradouro.Text           := Cliente.Endereco.Logradouro;
  edtBairro.Text               := Cliente.Endereco.Bairro;
  edtNumero.Text               := Cliente.Endereco.Numero;
  edtComplemento.Text          := Cliente.Endereco.Complemento;
  mmReferencia.Text            := Cliente.Endereco.Referencia;
end;

end.
