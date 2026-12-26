from flask import Flask, request
import xml.etree.ElementTree as ET

app = Flask(__name__)

@app.route('/receive_plate', methods=['POST'])
def receive_plate():
    """Recebe e exibe a placa capturada pela câmera."""
    
    # Log do tipo de conteúdo e corpo da requisição
    content_type = request.content_type
    print(f"Content-Type: {content_type}")
    print(f"Request Data: {request.data.decode('utf-8')}")

    if content_type == 'application/xml':
        try:
            xml_data = request.data  # Recebe os dados XML brutos
            root = ET.fromstring(xml_data)  # Faz o parsing do XML
            plate = root.find('plateNumber').text  # Extrai o número da placa
            if plate:
                print(f"Placa detectada: {plate}")  # Exibe a placa na tela
                return {"status": "success", "message": "Plate displayed"}, 200
        except Exception as e:
            print(f"Erro ao processar o XML: {str(e)}")
            return {"status": "error", "message": f"Error processing XML: {str(e)}"}, 400

    return {"status": "error", "message": "Invalid content type"}, 415

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
