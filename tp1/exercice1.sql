CREATE TABLE section (
    course_id VARCHAR(8),
    sec_id VARCHAR(8),
    semester VARCHAR(6) CHECK (semester IN ('Fall','Winter','Spring','Summer')),
    year NUMERIC(4,0),
    building VARCHAR(15),
    room_number VARCHAR(7),
    time_slot_id VARCHAR(4),

    CONSTRAINT pk_section PRIMARY KEY (course_id, sec_id, semester, year),

    CONSTRAINT fk_section_course
        FOREIGN KEY (course_id) REFERENCES course,

    CONSTRAINT fk_section_classroom
        FOREIGN KEY (building, room_number) REFERENCES classroom
);

INSERT INTO course (course_id, title, dept_name, credits)
VALUES ('BIO-101','Intro. to Biology','Biology',4);