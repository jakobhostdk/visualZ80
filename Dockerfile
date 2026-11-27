FROM nginx:1.27-alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf

COPY index.html /usr/share/nginx/html/index.html
# 48.rom is produced by the "Assemble Spectrum ROM" CI step before the
# docker build runs. If you're building locally, assemble it first:
#   pasmo spectrum48.asm 48.rom
COPY 48.rom /usr/share/nginx/html/48.rom

EXPOSE 80
