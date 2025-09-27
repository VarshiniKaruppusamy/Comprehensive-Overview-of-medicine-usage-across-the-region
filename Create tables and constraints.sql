Create tables and constraints:

-- 1. burden_disease
CREATE TABLE burden_disease (
    id SERIAL PRIMARY KEY,
    country VARCHAR(100),
    code VARCHAR(10),
    year INT,
    dalys FLOAT,
    percentage_total FLOAT,
    
    CONSTRAINT unique_country_year UNIQUE (code, year)
);

-- 2. description
CREATE TABLE disease_description (
    id INT AUTO_INCREMENT PRIMARY KEY,
    disease VARCHAR(100) NOT NULL,
    description TEXT NOT NULL
);
ALTER TABLE disease_description
ADD CONSTRAINT unique_disease_name UNIQUE (disease);

-- 3. diet
CREATE TABLE diet (
    Disease VARCHAR(100),
    Diet TEXT
); 
ALTER TABLE diet
ADD CONSTRAINT pk_diet PRIMARY KEY (Disease);

-- 4. hospitals
CREATE TABLE hospitals (
    X FLOAT,
    Y FLOAT,
    OBJECTID INT PRIMARY KEY,
    ID VARCHAR(50),
    NAME VARCHAR(255),
    ADDRESS VARCHAR(255),
    CITY VARCHAR(100),
    STATE VARCHAR(10),
    ZIP VARCHAR(10),
    ZIP4 VARCHAR(10),
    TELEPHONE VARCHAR(20),
    TYPE VARCHAR(100),
    STATUS VARCHAR(50),
    POPULATION INT,
    COUNTY VARCHAR(100),
    COUNTYFIPS VARCHAR(10),
    COUNTRY VARCHAR(100),
    LATITUDE FLOAT,
    LONGITUDE FLOAT,
    NAICS_CODE VARCHAR(20),
    NAICS_DESC VARCHAR(255),
    SOURCE VARCHAR(100),
    SOURCEDATE DATE,
    VAL_METHOD VARCHAR(100),
    VAL_DATE DATE,
    WEBSITE VARCHAR(255),
    STATE_ID VARCHAR(50),
    ALT_NAME VARCHAR(255),
    ST_FIPS VARCHAR(10),
    OWNER VARCHAR(100),
    TTL_STAFF INT,
    BEDS INT,
    TRAUMA VARCHAR(10),
    HELIPAD VARCHAR(10)
);
ALTER TABLE hospital
ADD CONSTRAINT unique_hospital_id UNIQUE (ID);

-- 5. infectious_disease
CREATE TABLE infectious_disease (
    id INT AUTO_INCREMENT PRIMARY KEY,
    disease VARCHAR(100) NOT NULL,
    county VARCHAR(100) NOT NULL,
    year INT NOT NULL,
    sex VARCHAR(10) CHECK (sex IN ('Male', 'Female', 'Total')),
    count INT,
    population INT,
    rate FLOAT,
    ci_lower FLOAT,
    ci_upper FLOAT,
    unstable BOOLEAN
);
ALTER TABLE infectious_disease
ADD CONSTRAINT unique_disease_county_year_sex UNIQUE (disease, county, year, sex);

-- 6. medication
CREATE TABLE medication (
    id INT AUTO_INCREMENT PRIMARY KEY,
    disease VARCHAR(100) NOT NULL,
    medication TEXT NOT NULL
);
ALTER TABLE medication
ADD CONSTRAINT unique_disease_medication UNIQUE (disease);

-- 7. medicine_detail
CREATE TABLE medicine_detail (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(100),
    dosage_form VARCHAR(50),
    strength VARCHAR(50),
    manufacturer VARCHAR(150),
    indication VARCHAR(255),
    classification VARCHAR(100)
);
ALTER TABLE medicine_detail
ADD CONSTRAINT unique_medicine_name UNIQUE (name);

-- 8. patients_appointment
CREATE TABLE patients_appointment (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    age INT CHECK (age >= 0),
    appointment_time TIME,
    date_of_birth DATE,
    location VARCHAR(100),
    appointment_type VARCHAR(20) CHECK (appointment_type IN ('online', 'offline')),
    gender VARCHAR(10) CHECK (gender IN ('Male', 'Female', 'Other')),
    disease_name VARCHAR(100)
);


-- 9. precautions_df
CREATE TABLE precautions_df (
    id INT PRIMARY KEY,
    disease VARCHAR(100) NOT NULL,
    precaution_1 VARCHAR(255),
    precaution_2 VARCHAR(255),
    precaution_3 VARCHAR(255),
    precaution_4 VARCHAR(255)
);
ALTER TABLE precautions_df
ADD CONSTRAINT unique_disease_precaution UNIQUE (disease);

-- 10. sumptom_severity 
CREATE TABLE symptom_severity (
    id INT AUTO_INCREMENT PRIMARY KEY,
    symptom VARCHAR(100) NOT NULL,
    weight INT CHECK (weight >= 0)
);
ALTER TABLE symptom_severity
ADD CONSTRAINT unique_symptom_weight UNIQUE (symptom);

-- 11. symtoms_df
CREATE TABLE symtoms_df (
    id INT PRIMARY KEY,
    disease VARCHAR(100) NOT NULL,
    symptom_1 VARCHAR(100),
    symptom_2 VARCHAR(100),
    symptom_3 VARCHAR(100),
    symptom_4 VARCHAR(100)
);


-- 12. training
CREATE TABLE training (
    id INT PRIMARY KEY,
    itching TINYINT,
    skin_rash TINYINT,
    nodal_skin_eruptions TINYINT,
    continuous_sneezing TINYINT,
    shivering TINYINT,
    chills TINYINT,
    joint_pain TINYINT,
    stomach_pain TINYINT,
    acidity TINYINT,
    ulcers_on_tongue TINYINT,
    muscle_wasting TINYINT,
    vomiting TINYINT,
    burning_micturition TINYINT,
    spotting_urination TINYINT,
    fatigue TINYINT,
    weight_gain TINYINT,
    anxiety TINYINT,
    cold_hands_and_feets TINYINT,
    mood_swings TINYINT,
    weight_loss TINYINT,
    restlessness TINYINT,
    lethargy TINYINT,
    patches_in_throat TINYINT,
    irregular_sugar_level TINYINT,
    cough TINYINT,
    high_fever TINYINT,
    sunken_eyes TINYINT,
    breathlessness TINYINT,
    sweating TINYINT,
    dehydration TINYINT,
    indigestion TINYINT,
    headache TINYINT,
    yellowish_skin TINYINT,
    dark_urine TINYINT,
    nausea TINYINT,
    loss_of_appetite TINYINT,
    pain_behind_the_eyes TINYINT,
    back_pain TINYINT,
    constipation TINYINT,
    abdominal_pain TINYINT,
    diarrhoea TINYINT,
    mild_fever TINYINT,
    yellow_urine TINYINT,
    yellowing_of_eyes TINYINT,
    acute_liver_failure TINYINT,
    fluid_overload TINYINT,
    swelling_of_stomach TINYINT,
    swelled_lymph_nodes TINYINT,
    malaise TINYINT,
    blurred_and_distorted_vision TINYINT,
    phlegm TINYINT,
    throat_irritation TINYINT,
    redness_of_eyes TINYINT,
    sinus_pressure TINYINT,
    runny_nose TINYINT,
    congestion TINYINT,
    chest_pain TINYINT,
    weakness_in_limbs TINYINT,
    fast_heart_rate TINYINT,
    pain_during_bowel_movements TINYINT,
    pain_in_anal_region TINYINT,
    bloody_stool TINYINT,
    irritation_in_anus TINYINT,
    neck_pain TINYINT,
    dizziness TINYINT,
    cramps TINYINT,
    bruising TINYINT,
    obesity TINYINT,
    swollen_legs TINYINT,
    swollen_blood_vessels TINYINT,
    puffy_face_and_eyes TINYINT,
    enlarged_thyroid TINYINT,
    brittle_nails TINYINT,
    swollen_extremeties TINYINT,
    excessive_hunger TINYINT,
    extra_marital_contacts TINYINT,
    drying_and_tingling_lips TINYINT,
    slurred_speech TINYINT,
    knee_pain TINYINT,
    hip_joint_pain TINYINT,
    muscle_weakness TINYINT,
    stiff_neck TINYINT,
    swelling_joints TINYINT,
    movement_stiffness TINYINT,
    spinning_movements TINYINT,
    loss_of_balance TINYINT,
    unsteadiness TINYINT,
    weakness_of_one_body_side TINYINT,
    loss_of_smell TINYINT,
    bladder_discomfort TINYINT,
    foul_smell_of_urine TINYINT,
    continuous_feel_of_urine TINYINT,
    passage_of_gases TINYINT,
    internal_itching TINYINT,
    toxic_look_typhos TINYINT,
    depression TINYINT,
    irritability TINYINT,
    muscle_pain TINYINT,
    altered_sensorium TINYINT,
    red_spots_over_body TINYINT,
    belly_pain TINYINT,
    abnormal_menstruation TINYINT,
    dischromic_patches TINYINT,
    watering_from_eyes TINYINT,
    increased_appetite TINYINT,
    polyuria TINYINT,
    family_history TINYINT,
    mucoid_sputum TINYINT,
    rusty_sputum TINYINT,
    lack_of_concentration TINYINT,
    visual_disturbances TINYINT,
    receiving_blood_transfusion TINYINT,
    receiving_unsterile_injections TINYINT,
    coma TINYINT,
    stomach_bleeding TINYINT,
    distention_of_abdomen TINYINT,
    history_of_alcohol_consumption TINYINT,
    blood_in_sputum TINYINT,
    prominent_veins_on_calf TINYINT,
    palpitations TINYINT,
    painful_walking TINYINT,
    pus_filled_pimples TINYINT,
    blackheads TINYINT,
    scurring TINYINT,
    skin_peeling TINYINT,
    silver_like_dusting TINYINT,
    small_dents_in_nails TINYINT,
    inflammatory_nails TINYINT,
    blister TINYINT,
    red_sore_around_nose TINYINT,
    yellow_crust_ooze TINYINT,
    prognosis VARCHAR(100) NOT NULL
);


-- 13. workout_df
CREATE TABLE workout_df (
    id INT PRIMARY KEY,
    disease VARCHAR(100) NOT NULL,
    workout TEXT NOT NULL
);


