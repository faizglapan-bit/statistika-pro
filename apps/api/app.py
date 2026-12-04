"""
Entrypoint Hugging Face Spaces (Gradio SDK) untuk Statistika Pro API.
Menjalankan FastAPI backend (/api/*) bersama halaman status Gradio pada port 7860.
"""

import os
import sys

# Pastikan konfigurasi production aktif sebelum config/main diimpor
os.environ.setdefault("APP_ENV", "production")
os.environ.setdefault("API_HOST", "0.0.0.0")

api_dir = os.path.dirname(os.path.abspath(__file__))
if api_dir not in sys.path:
    sys.path.insert(0, api_dir)

import gradio as gr  # noqa: E402
import uvicorn  # noqa: E402
from main import app as fastapi_app  # noqa: E402

# Lepas route root JSON di instance Space agar UI status Gradio dapat di-mount di "/"
fastapi_app.router.routes = [
    route for route in fastapi_app.router.routes if getattr(route, "path", None) != "/"
]

with gr.Blocks(title="Statistika Pro API") as demo:
    gr.Markdown(
        """
        # 📊 Statistika Pro — Backend API

        Server backend FastAPI aktif dan siap melayani frontend Statistika Pro.

        - **Health Check:** `/api/health`
        - **Endpoints:** `/api/*`
        """
    )

app = gr.mount_gradio_app(fastapi_app, demo, path="/")

if __name__ == "__main__":
    port = int(os.environ.get("PORT", os.environ.get("GRADIO_SERVER_PORT", "7860")))
    uvicorn.run(app, host="0.0.0.0", port=port)

