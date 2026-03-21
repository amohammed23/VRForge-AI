CREATE DATABASE IF NOT EXISTS vrforge_ai;
USE vrforge_ai;

-- 1. Users table
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('developer', 'tester', 'admin') NOT NULL DEFAULT 'developer',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Projects table
CREATE TABLE projects (
    project_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    title VARCHAR(150) NOT NULL,
    description TEXT,
    platform VARCHAR(100) DEFAULT 'Microsoft Windows',
    modality VARCHAR(100) DEFAULT 'Desktop Application',
    status ENUM('planning', 'in development', 'testing', 'completed') DEFAULT 'planning',
    cloud_protected BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 3. AI prompts table
CREATE TABLE ai_prompts (
    prompt_id INT AUTO_INCREMENT PRIMARY KEY,
    project_id INT NOT NULL,
    prompt_text TEXT NOT NULL,
    generated_output TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 4. Virtual environments table
CREATE TABLE environments (
    environment_id INT AUTO_INCREMENT PRIMARY KEY,
    project_id INT NOT NULL,
    environment_name VARCHAR(100) NOT NULL,
    environment_type ENUM('beach', 'city', 'forest', 'mountain', 'house', 'space', 'custom') DEFAULT 'custom',
    background_style VARCHAR(100),
    render_status ENUM('pending', 'generated', 'rendered') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 5. Structures table
CREATE TABLE structures (
    structure_id INT AUTO_INCREMENT PRIMARY KEY,
    environment_id INT NOT NULL,
    structure_name VARCHAR(100) NOT NULL,
    structure_type VARCHAR(100),
    material_style VARCHAR(100),
    position_x DECIMAL(10,2) DEFAULT 0.00,
    position_y DECIMAL(10,2) DEFAULT 0.00,
    position_z DECIMAL(10,2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (environment_id) REFERENCES environments(environment_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 6. Avatars table
CREATE TABLE avatars (
    avatar_id INT AUTO_INCREMENT PRIMARY KEY,
    project_id INT NOT NULL,
    avatar_name VARCHAR(100) NOT NULL,
    avatar_type VARCHAR(100),
    movement_style VARCHAR(100),
    customization_data TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 7. Game features table
CREATE TABLE features (
    feature_id INT AUTO_INCREMENT PRIMARY KEY,
    project_id INT NOT NULL,
    feature_name VARCHAR(150) NOT NULL,
    feature_description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 8. Test sessions table
CREATE TABLE test_sessions (
    test_id INT AUTO_INCREMENT PRIMARY KEY,
    project_id INT NOT NULL,
    tester_id INT NOT NULL,
    headset_used VARCHAR(100),
    feedback TEXT,
    test_result ENUM('pass', 'fail', 'needs improvement') DEFAULT 'needs improvement',
    tested_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (tester_id) REFERENCES users(user_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 9. Access control table
CREATE TABLE access_controls (
    access_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    project_id INT NOT NULL,
    access_level ENUM('read', 'write', 'admin') DEFAULT 'read',
    granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);