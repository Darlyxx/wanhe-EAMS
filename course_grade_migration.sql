USE school_db;

ALTER TABLE courses
    ADD COLUMN grade VARCHAR(20) NOT NULL DEFAULT '高一' COMMENT '所属年级：高一/高二/高三'
    AFTER credit;
