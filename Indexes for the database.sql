-- Indexes section 

CREATE INDEX _members_email ON members(email);
CREATE INDEX _members_status ON members(membership_status);
CREATE INDEX _member_plans_member ON member_plans(member_id);
CREATE INDEX _class_bookings_member ON class_bookings(member_id);
CREATE INDEX _class_bookings_class ON class_bookings(class_id);
CREATE INDEX _payments_member ON payments(member_id);
CREATE INDEX _workout_logs_member ON workout_logs(member_id); 