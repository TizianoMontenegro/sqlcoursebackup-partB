CREATE INDEX "enrollments_students"
ON "enrollments" ("student_id");

CREATE INDEX "enrollments_courses"
ON "enrollments" ("course_id");

CREATE INDEX "courses_department_number"
ON "courses" ("department", "number", "semester");

CREATE INDEX "courses_semester"
ON "courses" ("semester");

CREATE INDEX "satisfies_courses"
ON "satisfies" ("course_id");
