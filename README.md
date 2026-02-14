# 🌾 FarmXChain

> Blockchain-Powered Agriculture Supply Chain Platform

FarmXChain is a next-generation supply chain platform that leverages **blockchain transparency** and **data-driven insights** to connect farmers, distributors, retailers, and consumers. By digitizing the journey from seed to shelf, we ensure fair pricing for farmers, optimized logistics for distributors, and verified quality for consumers.

![FarmXChain](https://img.shields.io/badge/FarmXChain-Blockchain%20Agriculture-22c55e?style=for-the-badge)

---

## ✨ Features

### 🌱 Milestone 1: Farmer Onboarding & Verification
- User registration with role selection (Farmer, Distributor, Retailer, Consumer)
- Admin approval workflow for new farmers
- JWT-based authentication & authorization

### ⛓️ Milestone 2: Blockchain-Based Crop Traceability
- Crop listing with quality certificates
- Admin approval triggers blockchain registration
- SHA-256 based hash generation for immutability
- Public traceability portal for consumers

### 📦 Milestone 3: Supply Chain & Logistics
- Order management (create, accept, ship, deliver)
- Shipment tracking with IoT data (temperature, humidity)
- Real-time status updates

### 📊 Milestone 4: Analytics & Governance
- Admin analytics dashboard
- Farmer statistics
- Consumer product tracing via QR codes

---

## 🛠️ Technology Stack

### Backend
- **Framework**: Spring Boot 3.2.0 with Java 17
- **Database**: MySQL 8.0
- **Security**: JWT Authentication & Spring Security
- **Blockchain**: SHA-256 Hash-based simulation (production-ready for Web3j integration)

### Frontend
- **Framework**: React 19 with Vite
- **Styling**: Custom CSS with green farmer theme
- **Routing**: React Router DOM

---

## 🚀 Getting Started

### Prerequisites
- **Java 17+** installed
- **Node.js 18+** installed
- **MySQL 8.0** running locally
- **Maven** (or use included wrapper)

### 1. Database Setup

```sql
-- Connect to MySQL and create database
mysql -u root -p
CREATE DATABASE farmxchain;
```

Update `src/main/resources/application.properties` if your MySQL credentials differ:
```properties
spring.datasource.url=jdbc:mysql://localhost:3306/farmxchain
spring.datasource.username=root
spring.datasource.password=1523
```

### 2. Backend Startup

```bash
# From project root
./mvnw spring-boot:run

# Or on Windows
mvnw.cmd spring-boot:run
```

The backend will start on **http://localhost:8085**

### 3. Frontend Startup

```bash
# Navigate to frontend directory
cd frontend

# Install dependencies (first time only)
npm install

# Start development server
npm run dev
```

The frontend will start on **http://localhost:5173**

### 4. Quick Start (Windows)

Simply double-click `LAUNCH_FARMXCHAIN.bat` to launch both backend and frontend automatically!

---

## 👤 Default Accounts

All demo accounts use the password: `password123` (except admin).

| Role | Email | Password | Status |
|------|-------|----------|--------|
| **Admin** | `admin@farmxchain.com` | `admin123` | ✅ Active |
| **Farmer** | `farmer@test.com` | `password123` | ✅ Approved |
| **Distributor** | `distributor@test.com` | `password123` | ✅ Active |
| **Retailer** | `retailer@test.com` | `password123` | ✅ Active |

> **Note**: These accounts are pre-seeded and ready for instant demo. No approval needed.

---

## 📱 User Flows

### Farmer Flow
1. Register as Farmer → Wait for Admin approval
2. Once approved, login to Farmer Dashboard
3. Add crops with details (name, quantity, price, harvest date)
4. Wait for admin to approve and register on blockchain
5. Receive orders from marketplace buyers
6. Accept and ship orders

### Admin Flow
1. Login with admin credentials
2. Approve pending farmers
3. Approve crop listings (triggers blockchain registration)
4. View analytics dashboard
5. Manage shipments

### Consumer Flow
1. Browse marketplace for verified products
2. View blockchain verification details
3. Trace product journey from farm to shelf
4. Place orders

---

## 🔌 API Endpoints

### Authentication
- `POST /api/v1/auth/register` - User registration
- `POST /api/v1/auth/authenticate` - User login

### Crops
- `POST /api/v1/crops` - Add new crop (Farmer)
- `GET /api/v1/crops` - Get all crops
- `GET /api/v1/crops/my-crops` - Get farmer's crops
- `PUT /api/v1/admin/crops/approve/{id}` - Approve crop (Admin)

### Orders
- `POST /api/v1/orders` - Create order
- `PUT /api/v1/orders/{id}/accept` - Accept order (Farmer)
- `PUT /api/v1/orders/{id}/status` - Update order status
- `GET /api/v1/orders` - Get all orders

### Shipments
- `GET /api/v1/shipments` - Get all shipments
- `PUT /api/v1/shipments/{id}` - Update shipment (location, IoT data)

### Analytics
- `GET /api/v1/analytics` - Get system analytics

### Traceability
- `GET /api/v1/trace/crop/{id}` - Get complete crop journey
- `GET /api/v1/trace/verify/{hash}` - Verify blockchain hash

---

## 🎨 Design Theme

The application uses a beautiful **farmer green theme** with:
- Primary color: `#22c55e` (Green)
- Modern gradient backgrounds
- Responsive card layouts
- Smooth animations and transitions
- Accessible color contrasts

---

## 📁 Project Structure

```
FarmXChain/
├── src/main/java/com/farmxchain/
│   ├── config/          # Security, JWT, Database seeding
│   ├── controller/      # REST API endpoints
│   ├── dto/             # Data Transfer Objects
│   ├── model/           # JPA Entities
│   ├── repository/      # Data Access Layer
│   └── service/         # Business Logic
├── frontend/
│   ├── src/
│   │   ├── api/         # Axios configuration
│   │   ├── components/  # Reusable components
│   │   ├── pages/       # Route pages
│   │   ├── App.jsx      # Main app with routes
│   │   └── index.css    # Global styles
│   └── package.json
├── pom.xml              # Maven dependencies
└── start.bat            # Quick start script
```

---

## 🔒 Security

- JWT-based stateless authentication
- Password encryption with BCrypt
- Role-based access control (RBAC)
- CORS configured for localhost development

---

## 🗺️ Roadmap

- [x] Milestone 1: User Authentication & Farmer Onboarding
- [x] Milestone 2: Blockchain Traceability
- [x] Milestone 3: Supply Chain & Orders
- [x] Milestone 4: Analytics Dashboard
- [ ] Future: Real Web3j/Ethereum integration
- [ ] Future: QR Code generation for products
- [ ] Future: Mobile responsive improvements
- [ ] Future: AI-powered price predictions

---

## 📄 License

This project is for educational purposes. 

---

**Built with 💚 for the future of transparent agriculture**
