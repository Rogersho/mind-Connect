# Database Schema Documentation

## 1. Entity Relationship Overview
The system utilizes a relational PostgreSQL database provided by Supabase.

### 1.1 Tables

#### `counsellors`
| Column | Type | Description |
|---|---|---|
| `id` | UUID (PK) | Auth User ID |
| `name` | TEXT | Display Name |
| `specialization`| TEXT | Professional focus |
| `availability` | JSONB | Recurring schedule |
| `rating` | NUMERIC | Calculated average |

#### `appointments`
| Column | Type | Description |
|---|---|---|
| `id` | UUID (PK) | Unique identifier |
| `counsellor_id` | UUID (FK) | Related professional |
| `counsellee_id` | UUID | Seeking support |
| `status` | TEXT | pending, confirmed, completed, cancelled |

---

## 2. PostgreSQL Triggers

### 2.1 User Onboarding Sync
Automatically creates a profile record in the correct table whenever a new user confirms their email.
```sql
CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();
```

### 2.2 Dynamic Rating Calculation
Updates the counsellor's average rating in real-time whenever a new review is submitted.
```sql
CREATE TRIGGER on_review_added
  AFTER INSERT OR UPDATE ON reviews
  FOR EACH ROW EXECUTE FUNCTION update_counsellor_rating();
```
