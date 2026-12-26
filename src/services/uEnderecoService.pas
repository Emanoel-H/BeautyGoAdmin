unit uEnderecoService;

interface

uses
  System.SysUtils, uEndereco, FireDAC.Comp.Client, uEnderecoDAO,
  Vcl.Forms, Winapi.Windows;

type
  TEnderecoService = class

  private
    FDAO: TEnderecoDAO;
  public
    constructor Create(AConexao: TFDConnection);
    destructor Destroy; override;

    function Salvar(AEndereco: TEndereco): Int64;
    procedure Excluir(AEndereco: TEndereco);
  end;

implementation

{ TEnderecoService }

constructor TEnderecoService.Create(AConexao: TFDConnection);
begin
  FDAO := TEnderecoDAO.Create(AConexao);
end;

destructor TEnderecoService.Destroy;
begin
  FDAO.Free;
  inherited;
end;

procedure TEnderecoService.Excluir(AEndereco: TEndereco);
begin
  FDAO.Deletar(AEndereco);
end;

function TEnderecoService.Salvar(AEndereco: TEndereco): Int64;
begin
  if AEndereco.CEP = '' then
    raise Exception.Create('Informe o CEP!');

  if AEndereco.Logradouro = '' then
    raise Exception.Create('Informe o Logradouro!');

  if AEndereco.Bairro = '' then
    raise Exception.Create('Informe o Bairro!');

  if (AEndereco.Latitude = 0) or (AEndereco.Longitude = 0) then
    raise Exception.Create('A Latitude e Longitude devem ser diferentes de 0!');

  if AEndereco.Id = 0 then
    AEndereco.Id := FDAO.Inserir(AEndereco)
  else
    FDAO.Atualizar(AEndereco);

  Result := AEndereco.Id;
end;

end.
