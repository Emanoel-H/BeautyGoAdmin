unit uEndereco;

interface

uses
  System.SysUtils;
type
  TEndereco = class
  private
    iId: Int64;
    sCodigo: string;
    sLogradouro: string;
    sBairro: string;
    sNumero: string;
    sCep: string;
    sReferencia: string;
    sComplemento: string;
    sCidade: string;
    iCodigoIBGE: integer;
    sEstado: string;
    dLatitude: Double;
    dLongitude: Double;
  public
    property Id: Int64 read iId write iId;
    property Codigo: string read sCodigo write sCodigo;
    property Logradouro: string read sLogradouro write sLogradouro;
    property Bairro: string read sBairro write sBairro;
    property Numero: string read sNumero write sNumero;
    property Cep: string read sCep write sCep;
    property Referencia: string read sReferencia write sReferencia;
    property Cidade: string read sCidade write sCidade;
    property CodigoIBGE: integer read iCodigoIBGE write iCodigoIBGE;
    property Estado: string read sEstado write sEstado;
    property Complemento: string read sComplemento write sComplemento;
    property Latitude: Double read dLatitude write dLatitude;
    property Longitude: Double read dLongitude write dLongitude;
  end;
implementation

end.
