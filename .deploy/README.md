# Despliegue de www.web82.es

`docker-compose.yml` levanta **nginx** con este mismo repositorio como raíz web (solo lectura) y la configuración `nginx.conf`
(gzip, caché de estáticos 30 días y HTML 10 min, y bloqueo de ficheros ocultos). Traefik publica `www.web82.es` con Let's Encrypt.

Se despliega como stack de **Portainer** desde este repositorio (`.deploy/docker-compose.yml`). En el servidor, la copia de
trabajo está en `/mnt/raid0/web82-cv`: un `git pull` publica los cambios al momento. GitHub Pages sigue sirviendo el repositorio
como respaldo si el servidor de casa no responde.
