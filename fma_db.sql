-- CREATE DATABASE fma_db

USE fma_db;

DROP TABLE IF EXISTS missions;
DROP TABLE IF EXISTS villains;
DROP TABLE IF EXISTS heroes;

CREATE TABLE heroes (
	hero_id INT AUTO_INCREMENT PRIMARY KEY,
    hero_name VARCHAR(100),
    alias VARCHAR(100),
    power VARCHAR(100)
);

CREATE TABLE villains (
villain_id INT AUTO_INCREMENT PRIMARY KEY,
villain_name VARCHAR(100),
threat_level VARCHAR(100)
);

 CREATE TABLE missions (
 	mission_id INT AUTO_INCREMENT PRIMARY KEY,
     hero_id INT NOT NULL, -- foreign key
     villain_id INT NOT NULL, -- foreign key
     success BOOLEAN,
     FOREIGN KEY (hero_id) REFERENCES heroes(hero_id),
     FOREIGN KEY (villain_id) REFERENCES villains(villain_id)
);


 INSERT INTO heroes(hero_name, alias, power)
 VALUES
 	("Edward Elric", "Fullmetal Alchemist", "Transmutation"),
    ("Colonel Mustang", "Fire Alchemist", "Fire Alchemy"),
    ("Major Armstrong", "Strong-Arm Alchemist", "Combat Alchemy");
    
INSERT INTO villains (villain_name, threat_level)
	VALUES
		("Lust", "4/5"),
		("Envy", "5/5"),
		("Scar", "4/5");
        
 INSERT INTO missions (hero_id, villain_id, success)
	VALUES
		(2, 1, TRUE), 
		(1, 3, FALSE),
		(3, 2, FALSE);
-- Three or more tables created (CREATE TABLE) DONE
-- Primary key defined in each table (PRIMARY KEY) DONE
-- Sample data inserted (INSERT INTO) DONE
-- Foreign key correctly used DONE

SELECT *
FROM missions
WHERE success = TRUE;
-- SELECT query used to retrieve data (SELECT ... FROM) DONE
         
   
    