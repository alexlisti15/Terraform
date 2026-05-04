# Proyecto Terraform AWS

## Descripción

Este proyecto de Terraform crea una infraestructura básica en AWS, incluyendo una VPC, una subred, un grupo de seguridad y una instancia EC2.

## Recursos creados

- **VPC**: Con bloque CIDR 192.168.1.0/24, etiquetada como "tf-vpc_alex".
- **Subred**: En la zona de disponibilidad us-east-1a, con bloque CIDR 192.168.1.0/26, etiquetada como "tf-subred".
- **Grupo de Seguridad**: Permite tráfico entrante en el puerto 80 desde cualquier IP (0.0.0.0/0), nombrado "gs_migrupo".
- **Instancia EC2**: Tipo t3.micro, con AMI ami-0ed094fb1304fd857, clave SSH "vockey", asociada a la subred y grupo de seguridad, con IP pública asignada, etiquetada como "Ec2Instance".

## Prerrequisitos

- Terraform instalado (versión 1.0 o superior recomendada).
- AWS CLI configurado con credenciales válidas y región por defecto us-east-1.
- Una clave SSH llamada "vockey" existente en tu cuenta de AWS.

## Uso

1. **Inicializar el proyecto**:
   ```
   terraform init
   ```

2. **Revisar el plan de cambios**:
   ```
   terraform plan
   ```

3. **Aplicar los cambios**:
   ```
   terraform apply
   ```

4. **Destruir la infraestructura** (opcional, cuando ya no se necesite):
   ```
   terraform destroy
   ```

## Notas

- Asegúrate de tener permisos suficientes en AWS para crear VPC, subredes, grupos de seguridad e instancias EC2.
- La instancia EC2 tendrá una IP pública asignada, por lo que podrás acceder a ella vía SSH usando la clave "vockey".
- El grupo de seguridad permite acceso HTTP en el puerto 80, pero no SSH (puerto 22). Si necesitas SSH, considera agregar una regla adicional.
- Revisa los costos asociados en AWS, ya que crear instancias EC2 genera cargos.

## Variables y Outputs

Este archivo no define variables ni outputs personalizados. Si deseas parametrizar el código, puedes agregar variables en un archivo `variables.tf` y outputs en `outputs.tf`.