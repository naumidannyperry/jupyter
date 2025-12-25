FROM quay.io/jupyter/minimal-notebook:latest

USER root

# Pastikan folder kerja root ada
RUN mkdir -p /root/work

# Bypass entrypoint bawaan (start.sh) biar nggak balik ke jovyan
ENTRYPOINT []

# Jalankan JupyterLab sebagai root, TANPA token & TANPA password
# Railway pakai $PORT, VPS fallback 8888
CMD ["bash", "-lc", "mkdir -p /root/work && exec jupyter lab \
  --ServerApp.ip=0.0.0.0 \
  --ServerApp.port=${PORT:-8888} \
  --ServerApp.root_dir=/root/work \
  --ServerApp.allow_root=True \
  --ServerApp.token= \
  --ServerApp.password= \
  --ServerApp.open_browser=False \
  --ServerApp.allow_remote_access=True \
  --ServerApp.trust_xheaders=True"]
