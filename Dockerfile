FROM nginx:1.27-alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/
COPY legistrack.html /usr/share/nginx/html/
COPY coleta-inteligente.html /usr/share/nginx/html/
COPY cidadereporta.html /usr/share/nginx/html/
COPY rede-acolhe.html /usr/share/nginx/html/
COPY edutrack.html /usr/share/nginx/html/
COPY saudetrack.html /usr/share/nginx/html/
COPY icones/ /usr/share/nginx/html/icones/

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO- http://127.0.0.1/ >/dev/null || exit 1
