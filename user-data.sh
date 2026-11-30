
#!/bin/bash

# Registrar la salida del script para facilitar el diagnóstico
exec > /var/log/user-data.log 2>&1
set -eux

# Instalar Apache
dnf install -y httpd

# Crear la página web
mkdir -p /var/www/html

cat > /var/www/html/index.html <<'EOF'
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>EcoMarket - AWS</title>
</head>
<body>
    <h1>EcoMarket - Servidor Web AWS</h1>
    <p>El servidor web Apache está funcionando correctamente.</p>
    <p>Arquitectura: AWS - Alta disponibilidad.</p>
    <p>Servidor desplegado mediante Auto Scaling Group.</p>
</body>
</html>
EOF

# Configurar e iniciar Apache
systemctl enable httpd
systemctl start httpd

# Comprobar que Apache responde
curl -f http://localhost/
