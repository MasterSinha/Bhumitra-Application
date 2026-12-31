# Production-Ready Backend Architecture & Prompt: Safe Real-Time Expert–Farmer Connection & WebSocket Chat System

This document contains the prompt to build the secure, scalable **FastAPI + PostgreSQL + Redis + WebSocket** backend for Bhumitra.

---

## 🤖 Complete LLM Prompt (Copy-Paste to GPT-4 / Claude / Backend Team)

```text
Act as a Principal Backend Security & Distributed Systems Architect. 

Build a production-grade, highly secure, scalable backend for the "Bhumitra" Agricultural Advisory Platform using FastAPI (Python 3.10+), PostgreSQL (SQLAlchemy 2.0 Async + AsyncPG), Redis (for Pub/Sub & Rate Limiting), and WebSockets.

The backend must handle:
1. Expert Unique Connection Code Generation & Sharing.
2. Farmer Connection & Expert Pairing with strict duplicate prevention and rate limiting.
3. Real-Time Bi-Directional WebSocket Chat matching the Bhumitra Flutter client protocol.
4. Message Persistence, Offline Queueing, Delivery ACKs, Read Receipts, Live Typing Indicators, and Presence Detection.
5. Strict Security Guarantees: JWT authentication, room isolation authorization, SQL injection prevention, rate limiting against code brute-forcing, and zombie socket cleanup.

================================================================================
1. TECH STACK & PREREQUISITES
================================================================================
- Language & Framework: Python 3.10+, FastAPI
- Database & ORM: PostgreSQL, SQLAlchemy 2.0 (asyncio with asyncpg), Alembic migrations
- In-Memory Cache & Message Broker: Redis (redis-py async) for horizontal WebSocket scaling (Pub/Sub) and rate limiting
- Authentication: OAuth2 Bearer with JWT (PyJWT or python-jose) + bcrypt password hashing
- Validation: Pydantic v2
- WebSocket Framework: Native FastAPI WebSockets with custom ConnectionManager & Redis Pub/Sub backend
- Testing: pytest, pytest-asyncio, httpx

================================================================================
2. DATABASE MODELS & SCHEMA SPECIFICATION
================================================================================
Ensure all foreign keys, unique constraints, and indexes are created.

1. User
   - id: UUID (Primary Key, default uuid4)
   - phone_number: String(15), Unique, Indexed
   - role: Enum ('farmer', 'expert', 'admin')
   - name: String(100), Not Null
   - avatar_url: String(500), Nullable
   - created_at: DateTime(timezone=True), default utcnow

2. ExpertProfile
   - id: UUID (Primary Key)
   - user_id: UUID (ForeignKey -> users.id, Unique, OnDelete Cascade)
   - connection_code: String(30), Unique, Indexed (Format: 'BHUMI-SURNAME-####', e.g., 'BHUMI-AMIT-9921')
   - title: String(150) (e.g., 'Senior Agronomist')
   - specialization: String(255) (e.g., 'Soil Health & Pest Management')
   - experience_years: Integer, default 5
   - rating: Float, default 4.8
   - is_available: Boolean, default True

3. FarmerProfile
   - id: UUID (Primary Key)
   - user_id: UUID (ForeignKey -> users.id, Unique, OnDelete Cascade)
   - farm_name: String(150)
   - location: String(200)
   - primary_crop: String(100) (e.g., 'Wheat HD-2967')

4. Conversation
   - id: String(64), Primary Key (e.g. 'conv_expertId_farmerId' or UUID)
   - expert_id: UUID (ForeignKey -> users.id, Indexed)
   - farmer_id: UUID (ForeignKey -> users.id, Indexed)
   - last_message: Text, Nullable
   - last_message_time: DateTime(timezone=True), default utcnow, Indexed
   - unread_by_farmer: Integer, default 0
   - unread_by_expert: Integer, default 0
   - created_at: DateTime(timezone=True), default utcnow
   * CONSTRAINT: UNIQUE(expert_id, farmer_id) -> Prevents duplicate connections at database level.

5. ChatMessage
   - id: String(64), Primary Key (UUID from client or server)
   - conversation_id: String(64) (ForeignKey -> conversations.id, Indexed, OnDelete Cascade)
   - sender_id: UUID (ForeignKey -> users.id, Indexed)
   - text: Text, Not Null (Max 4000 characters, sanitized)
   - status: Enum ('sending', 'sent', 'delivered', 'read'), default 'sent'
   - timestamp: DateTime(timezone=True), default utcnow, Indexed
   * INDEX: (conversation_id, timestamp DESC) for fast paginated chat retrieval.

================================================================================
3. SECURITY & SAFETY ARCHITECTURE
================================================================================
Implement the following safety measures:

A. WebSocket Authentication & Authorization
   - Require JWT validation either on handshake (`/ws/chat?token={jwt}`) or via the first frame `auth` event within 5 seconds.
   - Reject unauthenticated sockets immediately with WebSocket close code 1008 (Policy Violation).
   - Strict Room Isolation: A user CANNOT send or receive messages for a `conversation_id` unless `user.id == conversation.expert_id OR user.id == conversation.farmer_id`. Log security violation attempts.

B. Brute-Force & Rate Limiting Protection (Redis Token Bucket)
   - Rate limit `POST /api/v1/farmers/connect` to 5 attempts per minute per IP / farmer ID to prevent brute-forcing expert connection codes.
   - Rate limit message creation over WebSocket (max 10 messages/sec per user) to mitigate spamming or DoS.

C. Idempotency & Deduplication
   - Senders pass a client-generated `message_id`. If a message with that ID already exists in `ChatMessage`, ignore duplicate insertion and re-acknowledge delivery status.

D. Dead Socket & Zombie Reaping
   - Maintain client heartbeat (ping/pong every 25s). If a socket fails to respond within 60s, close and terminate the socket gracefully.
   - Decrement user active socket count; when count hits 0, broadcast `presence(is_online=False)`.

E. Input Sanitization
   - Strip malicious control characters, HTML tags, and sanitize text before database persistence and broadcast.

================================================================================
4. WEBSOCKET PROTOCOL SPECIFICATION (MATCHING FLUTTER CLIENT)
================================================================================
Endpoint: `/ws/chat`
Frame Format: JSON `{ "type": "<event_type>", "data": { ... } }`

Supported Events:
1. `auth` (Client -> Server):
   Payload: `{ "user_id": str, "role": str, "user_name": str, "token": str }`
   Action: Validates JWT, maps socket to user_id, joins user to personal Redis channel, broadcasts `presence(is_online=True)`.

2. `sendMessage` (Client -> Server):
   Payload: `{ "message_id": str, "conversation_id": str, "sender_id": str, "sender_name": str, "text": str, "timestamp": str }`
   Action:
     a. Verify sender belongs to conversation.
     b. Insert `ChatMessage` (status='delivered').
     c. Update `Conversation` (last_message, last_message_time, increment peer unread count).
     d. Send immediate ACK (`statusUpdate`, status='delivered') to sender.
     e. Broadcast `newMessage` event to conversation channel via Redis Pub/Sub.

3. `newMessage` (Server -> Client):
   Payload: `{ "id": str, "conversation_id": str, "sender_id": str, "sender_name": str, "text": str, "timestamp": str, "status": "delivered" }`

4. `typing` (Bi-directional):
   Payload: `{ "conversation_id": str, "sender_id": str, "sender_name": str, "is_typing": bool }`
   Action: Relayed to the other participant in the conversation only.

5. `statusUpdate` (Bi-directional):
   Payload: `{ "message_id": str, "conversation_id": str, "status": "sent"|"delivered"|"read", "timestamp": str }`
   Action: On read receipt, updates database (`ChatMessage.status = 'read'`) and resets unread counter on `Conversation`.

6. `presence` (Server -> Client):
   Payload: `{ "user_id": str, "is_online": bool }`

7. `ping` / `pong` (Bi-directional):
   Heartbeat mechanism.

================================================================================
5. REST API ENDPOINTS
================================================================================
Prefix: `/api/v1`

1. Authentication & Role Switch:
   - `POST /auth/request-otp`: `{ "phone_number": "+91...", "role": "farmer"|"expert" }`
   - `POST /auth/verify-otp`: `{ "phone_number": "+91...", "otp": "123456" }` -> Returns `{ access_token, user }`
   - `GET /users/me`: Returns authenticated user with profile details.

2. Expert Connection Code:
   - `GET /experts/connection-code`: (Auth: Expert) Returns `{ connection_code, connected_farmers_count, share_link }`
   - `POST /experts/connection-code/regenerate`: (Auth: Expert) Generates new unique connection code.

3. Farmer Connection via Code:
   - `POST /farmers/connect`: (Auth: Farmer)
     Body: `{ "connection_code": "BHUMI-AMIT-9921" }`
     Validation:
       - Checks code exists in `ExpertProfile`.
       - Checks for existing `Conversation(expert_id, farmer_id)` -> 409 Conflict if already connected.
       - Enforces rate limiting (5 attempts/min).
     Response: Returns `{ expert: UserProfile, conversation: Conversation }`.

4. Conversations & Messages:
   - `GET /conversations`: (Auth: Any) Returns list of conversations for current user with other participant profile, last_message, unread_count, and online presence status.
   - `GET /conversations/{id}/messages?limit=50&before={iso_timestamp}`: (Auth: Any)
     Returns paginated chat history. Verifies requester is conversation participant.
   - `PATCH /conversations/{id}/read`: (Auth: Any)
     Marks all unread messages sent by peer as 'read'. Resets unread counter.

================================================================================
6. PROJECT STRUCTURE & CODE ORGANIZATION
================================================================================
Organize the backend into clean modular directories:
```
bhumitra-backend/
├── app/
│   ├── api/
│   │   ├── v1/
│   │   │   ├── endpoints/
│   │   │   │   ├── auth.py
│   │   │   │   ├── connections.py
│   │   │   │   ├── chat.py
│   │   │   │   └── websocket.py
│   │   │   └── api_router.py
│   ├── core/
│   │   ├── config.py (Pydantic BaseSettings for DB_URL, REDIS_URL, SECRET_KEY)
│   │   ├── security.py (JWT creation, decode, password hashing)
│   │   └── rate_limiter.py (Redis-based rate limiting)
│   ├── db/
│   │   ├── base.py
│   │   ├── session.py (async_sessionmaker with AsyncEngine)
│   │   └── models/ (user.py, profile.py, conversation.py, message.py)
│   ├── schemas/
│   │   ├── user.py
│   │   ├── connection.py
│   │   ├── chat.py
│   │   └── websocket_events.py
│   ├── services/
│   │   ├── connection_service.py (code generation & validation)
│   │   ├── chat_service.py (message persistence & pagination)
│   │   ├── redis_pubsub.py (Redis connection & pub/sub broadcast)
│   │   └── websocket_manager.py (socket registry, room routing, heartbeat)
│   └── main.py (FastAPI app factory, CORS, exception handlers, lifecycle)
├── tests/
│   ├── test_connections.py
│   ├── test_chat_rest.py
│   └── test_websocket_realtime.py
├── alembic/
├── requirements.txt
├── Dockerfile
└── docker-compose.yml (FastAPI + PostgreSQL 16 + Redis 7)
```

================================================================================
7. DELIVERABLES EXPECTED
================================================================================
1. Fully implemented, error-free, asynchronous Python source code.
2. Complete `ConnectionManager` with Redis Pub/Sub support so multiple Uvicorn workers can broadcast WebSocket frames across pods/instances.
3. Clean dependency injection (`Depends(get_current_user)`, `Depends(get_db)`).
4. `docker-compose.yml` that boots PostgreSQL, Redis, and FastAPI seamlessly.
5. Unit and integration tests with `pytest-asyncio` testing connection code pairing and WebSocket chat flow.
```
