from flask import Flask, render_template, jsonify, request
import subprocess
import os

app = Flask(__name__, template_folder='../templates')

@app.route('/')
def index():
    return render_template('index.html')

@app.route('/run-dijkstra', methods=['GET'])
def run_dijkstra():
    start = request.args.get('start', '0')
    end = request.args.get('end', '6')
    
    cpp_executable = "./python/dijkstra_engine"
    
    if os.path.exists(cpp_executable):
        try:
            result = subprocess.run([cpp_executable, start, end], capture_output=True, text=True, check=True)
            return jsonify({"success": True, "output": result.stdout.strip()})
        except Exception as e:
            return jsonify({"success": False, "error": str(e)})
    else:
        return jsonify({"success": False, "error": "C++ binary bulunamadı."})

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=1200, debug=True)
