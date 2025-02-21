# Configuramos el proveedor de AWS
provider "aws" {
  region = var.region
}


# Creamos un grupo de seguridad
resource "aws_security_group" "fronteng_sg" {
  name        = "fronteng_sg"
  description = "Grupo de seguridad para la instancia de ejemplo 02"

  # Reglas de entrada para permitir el tráfico SSH, HTTP y HTTPS
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Reglas de salida para permitir todas las conexiones salientes
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}



# Creamos un grupo de seguridad
resource "aws_security_group" "backend_sg" {
  name        = "backend_sg"
  description = "Grupo de seguridad para la instancia de ejemplo 02"

  # Reglas de entrada para permitir el tráfico SSH, HTTP y HTTPS
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Reglas de salida para permitir todas las conexiones salientes
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}


# Creamos un grupo de seguridad
resource "aws_security_group" "nfs_sg" {
  name        = "nfs_sg"
  description = "Grupo de seguridad para la instancia de ejemplo 02"

  # Reglas de entrada para permitir el tráfico SSH, HTTP y HTTPS
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 2049
    to_port     = 2049
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Reglas de salida para permitir todas las conexiones salientes
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}



# Creamos una instancia EC2
resource "aws_instance" "frontend1" {
  ami             = var.ami_id
  instance_type   = var.instance_type
  key_name        = var.key_name
  security_groups = [aws_security_group.fronteng_sg.name]

  tags = {
    Name = "frontend1"
  }
}


# Creamos una instancia EC2
resource "aws_instance" "frontend2" {
  ami             = var.ami_id
  instance_type   = var.instance_type
  key_name        = var.key_name
  security_groups = [aws_security_group.fronteng_sg.name]

  tags = {
    Name = "frontend2"
  }
}


# Creamos una instancia EC2
resource "aws_instance" "backend" {
  ami             = var.ami_id
  instance_type   = var.instance_type
  key_name        = var.key_name
  security_groups = [aws_security_group.backend_sg.name]

  tags = {
    Name = "backend"
  }
}


# Creamos una instancia EC2
resource "aws_instance" "balanceador" {
  ami             = var.ami_id
  instance_type   = var.instance_type
  key_name        = var.key_name
  security_groups = [aws_security_group.fronteng_sg.name]

  tags = {
    Name = "balanceador"
  }
}

# Creamos una instancia EC2
resource "aws_instance" "nfs" {
  ami             = var.ami_id
  instance_type   = var.instance_type
  key_name        = var.key_name
  security_groups = [aws_security_group.nfs_sg.name]

  tags = {
    Name = "nfs"
  }
}


# Creamos una IP elástica y la asociamos a la instancia
resource "aws_eip" "ip_elastica1" {
  instance = aws_instance.frontend1.id
}

# Mostramos la IP pública de la instancia
output "elastic_ip1" {
  value = aws_eip.ip_elastica1.public_ip
}


# Creamos una IP elástica y la asociamos a la instancia
resource "aws_eip" "ip_elastica2" {
  instance = aws_instance.frontend2.id
}

# Mostramos la IP pública de la instancia
output "elastic_ip2" {
  value = aws_eip.ip_elastica2.public_ip
}

# Creamos una IP elástica y la asociamos a la instancia
resource "aws_eip" "ip_elastica3" {
  instance = aws_instance.backend.id
}

# Mostramos la IP pública de la instancia
output "elastic_ip3" {
  value = aws_eip.ip_elastica3.public_ip
}

# Creamos una IP elástica y la asociamos a la instancia
resource "aws_eip" "ip_elastica4" {
  instance = aws_instance.balanceador.id
}

# Mostramos la IP pública de la instancia
output "elastic_ip4" {
  value = aws_eip.ip_elastica4.public_ip
}

# Creamos una IP elástica y la asociamos a la instancia
resource "aws_eip" "ip_elastica5" {
  instance = aws_instance.nfs.id
}

# Mostramos la IP pública de la instancia
output "elastic_ip5" {
  value = aws_eip.ip_elastica5.public_ip
}





























