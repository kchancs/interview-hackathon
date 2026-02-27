from flask import Flask, render_template
import os

app = Flask(__name__)

@app.route('/ping')
def ping():
    return 'pong'

@app.route('/system-info')
def sysinfo():
    with open('/etc/os-release') as f:
        info = f.read()
    return info

@app.route('/home')
def home():
    full_filename = "/mydata/rhombus-logo.png"
    return render_template("index.html", user_image = full_filename)

if __name__ == "__main__":
    app.run(host='0.0.0.0', port=8090) 