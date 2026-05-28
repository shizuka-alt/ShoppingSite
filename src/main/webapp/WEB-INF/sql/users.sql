drop table if exists users;

create table users (
	MEMBER_ID varchar(10) primary key COMMENT '会員番号',
	PASSWORD varchar(32) not null COMMENT 'パスワード',
	LAST_NAME varchar(32) not null COMMENT '名前_姓',
	FIRST_NAME varchar(32) not null COMMENT '名前_名',
	ADDRESS varchar(128) not null COMMENT '住所',
	MAIL_ADDRESS varchar(128) not null COMMENT 'メールアドレス'
);