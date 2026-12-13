unit uEnderecoDAO;

interface

uses
  System.SysUtils, IRepositorio, uEndereco, System.Generics.Collections, uDmConexao,
  FireDAC.Comp.Client, FireDAC.Comp.DataSet, FireDAC.Stan.Param, FireDAC.Phys.PG, DB,
  Classes, System.RegularExpressions, System.StrUtils;
type
  TEnderecoDAO = class(TInterfacedObject, IRepositorio.Repositorio<TEndereco>)
  private
    FConexao: TFDConnection;
  public
    constructor Create(AConexao: TFDConnection);

      function Inserir(AEntidade: TEndereco): int64;
      procedure Atualizar(AEntidade: TEndereco);
      procedure Deletar(AEntidade: TEndereco);
      function BuscarPorCodigo(ACodigo: string): TEndereco;
      function Listar(AEntidade: TEndereco): TFDQuery;
      function Existe(AEntidade: TEndereco): boolean;
  end;

implementation

{ TEnderecoDAO }

procedure TEnderecoDAO.Atualizar(AEntidade: TEndereco);
var
  sSQL: string;
  fSet: TFDQuery;
begin
  fSet := TFDQuery.Create(nil);
  try
    fSet.Connection := FConexao;

    sSQL := 'UPDATE enderecos SET        '+
            'logradouro = :logradouro,   '+
            'bairro = :bairro,           '+
            'numero = :numero,           '+
            'cep = :cep,                 '+
            'referencia = :referencia,   '+
            'cidade = :cidade,           '+
            'codigo_ibge = :codigo_ibge, '+
            'estado = :estado,           '+
            'longitude = :longitude,     '+
            'latitude = :latitude        '+
            'WHERE id = :id              ';

    fSet.Close;
    fSet.SQL.Clear;
    fSet.SQL.Text := sSQL;
    fSet.ParamByName('logradouro').AsString  := AEntidade.Logradouro;
    fSet.ParamByName('bairro').AsString      := AEntidade.Bairro;
    fSet.ParamByName('numero').AsString      := AEntidade.Numero;
    fSet.ParamByName('cep').AsString         := AEntidade.Cep;
    fSet.ParamByName('cidade').AsString      := AEntidade.Cidade;
    fSet.ParamByName('codigo_ibge').AsString := AEntidade.CodigoIBGE;
    fSet.ParamByName('estado').AsString      := AEntidade.Estado;
    fSet.ParamByName('longitude').AsFloat    := AEntidade.Longitude;
    fSet.ParamByName('latitude').AsFloat     := AEntidade.Latitude;
    fSet.ParamByName('id').AsInteger         := AEntidade.Id;
    fSet.ExecSQL;
  finally
    fSet.Close;
    fSet.Free;
  end;
end;

function TEnderecoDAO.BuscarPorCodigo(ACodigo: string): TEndereco;
var
  sSQL: string;
  fGet: TFDQuery;
  Endereco: TEndereco;
begin
  fGet := TFDQuery.Create(nil);
  try
    fGet.Connection := FConexao;

    sSQL := 'SELECT               '+
            'id,                  '+
            'code as codigo,      '+
            'logradouro,          '+
            'bairro,              '+
            'numero,              '+
            'cep,                 '+
            'cidade,              '+
            'codigo_ibge,         '+
            'estado,              '+
            'latitude,            '+
            'longitude            '+
            'FROM enderecos       '+
            'WHERE code = :codigo ';

    fGet.Close;
    fGet.SQL.Clear;
    fGet.SQL.Text := sSQL;
    fGet.ParamByName('codigo').AsString := ACodigo;
    fGet.Open;

    if not fGet.IsEmpty then
    begin
      Endereco                   := TEndereco.Create;
      Endereco.Id                := fGet.FieldByName('id').AsInteger;
      Endereco.Codigo            := fGet.FieldByName('codigo').AsString;
      Endereco.Logradouro        := fGet.FieldByName('logradouro').AsString;
      Endereco.Bairro            := fGet.FieldByName('bairro').AsString;
      Endereco.Numero            := fGet.FieldByName('numero').AsString;
      Endereco.Cep               := fGet.FieldByName('cep').AsString;
      Endereco.Cidade            := fGet.FieldByName('cidade').AsString;
      Endereco.CodigoIBGE        := fGet.FieldByName('codigo_ibge').AsString;
      Endereco.Estado            := fGet.FieldByName('estado').AsString;
      Endereco.Latitude          := fGet.FieldByName('latitude').AsFloat;
      Endereco.Longitude         := fGet.FieldByName('longitude').AsFloat;

      Result := Endereco;
    end;

  finally
    fGet.Close;
    fGet.Free;
  end;
end;

constructor TEnderecoDAO.Create(AConexao: TFDConnection);
begin
  FConexao := AConexao;
end;

procedure TEnderecoDAO.Deletar(AEntidade: TEndereco);
var
  sSQL: string;
  fSet: TFDQuery;
begin
  fSet := TFDQuery.Create(nil);
  try
    fSet.Connection := FConexao;

    sSQL := 'DELETE FROM enderecos WHERE id = :id ';

    fSet.Close;
    fSet.SQL.Clear;
    fSet.SQL.Text := sSQL;
    fSet.ParamByName('id').AsInteger := AEntidade.Id;
    fSet.ExecSQL;
  finally
    fSet.Close;
    fSet.Free;
  end;
end;

//function TEnderecoDAO.Existe(AEntidade: TEndereco): boolean;
//begin
//
//end;

function TEnderecoDAO.Inserir(AEntidade: TEndereco): int64;
var
  sSQL: string;
  fSet: TFDQuery;
begin
  fSet := TFDQuery.Create(nil);
  try
    fSet.Connection := FConexao;

    sSQL := 'INSERT INTO enderecos                                  '+
            '(logradouro, bairro, numero, referencia, cidade,       '+
            'codigo_ibge, estado, longitude, latitude )             '+
            'VALUES(:logradouro,  :bairro, :numero, :referencia,    '+
            ':cidade, :codigo_ibge, :estado, :longitude, :latitude) '+
            'RETURNING id;                                          ';

    fSet.Close;
    fSet.SQL.Clear;
    fSet.SQL.Text := sSQL;
    fSet.ParamByName('logradouro').AsString  := AEntidade.Logradouro;
    fSet.ParamByName('bairro').AsString      := AEntidade.Bairro;
    fSet.ParamByName('numero').AsString      := AEntidade.Numero;
    fSet.ParamByName('referencia').AsString  := AEntidade.Referencia;
    fSet.ParamByName('cidade').AsString      := AEntidade.Cidade;
    fSet.ParamByName('codigo_ibge').AsString := AEntidade.CodigoIBGE;
    fSet.ParamByName('estado').AsString := AEntidade.Estado;
    fSet.ParamByName('longitude').AsFloat    := AEntidade.Longitude;
    fSet.ParamByName('latidade').AsFloat     := AEntidade.Latitude;
    fSet.Open;

    Result := fSet.FieldByName('id').AsLargeInt;
  finally
    fSet.Close;
    fSet.Free;
  end;
end;

function TEnderecoDAO.Listar(AEntidade: TEndereco): TFDQuery;
begin

end;

end.
