from flask import Flask, render_template, request
import xml.etree.ElementTree as ET
from pystray import Icon, MenuItem, Menu
from PIL import Image, ImageDraw
import threading
import time
import sys
import mysql.connector  # Biblioteca para conexão com o MySQL
import os  # Biblioteca para manipulação de arquivos

app = Flask(__name__)

# Definir o namespace para usar nas buscas
NS = {'ns': 'http://www.hikvision.com/ver20/XMLSchema'}

# Dados que serão exibidos na página
dados_placas = []

# Configurações do banco de dados MySQL
DB_CONFIG = {
    'host': 'localhost',
    'user': 'root',
    'password': 'caio2010',
    'database': 'estacionamento'
}

def inserir_placa_no_banco(data, cor_placa, placa, tipo_veiculo, modelo, cor, marca):
    """Insere uma nova placa no banco de dados."""
    try:
        # Conectar ao banco de dados
        conn = mysql.connector.connect(**DB_CONFIG)
        cursor = conn.cursor()

        # Inserir os dados na tabela coletaplacas
        sql = """
        INSERT INTO coletaplacas (datahora, cordaplaca, placa, tipoveiculo, modelo, cor, marca)
        VALUES (%s, %s, %s, %s, %s, %s, %s)
        """
        
        cursor.execute(sql, (data, cor_placa, placa, tipo_veiculo, modelo, cor, marca))
        
        # Confirmar a inserção
        conn.commit()

    except mysql.connector.Error as err:
        print(f"Erro ao inserir no banco de dados: {err}")
    finally:
        if conn.is_connected():
            cursor.close()
            conn.close()

@app.route('/get_placas', methods=['GET'])
def get_placas():
    """Retorna os dados das placas em formato JSON para a atualização da página."""
    return {"placas": dados_placas}

@app.route('/')
def index():
    """Página principal que exibe as placas recebidas."""
    return render_template('index.html', placas=dados_placas)

@app.route('/receive_plate', methods=['POST'])
def receive_plate():
    """Recebe e exibe as informações de placa e veículo a partir de um arquivo XML."""
    if request.content_type.startswith('multipart/form-data'):
        xml_file = request.files.get('anpr.xml')  # Nome do campo conforme a requisição
        image_file = request.files.get('vehiclePicture.jpg')  # Nome do campo conforme a requisição

        if xml_file and image_file:
            try:
                # Faz o parsing do arquivo XML
                xml_content = xml_file.read().decode('utf-8')
                tree = ET.ElementTree(ET.fromstring(xml_content))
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
                
                # Formatar a data
                if date_time != "Não encontrado":
                    date_time = date_time.replace('T', ' ')
                    date_time = date_time.split(' ')[0] + ' ' + date_time.split(' ')[1].split('-')[0]

                # Se a placa for diferente de "unknown" ou "######", adicione à lista de dados e insira no banco
                if license_plate.lower() != "unknown" and license_plate.lower() != "######":
                    dados_placas.insert(0, {  # Adiciona no topo da lista
                        "data": date_time,
                        "cor_placa": plate_color,
                        "placa": license_plate,
                        "tipo": vehicle_type,
                        "modelo": vehicle_model,
                        "cor": vehicle_color,
                        "marca": vehicle_marca
                    })

                    # Inserir no banco de dados
                    inserir_placa_no_banco(date_time, plate_color, license_plate, vehicle_type, vehicle_model, vehicle_color, vehicle_marca)

                    # Criar o diretório de destino se não existir
                    save_path = f"C:\\camera\\images"
                    if not os.path.exists(save_path):
                        os.makedirs(save_path)

                    # Salvar a imagem com o nome da placa
                    image_filename = os.path.join(save_path, f"{license_plate}.jpg")
                    image_file.save(image_filename)

                return "OK", 200
            except Exception as e:
                return f"Erro ao processar o XML: {str(e)}", 400
        else:
            return "Nenhum arquivo XML ou imagem encontrado na requisição.", 400
    return "Tipo de conteúdo inválido.", 415

# Função para criar o ícone de bandeja
def create_image():
    image = Image.new('RGB', (64, 64), (255, 255, 255))
    draw = ImageDraw.Draw(image)
    draw.rectangle((0, 0, 64, 64), fill="blue")
    return image

def exit_action(icon, item):
    icon.stop()
    sys.exit()

def start_flask():
    """Função para rodar o Flask em segundo plano."""
    app.run(host='0.0.0.0', port=5000)

def run_icon():
    """Cria e exibe o ícone da bandeja."""
    icon = Icon("test")
    icon.icon = create_image()
    icon.menu = Menu(MenuItem("Sair", exit_action))
    icon.run()

if __name__ == '__main__':
    flask_thread = threading.Thread(target=start_flask)
    flask_thread.daemon = True
    flask_thread.start()

    run_icon()
