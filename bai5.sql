use customers_management;
create table users (
    user_id int primary key auto_increment,
    full_name varchar(100) not null,
    email varchar(100) not null unique
);
create table wallets (
    wallet_id int primary key auto_increment,
    user_id int not null unique,
    balance decimal(15,2) not null default 0,
    created_at datetime default current_timestamp,

    foreign key (user_id) references users(user_id),

    check (balance >= 0)
);
create table transactions(
	transactionsID int primary key,
    wallet_id  int not null,
    type varchar(20) not null check(type in ('deposit','payment','withdraw')),
    amount decimal(15,2) not null check(amount > 0),
	status varchar(20) not null default 'pending' check(status in ('pending','success','failed')),
    create_At timestamp default current_timestamp(),
    foreign key (wallet_id) references wallets(wallet_id)
);