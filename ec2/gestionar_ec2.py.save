import boto3
import sys

ec2 = boto3.client('ec2')

def listar():
    response = ec2.describe_instances()
    for r in response['Reservations']:
        for i in r['Instances']:
            print(i['InstanceId'], i['State']['Name'])

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Uso: python3 gestionar_ec2.py listar")
    elif sys.argv[1] == "listar":
        listar()
