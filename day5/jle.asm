Finalized App Idea: AI-Secured Personal Document Vault

Application Name: Sentinel Vault

This application allows users to upload, store, and manage their personal documents. The core security feature is a microservice that monitors the user's file access patterns (when, how often, and which types of files are accessed) and flags attempts that deviate from the established norm.

MERN & Microservice Breakdown

Service	Stack	Key Responsibilities
1. Vault & User Service	MERN (Node/Express)	Auth: User registration and JWT-based authentication. File Metadata: Stores document titles, user IDs, and permissions in MongoDB. Activity Log: Logs every file action (access, download, delete) in a dedicated collection. Gateway: Communicates with the AI service.
2. AI Security Service	Python/Flask/Scikit-learn	Training: Trains the anomaly detection model (e.g., Isolation Forest) on a user's normal historical access patterns. Prediction: Exposes an API endpoint to check if a new access attempt is anomalous.

Data Flow and Security Scenario

    User Action (React): A logged-in user clicks to download a file at 3 AM.

    API Call (Express): Express logs the event in MongoDB (timestamp, file_type, action).

    Microservice Check: Express sends the current action's features (e.g., hour_of_day: 3, file_type: pdf, day_of_week: Sunday) to the Python AI service.

    AI Prediction: The Python service checks: "Does this access attempt deviate significantly from this user's usual patterns?"

    Feedback (Express):

        Normal: Express serves the file.

        Anomaly Detected: Express blocks the download, logs a high-severity alert in MongoDB, and triggers a real-time notification to the user's dashboard (React).

    User Feedback (Email/Alert): If an anomaly is high-severity, the Express service sends an immediate email alert to the user: "Unusual activity detected at 3:00 AM. Please confirm this was you."