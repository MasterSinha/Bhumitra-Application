# Comprehensive FastAPI Backend Prompt & Specification for Bhumitra

Use this complete prompt to generate a production-ready **FastAPI** backend that handles the Farmer-to-Expert Leaf Image Submission, Diagnosis & Solution Workflow, Multi-Category Marketplace Hub, Visit Tracker, and Admin Overview.

---

## 🤖 Full LLM Prompt (Copy-Paste to GPT-4 / Claude / Backend Team)

```text
Act as a Senior Backend Architect. Build a production-grade, highly scalable FastAPI backend for the "Bhumitra" Agricultural Platform. The backend must handle mobile OTP authentication, Farmer leaf image submissions, Expert crop diagnosis & prescription delivery, Multi-Category Marketplace, Expert Visit Tracking, and Admin System Monitoring.

### 🛠️ Technical Stack:
- Framework: FastAPI (Python 3.10+)
- ORM: SQLAlchemy with AsyncPG
- Database: PostgreSQL
- Authentication: JWT (JSON Web Tokens) with PassLib & PyJWT
- Validation: Pydantic v2
- File Uploads: Multipart form-data for crop leaf images
- CORS: Enabled for all origins (`*`)

---

### 📋 Database Models Required:

1. User (id, phone_number, role [Farmer, Expert, Admin], name, avatar_url, created_at)
2. FarmerProfile (id, user_id, farm_name, location_sector, primary_crop, soil_moisture, ph_level, nitrogen_status)
3. ExpertProfile (id, user_id, specialty, resolved_issues, avg_response_time, trust_score)

4. FarmerCropSubmission (
    id, 
    farmer_id, 
    assigned_expert_id, 
    crop_name, 
    sector, 
    issue_description, 
    image_url, 
    status [PENDING_REVIEW, RESOLVED], 
    expert_prescription, 
    submitted_at, 
    resolved_at
)

5. Task (id, farmer_id, title, due_time, scheduled_date, is_completed, documentation_required)
6. MarketplaceCategory (id, title, description, category_type [fertilizer, pesticide, seeds, tools, organic, pGR])
7. Product (id, category_id, brand, name, specs, price, stock_quantity, is_subsidized, sub_filter [Nitrogen, Fungicides, Cereals, etc.])
8. VisitSchedule (id, expert_id, farmer_id, scheduled_date, time_slot, visit_type, status [DONE, PENDING, OVERDUE, TOMORROW], location_address)
9. AdminMetrics (total_farmers, total_experts, revenue, orders, category_sales_json)
10. SystemLog (id, log_type, message, category, created_at)
11. FarmerVerification (id, farmer_name, region, status [Reviewing, Flagged, Draft], submitted_date)
12. ChatMessage (id, sender_id, receiver_id, message_text, timestamp, is_read)

---

### 🌐 Endpoints & API Reference:

#### 1. Authentication & Users
- POST /api/v1/auth/request-otp (body: {phone_number, role}) -> {message: "OTP sent"}
- POST /api/v1/auth/verify-otp (body: {phone_number, otp, role}) -> {access_token, token_type, role}
- GET  /api/v1/users/me (Header: Bearer token) -> Full User Profile

#### 2. Farmer Leaf Submissions & AI Diagnosis
- POST /api/v1/farmer/submissions/upload (Form-data: image file, crop_name, issue_description) -> {submission_id, image_url, status: "PENDING_REVIEW"}
- GET  /api/v1/farmer/submissions/my-submissions -> List of farmer's submitted leaf images and expert prescriptions
- POST /api/v1/diagnosis/scan (Form-data: image file) -> {scan_id, diagnosis_title, confidence, recommendations}

#### 3. Expert Crop Inspection & Solution Delivery
- GET  /api/v1/expert/submissions/assigned -> List of leaf images submitted by farmers assigned to this expert
- POST /api/v1/expert/submissions/{submission_id}/prescribe (body: {expert_prescription}) -> {message: "Solution & prescription sent to farmer!", status: "RESOLVED"}

#### 4. Multi-Category Marketplace Hub
- GET  /api/v1/marketplace/categories -> List of 6 categories (Fertilizers, Pesticides, Seeds, Farm Tools, Organic, PGR)
- GET  /api/v1/marketplace/products?category={title}&sub_filter={filter}&search={query} -> Filtered product list
- POST /api/v1/marketplace/cart/add (body: {product_id, quantity}) -> Updated cart status

#### 5. Expert Dashboard & Visit Tracker
- GET  /api/v1/expert/dashboard -> {assigned_farmers: [...], pending_reports: [...], visit_schedule: [...], stats: {...}}
- GET  /api/v1/expert/tracker -> {weekly_summary: {completed, total}, today_visits: [...], pending_visits: [...]}
- POST /api/v1/expert/tracker/reschedule (body: {visit_id, new_date}) -> Updated visit status
- POST /api/v1/expert/tracker/optimize-route -> Route coordinates list

#### 6. System Administrator Dashboard
- GET  /api/v1/admin/metrics -> {total_farmers, total_experts, revenue, orders, trends}
- GET  /api/v1/admin/analytics?period=monthly -> Bar chart data for crop category sales
- GET  /api/v1/admin/logs -> Recent system activity logs
- GET  /api/v1/admin/verifications -> Pending farmer verification requests

#### 7. Messaging & Chat System
- GET  /api/v1/chat/conversations -> Active chat threads with expert details, unread count, online status
- GET  /api/v1/chat/messages/{receiver_id} -> Message history
- POST /api/v1/chat/send (body: {receiver_id, message_text}) -> Sent message object

---

### 📦 Deliverables Required:
1. Full Python FastAPI source code organized into `routers/`, `models/`, `schemas/`, `services/`, `database.py`, and `main.py`.
2. Seed data script (`seed.py`) to populate initial marketplace products, assigned farmers, leaf submissions, and experts.
3. Dockerfile & `requirements.txt`.
```

---

## 🔄 Summary of Frontend Changes & Data Connections Needed

| Frontend Screen | Hardcoded Data Removed | Required Backend API |
| :--- | :--- | :--- |
| **Language Selection** | Static Language List | Localized text keys from backend |
| **Sign-In** | Mock Role Selection | `POST /auth/verify-otp` (JWT Token generation) |
| **Farmer Dashboard** | Weather (32°C) & Wheat Status | `GET /farmer/dashboard` |
| **Daily Tasks** | Hardcoded Irrigation/Soil tasks | `GET /farmer/tasks?date=...` |
| **Crop Diagnosis** | Static scan history | `POST /diagnosis/scan` & `GET /diagnosis/history` |
| **Marketplace Hub** | Fixed Fertilizers/Pesticides lists | `GET /marketplace/categories` & `GET /marketplace/products` |
| **Farmer Submissions** | Mock leaf images | `POST /farmer/submissions/upload` |
| **Expert Inspection** | Static leaf review box | `GET /expert/submissions/assigned` & `POST /expert/submissions/{id}/prescribe` |
| **Expert Dashboard** | Static farmers (Marcus, Sara) | `GET /expert/dashboard` |
| **Visit Tracker** | Fixed 12/18 progress bar & visits | `GET /expert/tracker` & `POST /tracker/reschedule` |
| **Admin Overview** | Fixed $248.5k Revenue & Chart | `GET /admin/metrics` & `GET /admin/analytics` |
| **Chat & Detail** | Mock WhatsApp messages | `GET /chat/conversations` & `POST /chat/send` |
