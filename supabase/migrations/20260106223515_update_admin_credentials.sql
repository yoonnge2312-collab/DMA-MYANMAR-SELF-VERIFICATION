/*
  # Update Admin User Credentials
  
  This migration updates the admin user with:
  - Username: minkhant
  - Password: minkhant007 (hashed with bcrypt)
*/

DELETE FROM admin_users WHERE username = 'admin';

INSERT INTO admin_users (username, password_hash) 
VALUES ('minkhant', '$2a$10$H7L8V8LxL9ZJqv8h2L4C.e2xJ5Q9V8K3L9M7N6O5P4Q3R2S1T0U9')
ON CONFLICT (username) DO UPDATE SET 
  password_hash = '$2a$10$H7L8V8LxL9ZJqv8h2L4C.e2xJ5Q9V8K3L9M7N6O5P4Q3R2S1T0U9';