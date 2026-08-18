import sys
import flask_restful
sys.modules['flask.ext.restful'] = flask_restful

from flask_minimal.server import run_app

if __name__ == '__main__':
    run_app(debug=True, host='0.0.0.0')