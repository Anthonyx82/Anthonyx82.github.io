# Anthonyx82.github.io

## 📌 ¿En qué consiste?

Este proyecto es un **currículum web interactivo**, donde se documentan mis **proyectos, aptitudes, conocimientos y experiencias** adquiridas a lo largo de mi vida laboral.  

Se hace especial énfasis en proyectos desarrollados en las áreas de:  
- **Ciberseguridad**
- **Programación**
- **Hardware**
- **DevOps**  

Además, este repositorio servirá como base para futuros desarrollos, manteniendo una estructura organizada con documentación detallada de cada proyecto.

---

## 🎓 **Proyecto Fin de Ciclo - DAM (2024)**  

Este sitio web ha sido utilizado para documentar, organizar y desarrollar mi **Proyecto Fin de Ciclo (PFC) del Grado Superior DAM**, que consiste en un **bloc de notas avanzado** desarrollado con **React y Supabase**.  

### **🛠️ Características del proyecto:**
- **Agrupación de tareas** en categorías personalizadas.  
- **Filtrado avanzado** de tareas por estado (completadas/pendientes).  
- **Exportación en PDF** de tareas por grupo y estado.  
- **Autenticación de usuarios** mediante **Magic Link**.  
- **Almacenamiento de archivos** en **buckets** para subida de imágenes en tareas.  

Lo más destacado de este proyecto ha sido el **autohosting** de todos los servicios necesarios de Supabase, incluyendo:  
- **Servidor SMTP** para el envío de emails de autenticación.  
- **Servidor DNS** para gestionar los dominios del servicio. 
- **Servidor Node** para desplegar la aplicacion en react.
- **Servidor Supabase** para desplegar los buckets y la bbdd de supabase. 

---

## **📅 Plazos del proyecto Supabase-React y Docker (2024)**  

| 📅 Fecha | 📌 Tareas |
|----------|-------------------------------|
| **12 de abril - 20 de abril** | ✅ Estudio de Supabase y React, setup del proyecto y documentación inicial. |
| **20 de abril - 25 de abril** | ✅ Desarrollo del backend con Supabase. |
| **25 de abril - 1 de mayo** | ✅ Desarrollo del frontend con React. |
| **1 de mayo - 3 de mayo** | ✅ Refactorización y despliegue final. |
| **3 de mayo - 5 de mayo** | ✅ Subida de documentación/tutorial de Supabase-React. |
| **5 de mayo - 10 de mayo** | ✅ Subida de documentación/tutorial de Docker. |
| **10 de mayo - Fin del proyecto** | ✅ Memoria completa del proyecto e integración de documentación adicional. |

---

## **📌 Requisitos del proyecto Supabase-React y Docker (2024)**  

- ✅ Autohosting en Supabase.  
- ✅ Servidor de despliegue para proyectos.  
- ✅ **IDE**: Visual Studio Code con integración de GitHub.  
- ✅ Servidor con Docker para contenerización del proyecto.  

---

## **🚀 Futuros Proyectos**  

Para mantener un orden estructurado en este repositorio, cada proyecto seguirá el mismo esquema de plazos y requisitos.  
Cuando se añadan nuevos proyectos, se documentarán en esta sección con detalles sobre su desarrollo, objetivos y plazos de ejecución.  

**Ejemplo de estructura para futuros proyectos:**  

### 📌 **[Nombre del Proyecto] (Año)**
- **Descripción:** Breve resumen del proyecto.  
- **Tecnologías utilizadas:** [Ejemplo: Python, Django, PostgreSQL]  
- **Objetivo:** Explicación del propósito del proyecto.  
- **Plazos de desarrollo:** Sección estructurada como la del PFC.  
- **Requisitos:** Infraestructura, herramientas necesarias, etc.  

---

## 🖼️ **Imágenes del Proyecto**
Las imágenes utilizadas en este proyecto deben seguir el siguiente formato:
- **Radio:** 80px  
- **Margen:** 50px  

---

## ✉️ **Autor y Contacto**  

- **Autor:** Antonio Martín Sosa  
- **Email:** [antoniomartinmanzanares2004@gmail.com](mailto:antoniomartinmanzanares2004@gmail.com)  
- **LinkedIn:** [linkedin.com/in/antoniomartinsosa](https://www.linkedin.com/in/antoniomartinsosa)  
- **Portfolio Web:** [anthonyx82.github.io](https://anthonyx82.github.io)

## Puesta en marcha desde cero

```bash
git clone https://github.com/Anthonyx82/Anthonyx82.github.io.git
cd Anthonyx82.github.io/.deploy
cp .env.example .env      # y edita los valores (dominio, rutas)
docker network create web 2>/dev/null || true   # red de Traefik (si no existe)
docker compose up -d
```

Requisitos: Docker con *compose v2* y un **Traefik** en la red `web` con el *certresolver* `myresolver`
(por ejemplo [BlackOpsDocker](https://github.com/Anthonyx82/BlackOpsDocker)). Si no defines una variable se usa el
valor por defecto del compose (el de mi servidor).

## Variables (`.env`)

| Variable | Para qué | Por defecto |
|---|---|---|
| `SITE_DIR` | ruta ABSOLUTA de este repositorio (raíz de la web) | `/mnt/raid0/web82-cv` |
| `WWW_DOMAIN` | dominio de la web | `www.web82.es` |
| `TRAEFIK_CERTRESOLVER` | certresolver de Traefik | `myresolver` |

## En Portainer
Stack desde este repositorio (*Repository*). Pon las variables de arriba como variables del stack con **rutas
absolutas** (Portainer CE no admite rutas relativas en stacks de Git).
