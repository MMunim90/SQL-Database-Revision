


EXPLAIN ANALYZE
select * from users where email = 'example@mail.com';

create index idx_users_email
on users(email)

drop index idx_users_email;

EXPLAIN ANALYZE
select * from users where email = 'example@mail.com';

