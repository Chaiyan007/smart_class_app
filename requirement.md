# Product Requirement Document (PRD)
## Smart Class Attendance & Engagement Tracking App

### Document Information
- **Version:** 1.0
- **Status:** Draft
- **Date:** March 2026
- **Project Type:** MVP (Minimum Viable Product)

---

## 1. Problem Statement
มหาวิทยาลัยต้องการแอปพลิเคชันที่ช่วยยืนยันการเข้าเรียนและติดตามการมีส่วนร่วมของนักศึกษาในห้องเรียนอย่างแท้จริง

**Objective:** สร้างระบบดิจิทัลเพื่อ:
- ยืนยันตัวตนและสถานที่ของนักศึกษาในห้องเรียน
- บันทึกความเข้าใจและการสะท้อนความคิดของนักศึกษา
- ลดการนอกห้องเรียนและเพิ่มความรับผิดชอบของนักศึกษา

---

## 2. Target Users & Stakeholders
### Primary Users
- **นักศึกษา:** ผู้ใช้หลักในการเช็คชื่อเข้า-ออกและกรอกแบบสะท้อนความคิด

### Secondary Stakeholders
- **อาจารย์:** ดูข้อมูลการเข้าเรียนและความคิดเห็นของนักศึกษา (scope สำหรับ phase 2)
- **เจ้าหน้าที่สำนักทะเบียน:** วิเคราะห์สถิติการเข้าเรียน (scope สำหรับ phase 2)

---

## 3. Core Features (MVP)

### 3.1 Check-in Feature
- **Description:** นักศึกษากดปุ่ม Check-in ก่อนเรียน
- **Functionality:**
  - บันทึกพิกัด GPS (verify ว่า user อยู่ในบริเวณห้องเรียน)
  - บันทึก Timestamp การเข้า
  - สแกน QR Code ประจำวิชา (พิมพ์อยู่ในห้อง)
  - ตัวเลือก: ยืนยันด้วยรหัสประจำตัว

### 3.2 Check-out Feature
- **Description:** นักศึกษากดปุ่ม Check-out หลังเลิกเรียน
- **Functionality:**
  - สแกน QR Code ประจำวิชาหรือปุ่ม "Finish Class"
  - บันทึกพิกัด GPS
  - บันทึก Timestamp การออก

### 3.3 Pre-Class Learning Reflection Form
- **Field 1:** หัวข้อที่เรียนในคลาสที่แล้ว (Text area)
- **Field 2:** สิ่งที่คาดหวังจะเรียนในวันนี้ (Text area)
- **Field 3:** ระดับอารมณ์ก่อนเรียน (1-5 scale: น้อย -> มาก)
- **Submission:** บันทึกหลังสแกน QR Code

### 3.4 Post-Class Learning Reflection Form
- **Field 1:** สิ่งที่ได้เรียนรู้ในวันนี้ (Text area, free form)
- **Field 2:** ข้อเสนอแนะถึงวิชา/ผู้สอน (Text area, optional)
- **Field 3:** ความพึงพอใจต่อบทเรียน (1-5 scale, optional)
- **Submission:** บันทึกหลังสแกน QR Code

### 3.5 Data Persistence
- **Feature:** เก็บข้อมูลลงใน Local Storage (Shared Preferences)
- **Purpose:** ไม่ต้องเชื่อมต่ออินเทอร์เน็ตเมื่อบันทึกข้อมูล
- **Sync Option:** อัปโหลดไปยัง backend/Firebase เมื่อเชื่อมต่อ (phase 2)

---

## 4. User Flow Diagram

### 4.1 Check-in Flow
```
[App Home] 
  ↓
[Tap "Check-in" Button]
  ↓
[Request GPS Permission] → [Get Current Location] → [Verify Location (optional)]
  ↓
[Prompt: "Scan QR Code"]
  ↓
[Camera opens for QR scanning]
  ↓
[QR Code detected → Validate Course Code]
  ↓
[Show Pre-class Reflection Form]
  ↓
[User fills in 3 fields + Mood rating]
  ↓
[Tap "Submit"]
  ↓
[Data saved locally + Show Success Message]
  ↓
[Return to Home Screen]
```

### 4.2 Check-out Flow
```
[App Home]
  ↓
[Tap "Finish Class" or "Check-out" Button]
  ↓
[Request GPS Permission] → [Get Current Location]
  ↓
[Prompt: "Scan QR Code" or "Auto-detect class end"]
  ↓
[QR Code scanned/verified]
  ↓
[Show Post-class Reflection Form]
  ↓
[User fills in 3 fields (2 required, 1 optional)]
  ↓
[Tap "Submit"]
  ↓
[Data saved locally + Show Success Message]
  ↓
[Return to Home Screen]
```

---

## 5. Data Model & Fields

### 5.1 Check-in Record
| Field | Type | Required | Example |
|-------|------|----------|---------|
| check_in_timestamp | DateTime | Yes | 2026-03-13 08:30:45 |
| check_in_latitude | Double | Yes | 13.7563 |
| check_in_longitude | Double | Yes | 100.5018 |
| qr_code_data | String | Yes | "CS101-2026-01" |
| previous_topic | String | Yes | "Object-Oriented Programming" |
| expected_topic | String | Yes | "Design Patterns" |
| pre_mood_rating | Int (1-5) | Yes | 4 |
| device_id | String | Yes | "device_12345" |
| session_id | String | Yes | "session_20260313_cs101" |

### 5.2 Check-out Record
| Field | Type | Required | Example |
|-------|------|----------|---------|
| check_out_timestamp | DateTime | Yes | 2026-03-13 10:00:15 |
| check_out_latitude | Double | Yes | 13.7563 |
| check_out_longitude | Double | Yes | 100.5018 |
| qr_code_data | String | Yes | "CS101-2026-01" |
| learned_today | String | Yes | "Singleton & Factory patterns" |
| feedback_for_instructor | String | No | "More code examples would help" |
| post_satisfaction_rating | Int (1-5) | No | 5 |
| device_id | String | Yes | "device_12345" |
| session_id | String | Yes | "session_20260313_cs101" |

---

## 6. Acceptance Criteria

### Check-in Feature
- [ ] User taps "Check-in" button and GPS is captured within 10 seconds
- [ ] QR Code scanning works with camera and validates against course database
- [ ] Pre-reflection form displays all 3 fields with proper validation
- [ ] Data is saved locally even without internet connection
- [ ] Success message confirms check-in with timestamp

### Check-out Feature
- [ ] User taps "Check-out" and GPS is captured successfully
- [ ] Post-reflection form accepts free-form text input
- [ ] Optional fields can be skipped without validation errors
- [ ] Data is saved locally and timestamped accurately

### Data Storage
- [ ] Local storage persists data across app restarts
- [ ] Multiple check-ins/outs for different classes can be stored
- [ ] Data is not lost when app is closed unexpectedly

---

## 7. Non-Functional Requirements

### 7.1 Performance
- App should load in < 2 seconds on average devices (4GB RAM, Android 10+)
- QR scanning should detect code within 3-5 seconds
- Form submission should complete within 1 second

### 7.2 Usability
- UI should be intuitive for Thai-speaking users
- All text should be in Thai language
- Large buttons (minimum 48x48 dp) for easy tapping
- Support Android and iOS (cross-platform Flutter app)

### 7.3 Reliability
- No data loss on app crash or unexpected termination
- Handle offline scenarios gracefully
- GPS timeout should be < 15 seconds with fallback option

### 7.4 Security
- Sensitive data (GPS, personal reflections) stored securely on device
- QR Code data should not be exposed in logs
- Consider encryption for local database (phase 2)

---

## 8. Constraints & Assumptions

### Constraints
- MVP scope limited to check-in/out and reflection forms only
- No backend server in phase 1 (local storage only)
- No user authentication/login in MVP
- No instructor/admin dashboard in MVP
- GPS accuracy ±50 meters acceptable for MVP

### Assumptions
- Smartphone with GPS capability available in classroom
- WiFi/Internet available outside classroom (for future data sync)
- QR code printed and displayed in each classroom
- One check-in and one check-out per class session per student
- All users have Thai language support

---

## 9. Tech Stack

### Frontend
- **Framework:** Flutter (Dart)
- **Minimum SDK:** Android 10 (API 29) / iOS 12
- **Target SDK:** Latest stable

### Core Packages
- **geolocator:** GPS location services
- **qr_code_scanner:** QR code scanning
- **intl:** Internationalization & date formatting (Thai support)
- **shared_preferences:** Local persistent storage
- **uuid:** Generate unique session/device IDs

### Local Storage
- **Shared Preferences:** Key-value storage for MVP (suitable for 100-1000 records)
- **Future:** SQLite or Hive for scalability (phase 2)

### Deployment (Phase 2)
- **Backend:** Firebase (Firestore or Realtime Database)
- **Hosting:** Firebase Hosting or Google Cloud
- **Analytics:** Firebase Analytics
- **Authentication:** Firebase Authentication (for phase 2)

### Development Tools
- **IDE:** Android Studio / VS Code + Flutter extension
- **Version Control:** Git + GitHub
- **CI/CD:** GitHub Actions (optional, for phase 2)

---

## 10. Success Metrics

### Adoption
- [ ] Successfully installed on minimum 100 test devices
- [ ] 90% of students complete check-in without errors
- [ ] Average check-in time < 1 minute

### Data Quality
- [ ] 95% of check-in attempts result in valid GPS + QR code
- [ ] 80% of reflections have text input (not empty)
- [ ] Zero data loss across 50+ test sessions

### User Experience
- [ ] App stability: 0 crashes during 1 hour continuous use
- [ ] Battery consumption < 5% per check-in/out session
- [ ] User satisfaction (feedback): 4.0+ out of 5.0

---

## 11. Out of Scope (Phase 2+)

- User authentication & login system
- Instructor dashboard & analytics
- Email/SMS notifications
- Backend data synchronization
- Admin panel for QR code management
- Real-time attendance reporting
- Integration with university SIS (Student Information System)
- Mobile payment features
- Advanced analytics & machine learning

---

## 12. Timeline & Milestones

| Milestone | Target Date | Deliverables |
|-----------|------------|--------------|
| Phase 1 (MVP) | March 2026 | Check-in/out, Reflection forms, Local storage |
| Phase 2 (Sync) | Q2 2026 | Firebase backend, Data sync, Basic admin |
| Phase 3 (Analytics) | Q3 2026 | Dashboard, Reports, Advanced features |

---

## 13. Risk Assessment

| Risk | Severity | Mitigation |
|------|----------|-----------|
| GPS inaccuracy in indoor environments | Medium | Allow manual location verification option |
| QR code not scanned properly | Medium | Implement retry logic + fallback pin code |
| Data corruption on device | High | Regular local backups, data validation |
| Low adoption rate | Medium | Conduct UX testing, gather feedback early |

---

## 14. Notes & Additional Considerations

- **Language:** Thai UI recommended for better user experience
- **Accessibility:** Consider accessibility for visually impaired users (phase 2)
- **Privacy:** Inform users about GPS data collection and retention policy
- **Testing:** Include QR code scanning tests with various lighting conditions
- **Documentation:** Prepare user guide in Thai and English