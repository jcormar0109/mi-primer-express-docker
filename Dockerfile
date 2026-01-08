# Imagen base oficial de Node.js
FROM node:20-alpine

# Directorio de trabajo dentro de la imagen
WORKDIR /usr/src/app

# Copiamos primero los archivos de dependencias
COPY package*.json ./

# Instalamos dependencias dentro de la imagen
RUN npm install

# Copiamos el resto del código de la aplicación
COPY . .

# El servidor escuchará en el puerto 3000 dentro del contenedor
EXPOSE 3000

# Comando por defecto al arrancar el contenedor
CMD ["npm", "start"]
