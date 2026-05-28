drop table users if exists;

create table users (
	MEMBER_ID varchar(10) primary key,
	PASSWORD varchar(32) not null,
	LAST_NAME varchar(32) not null,
	FIRST_NAME varchar(32) not null,
	ADDRESS varchar(128) not null,
	MAIL_ADDRESS varchar(128) not null
);

COMMENT ON COLUMN users.MEMBER_ID IS '会員番号';
COMMENT ON COLUMN users.PASSWORD IS 'パスワード';
COMMENT ON COLUMN users.LAST_NAME IS '名前_姓';
COMMENT ON COLUMN users.FIRST_NAME IS '名前_名';
COMMENT ON COLUMN users.ADDRESS IS '住所';
COMMENT ON COLUMN users.MAIL_ADDRESS IS 'メールアドレス';
