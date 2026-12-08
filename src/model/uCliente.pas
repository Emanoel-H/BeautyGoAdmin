unit uCliente;

interface

uses
  System.SysUtils;
type
  TCliente = class
    private
      iId: Int64;
      sNome: string;
      sCodigo: string;
      sEmail: string;
      sTelefone: string;
      sSenha: string;
      dLatitude: Double;
      dLongitude: Double;
      sEndereco: string;
    public
      property Id: Int64 read iId write iId;
      property Nome: string read sNome write sNome;
      property Codigo: string read sCodigo write sCodigo;
      property Email: string read sEmail write sEmail;
      property Telefone: string read sTelefone write sTelefone;
      property Senha: string read sSenha write sSenha;
      property Latitude: Double read dLatitude write dLatitude;
      property Longitude: Double read dLongitude write dLongitude;
      property Endereco: string read sEndereco write sEndereco;
  end;
implementation

end.
