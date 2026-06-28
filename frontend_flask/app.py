from flask import Flask, render_template
import requests

app = Flask(__name__)

API_URL = "http://127.0.0.1:8000/api"


@app.route("/")
def inicio():
    try:
        cursos = requests.get(f"{API_URL}/cursos/").json()
    except:
        cursos = []

    return render_template("index.html", cursos=cursos)


@app.route("/cursos")
def cursos():

    try:
        cursos = requests.get(f"{API_URL}/cursos/").json()
    except:
        cursos = []

    return render_template(
        "cursos.html",
        cursos=cursos
    )


@app.route("/lecciones")
def lecciones():

    try:
        lecciones = requests.get(f"{API_URL}/lecciones/").json()
    except:
        lecciones = []

    return render_template(
        "lecciones.html",
        lecciones=lecciones
    )


@app.route("/inscripciones")
def inscripciones():

    try:
        inscripciones = requests.get(f"{API_URL}/inscripciones/").json()
    except:
        inscripciones = []

    return render_template(
        "inscripciones.html",
        inscripciones=inscripciones
    )


if __name__ == "__main__":
    app.run(debug=True)