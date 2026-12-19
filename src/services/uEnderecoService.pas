unit uEnderecoService;

interface

uses
  System.SysUtils, IRepositorio, uEndereco, FireDAC.Comp.Client, uEnderecoDAO,
  Vcl.Forms, Winapi.Windows;

type
  TEnderecoService = class

  private
    FDAO: Repositorio<TEndereco>;
  public
    constructor Create(AConexao: TFDConnection);
    destructor Destroy; override;

    function Salvar(AEndereco: TEndereco): Int64;
  end;

implementation

{ TEnderecoService }

constructor TEnderecoService.Create(AConexao: TFDConnection);
begin
  FDAO := TEnderecoDAO.Create(AConexao);
end;

destructor TEnderecoService.Destroy;
begin

  inherited;
end;

function TEnderecoService.Salvar(AEndereco: TEndereco): Int64;
begin
  if AEndereco.CEP = '' then
    raise Exception.Create('Informe o CEP do Cliente!');

  if AEndereco.Logradouro = '' then
    raise Exception.Create('Informe o Logradouro do Cliente!');

  if AEndereco.Bairro = '' then
    raise Exception.Create('Informe o Bairro do Cliente!');

  if AEndereco.Id = 0 then
    AEndereco.Id := FDAO.Inserir(AEndereco)
  else
    FDAO.Atualizar(AEndereco);

  Result := AEndereco.Id;
end;

end.
