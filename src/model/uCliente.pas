unit uCliente;

interface

uses
  System.SysUtils, uEndereco;
type
  TCliente = class
    private
      iId: Int64;
      sNome: string;
      sCodigo: string;
      sEmail: string;
      sTelefone: string;
      sSenha: string;
      Endereco: TEndereco;
    public
      constructor Create();

      property Id: Int64 read iId write iId;
      property Nome: string read sNome write sNome;
      property Codigo: string read sCodigo write sCodigo;
      property Email: string read sEmail write sEmail;
      property Telefone: string read sTelefone write sTelefone;
      property Senha: string read sSenha write sSenha;
      property Endereco: TEndereco read Endereco write Endereco;
  end;
implementation

{ TCliente }

constructor TCliente.Create;
begin
  Endereco := TEndereco.Create;
end;

end.
