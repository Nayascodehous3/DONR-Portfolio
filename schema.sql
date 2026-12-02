CREATE DATABASE IF NOT EXISTS donr CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE donr;

CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(120) NOT NULL,
  email VARCHAR(190) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  role ENUM('volunteer','donor','organization') NOT NULL DEFAULT 'donor',
  organization_name VARCHAR(180) NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS opportunities (
  id INT AUTO_INCREMENT PRIMARY KEY,
  organization_id INT NOT NULL,
  title VARCHAR(180) NOT NULL,
  description TEXT NOT NULL,
  category VARCHAR(80) NOT NULL DEFAULT 'Community',
  location VARCHAR(180) NOT NULL,
  event_date DATE NULL,
  hours DECIMAL(5,2) NOT NULL DEFAULT 0,
  capacity INT NOT NULL DEFAULT 25,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (organization_id) REFERENCES users(id) ON DELETE CASCADE
);
CREATE TABLE IF NOT EXISTS volunteer_signups (
  id INT AUTO_INCREMENT PRIMARY KEY,
  opportunity_id INT NOT NULL,
  volunteer_id INT NOT NULL,
  status ENUM('registered','attended','cancelled') NOT NULL DEFAULT 'registered',
  hours_completed DECIMAL(5,2) NOT NULL DEFAULT 0,
  signed_up_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY unique_volunteer_opportunity (opportunity_id, volunteer_id),
  FOREIGN KEY (opportunity_id) REFERENCES opportunities(id) ON DELETE CASCADE,
  FOREIGN KEY (volunteer_id) REFERENCES users(id) ON DELETE CASCADE
);
CREATE TABLE IF NOT EXISTS donation_listings (
  id INT AUTO_INCREMENT PRIMARY KEY,
  organization_id INT NOT NULL,
  title VARCHAR(180) NOT NULL,
  description TEXT NOT NULL,
  category ENUM('Food','Clothing','Hygiene','Household','Other') NOT NULL DEFAULT 'Other',
  quantity VARCHAR(100) NOT NULL,
  location VARCHAR(180) NOT NULL,
  status ENUM('available','partially_fulfilled','fulfilled') NOT NULL DEFAULT 'available',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (organization_id) REFERENCES users(id) ON DELETE CASCADE
);
CREATE TABLE IF NOT EXISTS donation_records (
  id INT AUTO_INCREMENT PRIMARY KEY,
  listing_id INT NOT NULL,
  donor_id INT NOT NULL,
  amount_or_quantity VARCHAR(120) NOT NULL,
  message VARCHAR(500) NULL,
  status ENUM('pledged','received','cancelled') NOT NULL DEFAULT 'pledged',
  pledged_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (listing_id) REFERENCES donation_listings(id) ON DELETE CASCADE,
  FOREIGN KEY (donor_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Optional demo data: create a demo organization and sample needs/opportunities.
INSERT IGNORE INTO users (id,name,email,password_hash,role,organization_name)
VALUES (1,'DONR Demo Organization','demo-org@donr.local','!demo-account-password-not-loginable','organization','DONR Community Center');
INSERT INTO opportunities (organization_id,title,description,category,location,event_date,hours,capacity)
SELECT 1,'Community Food Pantry Volunteer','Help sort grocery donations, prepare pantry bags, and welcome neighbors.','Food','Baltimore, MD',DATE_ADD(CURDATE(), INTERVAL 7 DAY),3,20
WHERE NOT EXISTS (SELECT 1 FROM opportunities WHERE title='Community Food Pantry Volunteer');
INSERT INTO opportunities (organization_id,title,description,category,location,event_date,hours,capacity)
SELECT 1,'Neighborhood Clothing Drive','Organize donated clothing by size and prepare items for distribution.','Clothing','Baltimore, MD',DATE_ADD(CURDATE(), INTERVAL 14 DAY),2,15
WHERE NOT EXISTS (SELECT 1 FROM opportunities WHERE title='Neighborhood Clothing Drive');
INSERT INTO donation_listings (organization_id,title,description,category,quantity,location)
SELECT 1,'Shelf-stable food essentials','Seeking canned vegetables, pasta, rice, and other unopened shelf-stable items.','Food','50 grocery bags','Baltimore, MD'
WHERE NOT EXISTS (SELECT 1 FROM donation_listings WHERE title='Shelf-stable food essentials');
INSERT INTO donation_listings (organization_id,title,description,category,quantity,location)
SELECT 1,'Winter clothing for adults','Clean coats, sweaters, gloves, and warm socks in all adult sizes.','Clothing','30 clothing items','Baltimore, MD'
WHERE NOT EXISTS (SELECT 1 FROM donation_listings WHERE title='Winter clothing for adults');
