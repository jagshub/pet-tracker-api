# README

### Installation and Setup

1.  **Install Ruby gems:**
    ```bash
    bundle install
    ```
2.  **Create the database:**
    ```bash
    rails db:create
    ```
3.  **Run migrations to set up the schema:**
    ```bash
    rails db:migrate
    ```
4.  **Run API server:**
    ```bash
    rails server
    ```

---

### Running Tests

1.  **Run all tests with detailed formatter:**
    ```bash
    rspec -fd
    ```

---

### API Endpoints

Use `curl` to interact with the following endpoints.

#### **Create Pets**

-   **Create a Dog:**
    ```bash
    curl -X POST http://localhost:3000/api/v1/pets \
    -H "Content-Type: application/json" \
    -d '{
    "pet": {
    "type": "Dog",
    "tracker_type": "medium",
    "owner_id": 456,
    "in_zone": false
    }
    }'
    ```

-   **Create a Cat:**
    ```bash
    curl -X POST http://localhost:3000/api/v1/pets \
    -H "Content-Type: application/json" \
    -d '{
    "pet": {
    "type": "Cat",
    "tracker_type": "small",
    "owner_id": 123,
    "in_zone": true,
    "lost_tracker": false
    }
    }'
    ```

#### **Read Pets**

-   **List all pets:**
    ```bash
    curl -X GET http://localhost:3000/api/v1/pets
    ```

-   **Get a pet by ID:**
    ```bash
    curl http://localhost:3000/api/v1/pets/1
    ```

#### **Get Statistics**

-   **Get pets out of zone stats:**
    ```bash
    curl -X GET http://localhost:3000/api/v1/pets/out_of_zone_stats
    ```