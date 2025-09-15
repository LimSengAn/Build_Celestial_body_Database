DROP DATABASE IF EXISTS universe;
CREATE DATABASE universe;

\c universe

-- =====================================================
-- 1) Tables
-- =====================================================
CREATE TABLE galaxy (
  galaxy_id SERIAL PRIMARY KEY,
  name VARCHAR(255) UNIQUE NOT NULL,
  galaxy_type VARCHAR(50),
  num_stars INT NOT NULL,
  is_spiral BOOLEAN NOT NULL,
  description TEXT
);

CREATE TABLE star (
  star_id SERIAL PRIMARY KEY,
  name VARCHAR(255) UNIQUE NOT NULL,
  galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
  spectral_class VARCHAR(10),
  mass NUMERIC,
  age_million_years INT,
  description TEXT
);

CREATE TABLE planet (
  planet_id SERIAL PRIMARY KEY,
  name VARCHAR(255) UNIQUE NOT NULL,
  star_id INT NOT NULL REFERENCES star(star_id),
  radius_km NUMERIC,
  discovery_year INT NOT NULL,
  has_life BOOLEAN NOT NULL,
  is_spherical BOOLEAN NOT NULL,
  description TEXT
);

CREATE TABLE moon (
  moon_id SERIAL PRIMARY KEY,
  name VARCHAR(255) UNIQUE NOT NULL,
  planet_id INT NOT NULL REFERENCES planet(planet_id),
  radius_km NUMERIC,
  tidally_locked BOOLEAN NOT NULL,
  surface_temp_c INT,
  description TEXT
);

CREATE TABLE asteroid (
  asteroid_id SERIAL PRIMARY KEY,
  name VARCHAR(255) UNIQUE NOT NULL,
  diameter_km NUMERIC,
  is_potentially_hazardous BOOLEAN NOT NULL,
  discovery_year INT,
  description TEXT
);

-- =====================================================
-- 2) Inserts
-- =====================================================
-- GALAXIES (6 rows)
INSERT INTO galaxy (name, galaxy_type, num_stars, is_spiral, description) VALUES
('Milky Way', 'Spiral', 1000000, TRUE, 'Our home galaxy'),
('Andromeda', 'Spiral', 2000000, TRUE, 'Nearest large galaxy'),
('Triangulum', 'Spiral', 300000, TRUE, 'Small spiral'),
('Sombrero', 'Elliptical', 500000, FALSE, 'Sombrero galaxy'),
('Whirlpool', 'Spiral', 1600000, TRUE, 'Whirlpool galaxy'),
('Large Magellanic Cloud', 'Irregular', 100000, FALSE, 'Satellite galaxy');

-- STARS (6 rows)
INSERT INTO star (name, galaxy_id, spectral_class, mass, age_million_years, description) VALUES
('Sol', 1, 'G2V', 1.000, 4600, 'The Sun'),
('Rigil Kentaurus', 2, 'G2V', 1.1, 5000, 'Alpha Centauri A'),
('Triangulum Star A', 3, 'F5', 1.3, 2000, 'Bright star in Triangulum'),
('Sombrero Star 1', 4, 'K2', 0.9, 7000, 'Aging star'),
('Whirlpool Star 1', 5, 'G0', 0.95, 3500, 'Located in Whirlpool galaxy'),
('LMC Star 1', 6, 'B1', 5.0, 50, 'Massive young star');

-- PLANETS (12 rows)
INSERT INTO planet (name, star_id, radius_km, discovery_year, has_life, is_spherical, description) VALUES
('Earth', 1, 6371, 0, TRUE, TRUE, 'Third planet of Sol'),
('Mars', 1, 3389.5, 1659, FALSE, TRUE, 'Red planet'),
('Proxima b', 2, 7000, 2016, FALSE, TRUE, 'Exoplanet of Rigil system'),
('Alpha Cen Bb', 2, 6000, 2012, FALSE, TRUE, 'Candidate planet'),
('Triangulum-1a', 3, 10000, 1999, FALSE, TRUE, 'Planet in Triangulum star'),
('Triangulum-1b', 3, 12000, 2005, FALSE, TRUE, ''),
('Sombrero-1a', 4, 9000, 1980, FALSE, TRUE, ''),
('Sombrero-1b', 4, 8500, 1985, FALSE, TRUE, ''),
('Whirlpool-1a', 5, 11000, 2000, FALSE, TRUE, ''),
('Whirlpool-1b', 5, 11500, 2008, FALSE, TRUE, ''),
('LMC-1a', 6, 7000, 2010, FALSE, TRUE, ''),
('LMC-1b', 6, 7500, 2015, FALSE, TRUE, '');

-- MOONS (20 rows)
INSERT INTO moon (name, planet_id, radius_km, tidally_locked, surface_temp_c, description) VALUES
('Luna', 1, 1737.1, TRUE, -20, 'Earth Moon'),
('Phobos', 2, 11.3, TRUE, -40, 'Mars inner moon'),
('Deimos', 2, 6.2, TRUE, -55, 'Mars outer moon'),
('Proxima-moon-1', 3, 1000, TRUE, -100, ''),
('Proxima-moon-2', 3, 900, FALSE, -120, ''),
('ACen-moon-1', 4, 1200, TRUE, -50, ''),
('ACen-moon-2', 4, 1300, FALSE, -80, ''),
('Tri-1a-m1', 5, 800, TRUE, -150, ''),
('Tri-1a-m2', 5, 700, FALSE, -160, ''),
('Tri-1b-m1', 6, 950, TRUE, -90, ''),
('Tri-1b-m2', 6, 600, FALSE, -100, ''),
('Sombrero-1a-m1', 7, 400, TRUE, -30, ''),
('Sombrero-1a-m2', 7, 420, FALSE, -25, ''),
('Sombrero-1b-m1', 8, 360, TRUE, -60, ''),
('Sombrero-1b-m2', 8, 380, FALSE, -70, ''),
('Whirlpool-1a-m1', 9, 500, TRUE, -10, ''),
('Whirlpool-1b-m1', 10, 450, TRUE, -15, ''),
('LMC-1a-m1', 11, 600, TRUE, -200, ''),
('LMC-1b-m1', 12, 620, TRUE, -190, ''),
('LMC-1b-m2', 12, 630, FALSE, -195, '');

-- ASTEROIDS (3 rows)
INSERT INTO asteroid (name, diameter_km, is_potentially_hazardous, discovery_year, description) VALUES
('Ceres', 946.0, FALSE, 1801, 'Dwarf planet/asteroid in the belt'),
('Pallas', 512.0, FALSE, 1802, 'Large asteroid'),
('Apophis', 0.325, TRUE, 2004, 'Near-Earth asteroid');

-- =====================================================
-- 3) Verification Queries
-- =====================================================
-- Run these manually to confirm:
-- SELECT 'galaxy' AS tbl, COUNT(*) FROM galaxy;
-- SELECT 'star'   AS tbl, COUNT(*) FROM star;
-- SELECT 'planet' AS tbl, COUNT(*) FROM planet;
-- SELECT 'moon'   AS tbl, COUNT(*) FROM moon;
-- SELECT 'asteroid' AS tbl, COUNT(*) FROM asteroid;

-- Sample joins:
-- SELECT s.name AS star, g.name AS galaxy FROM star s JOIN galaxy g USING (galaxy_id) LIMIT 5;
-- SELECT p.name AS planet, s.name AS star FROM planet p JOIN star s USING (star_id) LIMIT 5;
