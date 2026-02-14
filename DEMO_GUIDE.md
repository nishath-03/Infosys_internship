# FarmXChain: Full Project Demo Guide

This guide will walk you through a complete demo of the FarmXChain ecosystem, including Farmer Registration, Admin Approval, the Marketplace, Distributor Logistics, and Blockchain Traceability.

---

## 🛠️ Step 0: Setup & Launch
1.  **Database**: Ensure MySQL is running on your machine.
2.  **Launch**: Double-click `LAUNCH_FARMXCHAIN.bat`.
    *   This will open two windows: one for the **Backend (Port 8085)** and one for the **Frontend (Port 5173)**.
3.  **Open App**: Go to `http://localhost:5173` in your browser.

---

## 🎬 Phase 1: Authentication & Approval Flow

### 1. New Farmer Registration
*   **Go to**: [Registration Page](http://localhost:5173/register)
*   **Action**: Register as a **Farmer** (e.g., `new.farmer@test.com`).
*   **Observation**: Try to log in immediately. It will **Fail** because the account is pending Admin approval.

### 2. Admin Approval
*   **Login as Admin**:
    *   Email: `admin@farmxchain.com`
    *   Password: `admin123`
*   **Action**: Go to the **Dashboard**. You will see the new farmer in the "Pending" list.
*   **Click Approve**. The farmer can now log in.

---

## 🌾 Phase 2: Farmer & Marketplace Flow

### 3. Add a Crop (Farmer)
*   **Login as a Pre-registered Farmer**:
    *   Email: `farmer@test.com`
    *   Password: `password123`
*   **Action**: Go to **Add Crop**. Fill in details (e.g., "Basmati Rice", "500kg", ₹70/kg).
*   **Observation**: The crop is registered. On the "My Crops" page, you'll see a **Blockchain Hash**—this is its unique digital fingerprint.

---

## 🛒 Phase 3: Marketplace & Logistics

### 4. Buying as a Retailer
*   **Login as Retailer**:
    *   Email: `retailer@test.com`
    *   Password: `password123`
*   **Action**: Go to the **Marketplace**.
*   **Observation**: You see the "Basmati Rice" listed. 
*   **Action**: Click **Buy** and enter a quantity.

### 5. Shipping as a Distributor
*   **Login as Distributor**:
    *   Email: `distributor@test.com`
    *   Password: `password123`
*   **Action**: Go to **Shipments**.
*   **Observation**: You see the new order.
*   **Action**: Click **Update**. Change location (e.g., "Nagpur Warehouse") and add IoT data (Temperature: 22°C).

### 5.5 Consumer Experience & Dashboard
*   **Login as Consumer**:
    *   Email: `consumer@test.com`
    *   Password: `password123`
*   **The Wow Factor**:
    *   **Dedicated Dashboard**: Unlike retailers, consumers see a premium dashboard with spending stats and delivery progress.
    *   **Quick Actions**: Large, modern buttons for "Fresh Marketplace" and "Traceability".
    *   **Simplified Orders**: A clean list showing exactly where their food is.

---

## 🔍 Phase 4: The "Trust" Layer (Traceability)

### 6. Scanning & Tracing
*   **Go to**: Any user can go to the **Marketplace** or their **Orders**.
*   **Action**: Click the **🔍 Trace** button on a product.
*   **The Wow Factor**:
    *   **QR Code**: Show the tutor the QR code. Scanning it (even with a phone) leads to this audit trail.
    *   **Farmer Details**: Shows exactly which farm it came from.
    *   **Audit Trail**: Shows the timeline from **Harvested** → **Verified** → **Sold to Retailer** → **Current Location (via Distibutor)**.
    *   **Blockchain**: Point out the SHA-256 hash that guarantees this data hasn't been tampered with.

---

## 🗝️ Quick Reference: Demo Accounts
All accounts use the password: `password123` (except admin).

| User | Email | Role |
| :--- | :--- | :--- |
| **Admin** | `admin@farmxchain.com` (pass: `admin123`) | System Security |
| **Farmer** | `farmer@test.com` | Production / My Crops |
| **Retailer** | `retailer@test.com` | Buyer / Marketplace |
| **Distributor** | `distributor@test.com` | Logistics / Shipments |
| **Consumer** | `consumer@test.com` | Personal Buyer / Dashboard |

---

## 💡 Technical Talking Points
*   **Blockchain**: "We use SHA-256 hashing to create an immutable digital twin of every harvest. Even if the database is changed, the hash won't match, alerting the consumer."
*   **IoT Ready**: "The shipment module is designed to integrate with GPS and temperature sensors for real-time quality monitoring."
*   **Security**: "Everything is protected by **JWT (JSON Web Tokens)** and role-based access control (RBAC)."
