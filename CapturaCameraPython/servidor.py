from flask import Flask, request
import xml.etree.ElementTree as ET

app = Flask(__name__)

# Definir o namespace para usar nas buscas
NS = {'ns': 'http://www.hikvision.com/ver20/XMLSchema'}

@app.route('/receive_plate', methods=['POST'])
def receive_plate():
    """Recebe e exibe as informações de placa e veículo a partir de um arquivo XML."""

    # Verifica se o tipo de conteúdo é multipart/form-data
    if request.content_type.startswith('multipart/form-data'):
        # Extrai o arquivo XML enviado
        xml_file = request.files.get('anpr.xml')  # Nome do campo conforme a requisição
        if xml_file:
            try:
                # Faz o parsing do arquivo XML
                xml_content = xml_file.read().decode('utf-8')  # Lê e decodifica o XML
                tree = ET.ElementTree(ET.fromstring(xml_content))  # Faz o parsing com o conteúdo recebido
                root = tree.getroot()

                # Função para extrair texto de elementos com verificação
                def get_text(xpath):
                    element = root.find(xpath, NS)
                    return element.text if element is not None else "Não encontrado"

                # Procurando as informações desejadas com o namespace no XPath
                date_time = get_text('.//ns:dateTime')
                plate_color = get_text('.//ns:plateColor')
                license_plate = get_text('.//ns:licensePlate')
                vehicle_type = get_text('.//ns:vehicleType')
                vehicle_model = get_text('.//ns:vehileModel')
                vehicle_color = get_text('.//ns:color')
                vehicle_marca = get_text('.//ns:vehicleLogoRecog')

                # Se a placa for 'unknown', não mostra nada na tela
                if license_plate == "unknown":
                    return "", 200  # Retorna uma resposta vazia sem exibir nada

                # Formatar a data para remover a letra 'T' e substituir por espaço
                # Além de remover o fuso horário (tudo após o T)
                if date_time != "Não encontrado":
                    date_time = date_time.replace('T', ' ')  # Substitui T por espaço
                    # Remover a parte do fuso horário
                    date_time = date_time.split(' ')[0] + ' ' + date_time.split(' ')[1].split('-')[0]

                # Mostrar as informações extraídas
                print(f"Data: {date_time}")
                print(f"Cor da Placa: {plate_color}")
                print(f"Placa: {license_plate}")
                print(f"Tipo: {vehicle_type}")
                print(f"Modelo: {vehicle_model}")
                print(f"Marca: {vehicle_marca}")
                print(f"Cor: {vehicle_color}")

                # Retornar as informações como resposta JSON
                return {
                    "status": "success",
                    "data": {
                        "dateTime": date_time,
                        "plateColor": plate_color,
                        "licensePlate": license_plate,
                        "vehicleType": vehicle_type,
                        "vehicleModel": vehicle_model,
                        "vehicleMarca": vehicle_marca,
                        "vehicleColor": vehicle_color
                    }
                }, 200

            except Exception as e:
                print(f"Erro ao processar o XML: {str(e)}")  # Log detalhado do erro
                return {"status": "error", "message": f"Error processing XML: {str(e)}"}, 400
        else:
            print("Nenhum arquivo XML encontrado na requisição.")  # Log caso o arquivo XML não tenha sido enviado
            return {"status": "error", "message": "No XML file found in request"}, 400

    print("Tipo de conteúdo inválido.")  # Log para quando o tipo de conteúdo não for multipart/form-data
    return {"status": "error", "message": "Invalid content type"}, 415

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
