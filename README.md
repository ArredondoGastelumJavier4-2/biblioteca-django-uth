# 📚 Sistema de Biblioteca – Django & MySQL

Proyecto académico desarrollado como parte de la **Unidad 1** de la materia  
**Aplicaciones Web Orientadas a Servicios (DSM 5-2)**.

El sistema permite la gestión básica de una biblioteca, incluyendo autores, libros, categorías, editoriales y préstamos, utilizando el framework Django y una base de datos MySQL.

---

## 👨‍🏫 Docente
**Mtro. Bernal Prado**  
Universidad Tecnológica de Hermosillo (UTH)

---

## 👨‍💻 Alumno
**Francisco Javier Arredondo Gastélum**  
DSM 5-2

---

## 🛠️ Tecnologías utilizadas

- **Python 3.10+**
- **Django 4.2**
- **MySQL**
- **mysqlclient**
- **django-environ**
- **Pillow**
- **HTML5**
- **CSS3**
- **Bootstrap 5**
- **Git & GitHub**
- **PythonAnywhere** (despliegue)

---

## 🎯 Objetivo del proyecto

Desarrollar una aplicación web funcional con Django que implemente:

- Buenas prácticas de configuración
- Conexión segura a base de datos MySQL
- Uso de variables de entorno
- Modelos relacionales
- Renderizado de vistas y templates
- Manejo de archivos estáticos
- Panel de administración
- Control de versiones
- Despliegue en un servidor en la nube

---

## ⚙️ Funcionalidades principales

- 📖 Registro y gestión de **libros**
- ✍️ Administración de **autores**
- 🏷️ Clasificación por **categorías**
- 🏢 Manejo de **editoriales**
- 🔄 Control de **préstamos**
- 🖼️ Soporte para imágenes (portadas y fotos)
- 🔐 Panel de administración de Django
- 🎨 Interfaz básica con Bootstrap

---

## 🗂️ Estructura del proyecto

biblioteca_django/

│

├── biblioteca_project/

├── libros/

├── templates/

│ ├── base/

│ └── libros/

├── static/

│ ├── css/

│ ├── js/

│ └── images/

├── venv/

├── .env

├── .gitignore

├── manage.py

└── requirements.txt

---


---

## 🚀 Instalación y ejecución

1. Clonar el repositorio
2. Crear y activar entorno virtual
3. Instalar dependencias:
   ```bash
   pip install -r requirements.txt
4. Configurar variables de entorno en .env

5. Ejecutar migraciones:
     ```bash
	python manage.py makemigrations
	python manage.py migrate

6. Iniciar el servidor:
	python manage.py runserver
