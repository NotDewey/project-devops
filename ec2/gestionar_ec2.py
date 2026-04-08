import boto3
import sys

ec2 = boto3.client('ec2')

def listar():
    response = ec2.describe_instances()
    for r in response['Reservations']:
        for i in r['Instances']:
            print(i['InstanceId'], i['State']['Name'])

# Función para iniciar instancia
def iniciar(instance_id):
    ec2.start_instances(InstanceIds=[instance_id])
    print(f"Iniciando {instance_id}")

# Función para detener instancia
def detener(instance_id):
    ec2.stop_instances(InstanceIds=[instance_id])
    print(f"Deteniendo {instance_id}")

# Función para terminar instancia
def terminar(instance_id):
    ec2.terminate_instances(InstanceIds=[instance_id])
    print(f"Terminando {instance_id}")

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Uso: python3 gestionar_ec2.py [listar|iniciar|detener|terminar] [instance_id]")
        sys.exit(1)

    accion = sys.argv[1]

    if accion == "listar":
        listar()
    elif len(sys.argv) < 3:
        print("Debes proporcionar un instance_id")
        sys.exit(1)
    else:
        instance_id = sys.argv[2]

        if accion == "iniciar":
            iniciar(instance_id)
        elif accion == "detener":
            detener(instance_id)
        elif accion == "terminar":
            terminar(instance_id)
        else:
            print("Acción no válida")
