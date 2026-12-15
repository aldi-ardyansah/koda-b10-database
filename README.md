# Koda Batch 10 - Weekly 9

Database project untuk aplikasi WargaReport menggunakan PostgreSQL.

## ERD Mermaid

```mermaid
erDiagram
    USERS ||--o{ REPORTS : creates
    USERS o|--o{ REPORTS : assigned_to
    USERS ||--o{ REPORT_VOTES : gives
    USERS ||--o{ NOTIFICATIONS : receives
    USERS o|--o{ REPORT_STATUS_HISTORY : changes
    AGENCIES o|--o{ REPORTS : handles
    REPORT_CATEGORIES ||--o{ REPORTS : classifies
    REPORT_CATEGORIES ||--o{ SLA_BENCHMARKS : defines
    REPORTS ||--o{ REPORT_ATTACHMENTS : contains
    REPORTS ||--o{ REPORT_STATUS_HISTORY : tracks
    REPORTS ||--o{ REPORT_VOTES : gets
    REPORTS o|--o{ NOTIFICATIONS : relates_to
    USERS {
      bigint id PK
      varchar name
      varchar email UK
      text password_hash
      varchar role
    }
    AGENCIES {
      bigint id PK
      varchar name UK
      varchar code UK
    }
    REPORT_CATEGORIES {
      bigint id PK
      varchar name UK
      varchar slug UK
    }
    REPORTS {
      bigint id PK
      varchar tracking_code UK
      bigint user_id FK
      bigint category_id FK
      bigint agency_id FK
      bigint assigned_officer_id FK
      varchar status
      varchar priority
      timestamptz due_at
    }
    REPORT_ATTACHMENTS {
      bigint id PK
      bigint report_id FK
      text file_path
    }
    REPORT_STATUS_HISTORY {
      bigint id PK
      bigint report_id FK
      bigint changed_by FK
      varchar old_status
      varchar new_status
    }
    REPORT_VOTES {
      bigint id PK
      bigint report_id FK
      bigint user_id FK
    }
    NOTIFICATIONS {
      bigint id PK
      bigint user_id FK
      bigint report_id FK
      timestamptz read_at
    }
    SLA_BENCHMARKS {
      bigint id PK
      bigint category_id FK
      varchar priority
      integer response_hours
      integer resolution_hours
    }
```

## ERD DbDiagram
```
Table users {
  id bigint [pk, increment]
  name varchar(100) [not null]
  email varchar(255) [not null, unique]
  phone varchar(20) [unique]
  nik varchar(16) [unique]
  password_hash text [not null]
  profile_image text
  role varchar(20) [not null, note: 'user, officer, admin']
  is_active boolean [not null, default: true]
  created_at timestamptz [not null, default: `now()`]
  updated_at timestamptz [not null, default: `now()`]
}
Table agencies {
  id bigint [pk, increment]
  name varchar(150) [not null, unique]
  code varchar(30) [not null, unique]
  description text
  email varchar(255)
  phone varchar(20)
  address text
  is_active boolean [not null, default: true]
  created_at timestamptz [not null, default: `now()`]
  updated_at timestamptz [not null, default: `now()`]
}
Table report_categories {
  id bigint [pk, increment]
  name varchar(100) [not null, unique]
  slug varchar(120) [not null, unique]
  description text
  icon varchar(255)
  is_active boolean [not null, default: true]
  created_at timestamptz [not null, default: `now()`]
  updated_at timestamptz [not null, default: `now()`]
}
Table reports {
  id bigint [pk, increment]
  tracking_code varchar(30) [not null, unique]
  user_id bigint [not null]
  category_id bigint [not null]
  agency_id bigint
  assigned_officer_id bigint
  title varchar(200) [not null]
  description text [not null]
  status varchar(30) [not null, default: 'Submitted']
  priority varchar(20) [not null, default: 'normal']
  address text [not null]
  place varchar(255)
  district varchar(100)
  city varchar(100)
  province varchar(100)
  latitude decimal(10,7)
  longitude decimal(10,7)
  due_at timestamptz
  resolved_at timestamptz
  created_at timestamptz [not null, default: `now()`]
  updated_at timestamptz [not null, default: `now()`]
}
Table report_attachments {
  id bigint [pk, increment]
  report_id bigint [not null]
  file_name varchar(255) [not null]
  file_path text [not null]
  mime_type varchar(100) [not null]
  file_size bigint [not null]
  attachment_type varchar(20) [not null, default: 'evidence']
  created_at timestamptz [not null, default: `now()`]
}
Table report_status_history {
  id bigint [pk, increment]
  report_id bigint [not null]
  changed_by bigint
  old_status varchar(30)
  new_status varchar(30) [not null]
  note text
  created_at timestamptz [not null, default: `now()`]
}
Table report_votes {
  id bigint [pk, increment]
  report_id bigint [not null]
  user_id bigint [not null]
  created_at timestamptz [not null, default: `now()`]
  indexes { (report_id, user_id) [unique] }
}
Table notifications {
  id bigint [pk, increment]
  user_id bigint [not null]
  report_id bigint
  title varchar(200) [not null]
  message text [not null]
  type varchar(50) [not null]
  read_at timestamptz
  created_at timestamptz [not null, default: `now()`]
}
Table sla_benchmarks {
  id bigint [pk, increment]
  category_id bigint [not null]
  priority varchar(20) [not null]
  response_hours integer [not null]
  resolution_hours integer [not null]
  created_at timestamptz [not null, default: `now()`]
  updated_at timestamptz [not null, default: `now()`]
  indexes { (category_id, priority) [unique] }
}
Ref: reports.user_id > users.id
Ref: reports.category_id > report_categories.id
Ref: reports.agency_id > agencies.id
Ref: reports.assigned_officer_id > users.id
Ref: report_attachments.report_id > reports.id
Ref: report_status_history.report_id > reports.id
Ref: report_status_history.changed_by > users.id
Ref: report_votes.report_id > reports.id
Ref: report_votes.user_id > users.id
Ref: notifications.user_id > users.id
Ref: notifications.report_id > reports.id
Ref: sla_benchmarks.category_id > report_categories.id
```