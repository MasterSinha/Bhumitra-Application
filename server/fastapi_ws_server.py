"""
Bhumitra Real-Time Chat WebSocket Server (FastAPI)
Matches Backend_sperate.md specifications.
Run with:
    pip install fastapi uvicorn
    uvicorn server.fastapi_ws_server:app --reload --port 8000
"""

from fastapi import FastAPI, WebSocket, WebSocketDisconnect
from typing import Dict, List, Any
import json
from datetime import datetime

app = FastAPI(title="Bhumitra Real-Time WebSocket Chat Service")

class ConnectionManager:
    def __init__(self):
        # Maps user_id to active WebSocket connections
        self.active_connections: Dict[str, List[WebSocket]] = {}
        # Maps socket to user metadata
        self.socket_users: Dict[WebSocket, Dict[str, Any]] = {}

    async def connect(self, websocket: WebSocket):
        await websocket.accept()

    def register_user(self, websocket: WebSocket, user_id: str, user_name: str, role: str):
        if user_id not in self.active_connections:
            self.active_connections[user_id] = []
        self.active_connections[user_id].append(websocket)
        self.socket_users[websocket] = {
            "user_id": user_id,
            "user_name": user_name,
            "role": role,
        }

    def disconnect(self, websocket: WebSocket) -> Dict[str, Any]:
        user_meta = self.socket_users.pop(websocket, {})
        user_id = user_meta.get("user_id")
        if user_id and user_id in self.active_connections:
            if websocket in self.active_connections[user_id]:
                self.active_connections[user_id].remove(websocket)
            if not self.active_connections[user_id]:
                del self.active_connections[user_id]
        return user_meta

    async def send_personal(self, websocket: WebSocket, event: dict):
        try:
            await websocket.send_text(json.dumps(event))
        except Exception:
            pass

    async def broadcast(self, event: dict, exclude: WebSocket = None):
        payload = json.dumps(event)
        for user_sockets in self.active_connections.values():
            for ws in user_sockets:
                if ws != exclude:
                    try:
                        await ws.send_text(payload)
                    except Exception:
                        pass

manager = ConnectionManager()

@app.websocket("/ws/chat")
async def websocket_chat_endpoint(websocket: WebSocket):
    await manager.connect(websocket)
    try:
        while True:
            raw_data = await websocket.receive_text()
            data = json.loads(raw_data)
            event_type = data.get("type")
            event_data = data.get("data", {})

            if event_type == "auth":
                user_id = event_data.get("user_id", "")
                user_name = event_data.get("user_name", "User")
                role = event_data.get("role", "farmer")
                manager.register_user(websocket, user_id, user_name, role)

                # Broadcast presence
                await manager.broadcast({
                    "type": "presence",
                    "data": {"user_id": user_id, "is_online": True}
                }, exclude=websocket)

            elif event_type == "ping":
                await manager.send_personal(websocket, {"type": "pong", "data": {}})

            elif event_type == "typing":
                # Broadcast typing notification to peers
                await manager.broadcast(data, exclude=websocket)

            elif event_type == "statusUpdate":
                # Forward delivery/read receipts
                await manager.broadcast(data, exclude=websocket)

            elif event_type == "sendMessage":
                msg_id = event_data.get("message_id")
                conv_id = event_data.get("conversation_id")
                text = event_data.get("text")
                sender_id = event_data.get("sender_id")
                sender_name = event_data.get("sender_name")

                # Send ACK to sender
                await manager.send_personal(websocket, {
                    "type": "statusUpdate",
                    "data": {
                        "message_id": msg_id,
                        "conversation_id": conv_id,
                        "status": "delivered",
                        "timestamp": datetime.utcnow().isoformat(),
                    }
                })

                # Broadcast new message to peers
                await manager.broadcast({
                    "type": "newMessage",
                    "data": {
                        "id": msg_id,
                        "conversation_id": conv_id,
                        "sender_id": sender_id,
                        "sender_name": sender_name,
                        "text": text,
                        "timestamp": datetime.utcnow().isoformat(),
                        "status": "delivered",
                    }
                }, exclude=websocket)

    except WebSocketDisconnect:
        meta = manager.disconnect(websocket)
        user_id = meta.get("user_id")
        if user_id:
            await manager.broadcast({
                "type": "presence",
                "data": {"user_id": user_id, "is_online": False}
            })

if __name__ == "__main__":
    import uvicorn
    uvicorn.run("fastapi_ws_server:app", host="0.0.0.0", port=8000, reload=True)
