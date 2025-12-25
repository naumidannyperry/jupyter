FROM quay.io/jupyter/minimal-notebook:latest

# Paksa run sebagai root
USER root

# Workspace default untuk root
ENV NOTEBOOK_DIR=/root/work
RUN mkdir -p ${NOTEBOOK_DIR}

# Jalankan JupyterLab langsung (bukan start-notebook.py) supaya tidak balik ke user jovyan
# - token='' dan password='' => tanpa auth
# - allow_root=True => boleh jalan sebagai root
# - port pakai $PORT (Railway), fallback 8888 (VPS)
CMD ["bash", "-lc", "jupyter lab \
  --ServerApp.ip=0.0.0.0 \
  --ServerApp.port=${PORT:-8888} \
  --ServerApp.root_dir=${NOTEBOOK_DIR} \
  --ServerApp.allow_root=True \
  --ServerApp.token='' \
  --ServerApp.password='' \
  --ServerApp.open_browser=False \
  --ServerApp.allow_remote_access=True \
  --ServerApp.trust_xheaders=True"]
