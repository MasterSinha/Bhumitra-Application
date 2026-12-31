# Comprehensive FastAPI Backend Prompt for Bhumitra

Use this prompt to generate a production-ready backend that integrates perfectly with the Flutter app.

---

**Prompt for LLM (GPT-4, Claude, etc.):**

"Act as a Senior Backend Developer. Build a high-performance **FastAPI** backend for an Agricultural platform named **Bhumitra**. The backend needs to handle mobile-based OTP authentication with role-based access control.

### Technical Stack:
- **Language**: Python 3.10+
- **Framework**: FastAPI
- **Database**: PostgreSQL (use SQLAlchemy as ORM)
- **Authentication**: JWT (JSON Web Tokens)
- **Environment**: Use `python-dotenv` for configuration.

### Functional Requirements:

1. **User Roles**:
   - Support three roles: `Farmer`, `Expert`, `Admin`.
   - The Flutter app sends these roles during login.

2. **Authentication Flow (OTP-based)**:
   - **Endpoint 1: `POST /auth/request-otp`**
     - Accepts: `phone_number` and `role`.
     - Logic: Generate a 6-digit OTP. In production, this would send an SMS via Twilio/Firebase. For now, log the OTP to the console. Store the OTP in the database or Redis with a 5-minute expiry.
   - **Endpoint 2: `POST /auth/verify-otp`**
     - Accepts: `phone_number`, `otp`, and `role`.
     - Logic: Verify the OTP. If valid, check if the user exists. If not, create a new user with that role. Return a JWT access token.
   - **Endpoint 3: `GET /auth/me`**
     - A protected route that returns the current user's details using the JWT token.

3. **Database Schema**:
   - `User` Table: `id` (UUID), `phone_number` (String, unique), `role` (Enum), `is_active` (Boolean), `created_at` (DateTime).

4. **Code Structure**:
   - `main.py`: App entry point and routes.
   - `models.py`: SQLAlchemy models.
   - `schemas.py`: Pydantic models for request/response validation.
   - `database.py`: Session management and connection.
   - `auth_utils.py`: JWT signing, password/OTP hashing logic.

5. **Security**:
   - Implement CORS middleware to allow requests from the Flutter app.
   - Use `PassLib` for any hashing.
   - Set JWT expiration to 7 days.

### Deliverables:
- Provide the complete source code for all files.
- Include a `requirements.txt` file.
- Provide a brief guide on how to run the server and test the endpoints using FastAPI's Swagger UI (`/docs`)."

---

## Endpoint Reference for Flutter

Once the backend is running, you will need to update your Flutter code to hit these endpoints. Here is a summary:

| Action | Method | Endpoint | Request Body |
| :--- | :--- | :--- | :--- |
| **Request OTP** | `POST` | `/auth/request-otp` | `{"phone_number": "+91...", "role": "Farmer"}` |
| **Verify OTP** | `POST` | `/auth/verify-otp` | `{"phone_number": "+91...", "otp": "123456", "role": "Farmer"}` |
| **Get Profile** | `GET` | `/auth/me` | *Requires Header: `Authorization: Bearer <token>`* |
