import requests
from requests.auth import HTTPBasicAuth, HTTPDigestAuth
import xmltodict
import json
from urllib.parse import urljoin

def response_parser(response, present='dict'):
    """ Convert Hikvision results """
    result = response.text
    if present == 'dict':
        return json.loads(json.dumps(xmltodict.parse(result)))
    else:
        return result

class Client:
    def __init__(self, host, login=None, password=None, timeout=3, isapi_prefix='ISAPI'):
        self.host = host
        self.login = login
        self.password = password
        self.timeout = float(timeout)
        self.isapi_prefix = isapi_prefix
        self.req = self._check_session()

    def _check_session(self):
        """Check the connection with device"""
        full_url = urljoin(self.host, self.isapi_prefix + '/System/status')
        session = requests.session()
        session.auth = HTTPBasicAuth(self.login, self.password)
        response = session.get(full_url)
        if response.status_code == 401:
            session.auth = HTTPDigestAuth(self.login, self.password)
            response = session.get(full_url)
        response.raise_for_status()
        return session

    def getNumberPlates(self):
        full_url = urljoin(self.host, self.isapi_prefix + '/Traffic/channels/1/vehicleDetect/plates')
        payload = "<AfterTime><picTime>2024-11-01T00:00:00Z</picTime></AfterTime>"
        response = self.req.post(url=full_url, timeout=self.timeout, data=payload)
        response.raise_for_status()  # Para detectar falhas na requisição
        return response

# Credenciais e host
cam = Client('http://192.168.0.127', 'admin', 'ba223030')

# Chamada da função para obter placas
try:
    res = cam.getNumberPlates()
    print("Resposta da API:")
    print(res.text)  # Mostra o XML/JSON de resposta
    print("\nResposta processada:")
    print(response_parser(res))  # Converte para dict e exibe
except requests.exceptions.RequestException as e:
    print(f"Erro ao consultar a câmera: {e}")