# 🚗 RaadRaac — Fleet Management System

<div align="center">

# 🚗 RaadRaac

### Smart Fleet Management System

A modern mobile application designed to help organizations manage vehicles, drivers, trips, fuel, maintenance, and real-time location tracking.

<br>

[![Flutter](https://img.shields.io/badge/Flutter-3.44.1-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-3.12.1-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev/)
[![Firebase](https://img.shields.io/badge/Firebase-Backend-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)](https://firebase.google.com/)
[![Google Maps](https://img.shields.io/badge/Google%20Maps-Integration-4285F4?style=for-the-badge&logo=googlemaps&logoColor=white)](https://maps.google.com/)

</div>

---

## 📌 About The Project

**RaadRaac** is a mobile-based Fleet Management System developed to help organizations efficiently manage and monitor their vehicles and drivers.

The application provides a centralized platform for managing fleet information, monitoring driver locations, tracking trips, managing fuel and maintenance information, and receiving important notifications.

RaadRaac supports different user roles, including **Administrators and Drivers**, with Firebase used for authentication and cloud-based data management.

---

## 🎯 Project Objectives

The main objectives of RaadRaac are to:

- 🚗 Manage company vehicles
- 👨‍✈️ Manage drivers
- 📍 Monitor driver and vehicle locations
- 🗺️ Provide GPS-based location tracking
- ⛽ Monitor fuel information
- 🔧 Manage vehicle maintenance
- 🛣️ Store and manage trip history
- 🔔 Provide system notifications
- 📊 Provide fleet information and reports
- 🔐 Provide secure user authentication
- ☁️ Store and manage fleet data using cloud services

---

# ✨ Key Features

## 🔐 Authentication

RaadRaac provides authentication and role-based access for system users.

- User Login
- User Registration
- Firebase Authentication
- Role-based Access
- Administrator Access
- Driver Access
- Secure User Management

### 📸 Login & Authentication

<!-- Add your screenshot here -->

<p align="center">
  <img src="screenshots/login.png" width="280">
  <img src="screenshots/register.png" width="280">
</p>

---

# 📊 Admin Dashboard

The Admin Dashboard provides administrators with an overview of the fleet and quick access to the main management functions.

### Dashboard Includes

- 🚗 Total Vehicles
- 👨‍✈️ Total Drivers
- 🛣️ Active Trips
- 🔧 Maintenance Information
- 📍 Location Overview
- 📊 Fleet Overview
- 🔔 Notifications
- ⚡ Quick Navigation

### 📸 Admin Dashboard

<!-- Add your screenshot here -->

<p align="center">
  <img src="screenshots/admin-dashboard.png" width="300">
</p>

---

# 🚗 Vehicle Management

Administrators can manage company vehicles and maintain important vehicle information.

### Features

- Add vehicles
- View vehicle information
- Update vehicle information
- Manage vehicle records
- Monitor vehicle status
- Assign vehicles to drivers

### 📸 Vehicle Management

<!-- Add your screenshot here -->

<p align="center">
  <img src="screenshots/vehicles.png" width="300">
</p>

---

# 👨‍✈️ Driver Management

The system allows administrators to manage driver information and monitor driver activity.

### Features

- Add drivers
- View driver information
- Update driver information
- Manage driver profiles
- Monitor driver status
- Assign drivers to vehicles

### 📸 Driver Management

<!-- Add your screenshot here -->

<p align="center">
  <img src="screenshots/drivers.png" width="300">
</p>

---

# 🗺️ Real-Time Location Tracking

RaadRaac uses GPS-based location tracking to help administrators monitor driver locations.

The system can display the current location of drivers on a map and provide location information to the administrator.

### Features

- 📍 Current driver location
- 🛰️ GPS-based tracking
- 🗺️ Google Maps integration
- 👥 Multiple driver locations
- 🔄 Location updates
- ⚠️ GPS status monitoring

### 📸 Live Tracking

<!-- Add your screenshot here -->

<p align="center">
  <img src="screenshots/live-map.png" width="600">
</p>

---

# 🛣️ Trip Management

RaadRaac provides trip tracking and trip history functionality.

### Features

- Start and stop trip tracking
- Record trip information
- View trip history
- Monitor trip status
- Track driver movement
- Store previous locations

### 📸 Trip History

<!-- Add your screenshot here -->

<p align="center">
  <img src="screenshots/trip-history.png" width="300">
</p>

---

# ⛽ Fuel Management

The system provides functionality for monitoring and managing vehicle fuel information.

### Features

- Fuel status
- Fuel information
- Fuel monitoring
- Driver fuel updates
- Fuel-related records

### 📸 Fuel Management

<!-- Add your screenshot here -->

<p align="center">
  <img src="screenshots/fuel.png" width="300">
</p>

---

# 🔧 Maintenance Management

RaadRaac helps administrators keep track of vehicle maintenance information.

### Features

- Maintenance records
- Vehicle issue reporting
- Maintenance status
- Driver issue reports
- Maintenance information management

### 📸 Maintenance

<!-- Add your screenshot here -->

<p align="center">
  <img src="screenshots/maintenance.png" width="300">
</p>

---

# 🔔 Notifications

The system provides notifications to help administrators and drivers stay informed about important fleet activities.

### Notification Examples

- 🚗 Vehicle updates
- 🔧 Maintenance alerts
- 📍 GPS status
- 🛣️ Trip updates
- ⚠️ Important system notifications

### 📸 Notifications

<!-- Add your screenshot here -->

<p align="center">
  <img src="screenshots/notifications.png" width="300">
</p>

---

# 👤 Driver Module

Drivers have a dedicated interface for interacting with the fleet management system.

### Driver Features

- 👤 Driver Profile
- 📍 Share current location
- ⛽ Update fuel information
- 🔧 Report vehicle issues
- 🛣️ View assigned trip information
- 🔔 Receive notifications
- 📡 GPS tracking

### 📸 Driver Dashboard

<!-- Add your screenshot here -->

<p align="center">
  <img src="screenshots/driver-dashboard.png" width="300">
</p>

---

# 👤 User Roles

RaadRaac uses role-based access to provide different functionalities for administrators and drivers.

| Role | Main Responsibilities |
|------|-----------------------|
| 👨‍💼 Administrator | Manage vehicles, drivers, trips, maintenance, locations and notifications |
| 👨‍✈️ Driver | Share location, update fuel information, report issues and view assigned information |

---

# 🏗️ System Architecture

The application follows a mobile-cloud architecture.

```text
                    ┌──────────────────────┐
                    │      RaadRaac App    │
                    │      Flutter/Dart    │
                    └──────────┬───────────┘
                               │
              ┌────────────────┼────────────────┐
              │                │                │
              ▼                ▼                ▼
       Firebase Auth      Cloud Firestore   Google Maps
              │                │                │
              ▼                ▼                ▼
        User Login       Fleet Data       GPS Location
        & Roles          & Records        Visualization
