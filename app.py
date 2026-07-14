from http.server import SimpleHTTPRequestHandler, HTTPServer

class MyHandler(SimpleHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.send_header('Content-type', 'text/html')
        self.end_headers()
        # Chrome မှာ ပေါ်လာမယ့် စာသား
        self.wfile.write(b"<h1>Hello! My Docker Website is running successfully!</h1>")

server = HTTPServer(('0.0.0.0', 8000), MyHandler)
print("Server started on port 8000...")
server.serve_forever()