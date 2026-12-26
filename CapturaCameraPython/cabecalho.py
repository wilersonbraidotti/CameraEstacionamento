from flask import Flask, request

app = Flask(__name__)

@app.route('/receive_plate', methods=['POST'])
def receive_plate():
    """Recebe e exibe a placa capturada pela câmera."""

    # Verifica se o tipo de conteúdo é multipart/form-data
    if request.content_type.startswith('multipart/form-data'):
        # Log de todos os dados recebidos para depuração
        print("Form Data:", request.form)
        print("File Data:", request.files)

    for file_name, file_storage in request.files.items():
        print(f"Arquivo recebido: {file_name}")

        # Tenta acessar o campo da placa
        plate = request.form.get('plateNumber')  # Ajuste o nome do campo conforme o esperado pela câmera

        if plate:
            print(f"Placa detectada: {plate}")  # Exibe a placa na tela
            return {"status": "success", "message": "Plate displayed"}, 200
        else:
            return {"status": "error", "message": "Plate number not found in form data"}, 400

    return {"status": "error", "message": "Invalid content type"}, 415

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)